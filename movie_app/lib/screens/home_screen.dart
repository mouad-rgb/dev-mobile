
import 'package:flutter/material.dart';
import '../core/api_service.dart';
import '../models/genre.dart';
import '../models/movie.dart';
import '../widgets/genre_dropdown.dart';
import '../widgets/movie_card.dart';
import '../widgets/popular_wheel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _api = ApiService();
  final _scroll = ScrollController();
  final List<Movie> movies = [];
  List<Genre> genres = [];
  Genre? selected; // null = all genres (popular)

  int _page = 1;
  bool loading = true;
  bool _loadingMore = false;
  bool _hasMore = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
    _loadGenres();
    _load();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<List<Movie>> _fetch(int page) => selected == null
      ? _api.getPopularMovies(page: page)
      : _api.getMoviesByGenre(selected!.id, page: page);

  void _onScroll() {
    if (_scroll.hasClients &&
        _scroll.position.pixels >= _scroll.position.maxScrollExtent - 400) {
      _loadMore();
    }
  }

  Future<void> _loadGenres() async {
    try {
      final g = await _api.getGenres();
      if (!mounted) return;
      setState(() => genres = g);
    } catch (_) {
      // dropdown simply stays with "Tous les genres"
    }
  }

  Future<void> _load() async {
    final current = selected;
    setState(() {
      loading = true;
      error = null;
      _page = 1;
      _hasMore = true;
    });
    try {
      final result = await _fetch(1);
      if (!mounted || current != selected) return;
      setState(() {
        movies
          ..clear()
          ..addAll(result);
        loading = false;
      });
    } catch (e) {
      if (!mounted || current != selected) return;
      setState(() {
        error = '$e';
        loading = false;
      });
    }
  }

  Future<void> _loadMore() async {
    if (_loadingMore || !_hasMore || loading || error != null) return;
    final current = selected;
    setState(() => _loadingMore = true);
    try {
      final result = await _fetch(_page + 1);
      if (!mounted || current != selected) return;
      final existing = movies.map((m) => m.id).toSet();
      final fresh = result.where((m) => !existing.contains(m.id)).toList();
      setState(() {
        _page++;
        movies.addAll(fresh);
        _hasMore = result.isNotEmpty && _page < 500;
        _loadingMore = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingMore = false);
    }
  }

  void _onGenreChanged(Genre? g) {
    setState(() => selected = g);
    if (_scroll.hasClients) _scroll.jumpTo(0);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: _scroll,
      slivers: [
        const SliverToBoxAdapter(child: PopularWheel()),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GenreDropdown(
              genres: genres,
              selected: selected,
              onChanged: _onGenreChanged,
            ),
          ),
        ),
        if (loading)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator()),
            ),
          )
        else if (error != null)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Text(error!, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: _load, child: const Text('Réessayer')),
                ],
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.all(8),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.62,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, i) => MovieCard(
                  key: ValueKey(movies[i].id),
                  movie: movies[i],
                  index: i,
                ),
                childCount: movies.length,
              ),
            ),
          ),
        if (_loadingMore)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}