import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/watch_item.dart';

class WatchlistService {
  String _key(String email) => 'watchlist_$email';

  Future<List<WatchItem>> load(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key(email));
    if (raw == null) return [];
    return (jsonDecode(raw) as List).map((j) => WatchItem.fromJson(j)).toList();
  }

  Future<void> save(String email, List<WatchItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _key(email), jsonEncode(items.map((i) => i.toJson()).toList()));
  }
}