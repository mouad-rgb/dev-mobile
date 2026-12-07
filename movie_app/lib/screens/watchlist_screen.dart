import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/watchlist_provider.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wl = context.watch<WatchlistProvider>();

    if (wl.items.isEmpty) {
      return const Center(
        child: Text('Aucun film dans votre liste.\nAjoutez-en depuis "Découvrir".',
            textAlign: TextAlign.center),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: wl.items.length,
      itemBuilder: (context, index) {
        final item = wl.items[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                width: 44,
                height: 66,
                child: item.posterPath.isEmpty
                    ? const Icon(Icons.movie)
                    : CachedNetworkImage(
                  imageUrl: '${Constants.imageBase}${item.posterPath}',
                  fit: BoxFit.cover,
                  errorWidget: (c, u, e) => const Icon(Icons.broken_image),
                ),
              ),
            ),
            title: Text(
              item.title,
              style: TextStyle(
                decoration: item.watched ? TextDecoration.lineThrough : null,
                color: item.watched ? Colors.grey : null,
              ),
            ),
            subtitle: Text(item.watched ? 'Vu' : 'À voir'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: item.watched,
                  onChanged: (_) => wl.toggleWatched(item),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  onPressed: () => wl.remove(item.movieId),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}