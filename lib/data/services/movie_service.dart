import 'package:movie_explorer_app/core/network/api_helper.dart';
import 'package:movie_explorer_app/data/models/movie.dart';

class MovieService {
  Future<MovieSearchResult> searchMovies(
    String query, {
    int page = 1,

  }) async {
    String endPoint = '&s=${Uri.encodeComponent(query)}&page=$page';

    final response = await ApiHelper.get(endPoint: endPoint);
    return MovieSearchResult.fromJson(response);
  }

  Future<Movie> getMovieDetails(String imdbId, {String plot = 'short'}) async {
    final response = await ApiHelper.get(endPoint: '&i=$imdbId&plot=$plot');

    if (response['Response'] == 'True') {
      return Movie.fromJson(response);
    } else {
      throw Exception(response['Error'] ?? 'Failed to load movie details');
    }
  }
}
