import 'movie.dart';

class WatchItem {
  final int movieId;
  final String title;
  final String posterPath;
  bool watched;

  WatchItem({
    required this.movieId,
    required this.title,
    required this.posterPath,
    this.watched = false,
  });

  factory WatchItem.fromMovie(Movie m) => WatchItem(
    movieId: m.id,
    title: m.title,
    posterPath: m.posterPath,
  );

  Map<String, dynamic> toJson() => {
    'movieId': movieId,
    'title': title,
    'posterPath': posterPath,
    'watched': watched,
  };

  factory WatchItem.fromJson(Map<String, dynamic> json) => WatchItem(
    movieId: json['movieId'],
    title: json['title'],
    posterPath: json['posterPath'],
    watched: json['watched'] ?? false,
  );
}