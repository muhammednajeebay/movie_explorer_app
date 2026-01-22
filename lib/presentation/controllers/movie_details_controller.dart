import 'package:flutter/material.dart';
import 'package:movie_explorer_app/data/models/movie.dart';
import 'package:movie_explorer_app/data/services/movie_service.dart';

class MovieDetailsController with ChangeNotifier {
  final MovieService movieService;

  MovieDetailsController({required this.movieService});

  Movie? _movie;
  Movie? get movie => _movie;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String _error = '';
  String get error => _error;

  DateTime _selectedDate = DateTime.now();
  DateTime get selectedDate => _selectedDate;

  String? _selectedTime;
  String? get selectedTime => _selectedTime;

  void selectDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void selectTime(String time) {
    _selectedTime = time;
    notifyListeners();
  }

  Future<void> fetchMovieDetails(String imdbId) async {
    _isLoading = true;
    _error = '';
    _movie = null;
    _selectedTime = null; // Reset selection on new fetch
    notifyListeners();

    try {
      _movie = await movieService.getMovieDetails(imdbId, plot: 'full');
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
