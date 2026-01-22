import 'package:flutter/material.dart';
import 'package:movie_explorer_app/data/models/movie.dart';
import 'package:movie_explorer_app/data/services/movie_service.dart';

class HomeController with ChangeNotifier {
  final MovieService movieService;

  HomeController({required this.movieService}) {
    fetchInitialData();
  }

  List<Movie> _movies = []; // Search results
  List<Movie> get movies => _movies;

  List<Movie> _trendingMovies = [];
  List<Movie> get trendingMovies => _trendingMovies;

  List<Movie> _upcomingMovies = [];
  List<Movie> get upcomingMovies => _upcomingMovies;

  List<Movie> _randomMovies = [];
  List<Movie> get randomMovies => _randomMovies;

  Movie? _heroMovie;
  Movie? get heroMovie => _heroMovie;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _error = '';
  String get error => _error;

  int _currentPage = 1;
  int _totalResults = 0;
  int get totalResults => _totalResults;

  String _currentQuery = '';
  String get currentQuery => _currentQuery;

  bool get hasMore => _movies.length < _totalResults;

  Future<void> fetchInitialData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final trendingResults = await movieService.searchMovies('Avengers');
      _trendingMovies = trendingResults.movies;
      if (_trendingMovies.isNotEmpty) {
        _heroMovie = _trendingMovies[0];
      }

      final upcomingResults = await movieService.searchMovies('Batman');
      _upcomingMovies = upcomingResults.movies;

      final randomResults = await movieService.searchMovies('Matrix');
      _randomMovies = randomResults.movies;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchMovies(String query) async {
    if (query.trim().isEmpty) {
      _movies = [];
      _currentQuery = '';
      notifyListeners();
      return;
    }

    _currentQuery = query;
    _currentPage = 1;
    _movies = [];
    _totalResults = 0;
    _error = '';

    await _fetchMovies();
  }

  Future<void> loadMore() async {
    if (_isLoading || !hasMore) return;
    _currentPage++;
    await _fetchMovies();
  }

  Future<void> _fetchMovies() async {
    if (_currentQuery.isEmpty) return;

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final result = await movieService.searchMovies(
        _currentQuery,
        page: _currentPage,
      );

      if (result.response) {
        if (_currentPage == 1) {
          _movies = result.movies;
          _totalResults = result.totalResults;
        } else {
          _movies.addAll(result.movies);
        }
      } else {
        _error = result.error ?? 'Unknown error occurred';
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
