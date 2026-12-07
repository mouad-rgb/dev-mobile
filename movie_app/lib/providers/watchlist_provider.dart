import 'package:flutter/foundation.dart';
import '../models/movie.dart';
import '../models/watch_item.dart';
import '../services/watchlist_service.dart';

class WatchlistProvider extends ChangeNotifier {
  final _service = WatchlistService();
  String? _email;
  List<WatchItem> items = [];

  /// Called when the logged-in user changes.
  void loadFor(String? email) {
    if (_email == email) return;
    _email = email;
    items = [];
    if (email != null) _load(email);
  }

  Future<void> _load(String email) async {
    final result = await _service.load(email);
    if (_email != email) return;
    items = result;
    notifyListeners();
  }

  bool contains(int movieId) => items.any((i) => i.movieId == movieId);

  void _save() {
    if (_email != null) _service.save(_email!, items);
  }

  void add(Movie movie) {
    if (contains(movie.id)) return;
    items.insert(0, WatchItem.fromMovie(movie));
    _save();
    notifyListeners();
  }

  void toggleWatched(WatchItem item) {
    item.watched = !item.watched;
    _save();
    notifyListeners();
  }

  void remove(int movieId) {
    items.removeWhere((i) => i.movieId == movieId);
    _save();
    notifyListeners();
  }
}