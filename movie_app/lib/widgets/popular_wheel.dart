import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../core/constants.dart';
import '../models/movie.dart';

class PopularWheel extends StatefulWidget {
  const PopularWheel({super.key});

  @override
  State<PopularWheel> createState() => _PopularWheelState();
}

class _PopularWheelState extends State<PopularWheel> {
  late final Future<List<Movie>> _future =
  ApiService().getPopularMovies().then((l) => l.take(15).toList());

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Text('Films populaires',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        SizedBox(
          height: 240,
          child: FutureBuilder<List<Movie>>(
            future: _future,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snap.hasError) {
                return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text('${snap.error}', textAlign: TextAlign.center),
                    ));
              }
              final movies = snap.data!;
              return ListWheelScrollView.useDelegate(
                itemExtent: 120,
                diameterRatio: 2,
                perspective: 0.003,
                physics: const FixedExtentScrollPhysics(),
                childDelegate: ListWheelChildBuilderDelegate(
                  childCount: movies.length,
                  builder: (context, i) => _WheelItem(movie: movies[i]),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _WheelItem extends StatelessWidget {
  final Movie movie;
  const _WheelItem({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          SizedBox(
            width: 70,
            height: double.infinity,
            child: movie.posterPath.isEmpty
                ? const Icon(Icons.movie)
                : CachedNetworkImage(
              imageUrl: '${Constants.imageBase}${movie.posterPath}',
              fit: BoxFit.cover,
              errorWidget: (c, u, e) => const Icon(Icons.broken_image),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(movie.overview,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}