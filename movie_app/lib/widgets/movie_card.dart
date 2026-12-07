import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/movie.dart';
import '../providers/watchlist_provider.dart';

class MovieCard extends StatefulWidget {
  final Movie movie;
  final int index;
  const MovieCard({super.key, required this.movie, this.index = 0});

  @override
  State<MovieCard> createState() => _MovieCardState();
}

class _MovieCardState extends State<MovieCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
  );
  late final Animation<double> _fade =
  CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
  late final Animation<Offset> _slide = Tween<Offset>(
    begin: const Offset(0, 0.15),
    end: Offset.zero,
  ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: (widget.index % 4) * 70), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _toggleWatchlist(bool inList) {
    final wl = context.read<WatchlistProvider>();
    if (inList) {
      wl.remove(widget.movie.id);
    } else {
      wl.add(widget.movie);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          content: Text('"${widget.movie.title}" ajouté à votre liste'),
          duration: const Duration(seconds: 1),
        ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;
    final inList = context.watch<WatchlistProvider>().contains(movie.id);

    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    movie.posterPath.isEmpty
                        ? const Center(child: Icon(Icons.movie, size: 48))
                        : CachedNetworkImage(
                      imageUrl: '${Constants.imageBase}${movie.posterPath}',
                      fit: BoxFit.cover,
                      fadeInDuration: const Duration(milliseconds: 300),
                      placeholder: (c, u) =>
                      const Center(child: CircularProgressIndicator()),
                      errorWidget: (c, u, e) =>
                      const Center(child: Icon(Icons.broken_image)),
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Material(
                        color: Colors.black54,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => _toggleWatchlist(inList),
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(
                              inList ? Icons.bookmark : Icons.bookmark_add_outlined,
                              size: 20,
                              color: inList ? Colors.amber : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(6),
                child: Text(
                  movie.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}