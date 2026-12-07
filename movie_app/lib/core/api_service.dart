import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/genre.dart';
import '../models/movie.dart';
import 'constants.dart';

class ApiService {
  Future<dynamic> _get(String path, Map<String, String> params) async {
    final uri = Uri.parse('${Constants.baseUrl}$path').replace(queryParameters: {
      'api_key': Constants.apiKey,
      'language': 'fr-FR',
      ...params,
    });
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Erreur de chargement (${res.statusCode})');
    }
    return json.decode(res.body);
  }

  Future<List<Movie>> getPopularMovies({int page = 1}) async {
    final data = await _get('/movie/popular', {'page': '$page'});
    return (data['results'] as List).map((j) => Movie.fromJson(j)).toList();
  }

  Future<List<Movie>> getMoviesByGenre(int genreId, {int page = 1}) async {
    final data = await _get('/discover/movie', {
      'with_genres': '$genreId',
      'sort_by': 'popularity.desc',
      'page': '$page',
    });
    return (data['results'] as List).map((j) => Movie.fromJson(j)).toList();
  }

  Future<List<Genre>> getGenres() async {
    final data = await _get('/genre/movie/list', {});
    return (data['genres'] as List).map((j) => Genre.fromJson(j)).toList();
  }
}