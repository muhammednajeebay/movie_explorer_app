class Movie {
  final String title;
  final String year;
  final String imdbID;
  final String type;
  final String poster;
  final String? plot;
  final String? genre;
  final String? director;
  final String? writer;
  final String? actors;
  final String? imdbRating;
  final String? runtime;
  final String? released;
  final String? rated;

  Movie({
    required this.title,
    required this.year,
    required this.imdbID,
    required this.type,
    required this.poster,
    this.plot,
    this.genre,
    this.director,
    this.writer,
    this.actors,
    this.imdbRating,
    this.runtime,
    this.released,
    this.rated,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      imdbID: json['imdbID'] ?? '',
      type: json['Type'] ?? '',
      poster: json['Poster'] ?? '',
      plot: json['Plot'],
      genre: json['Genre'],
      director: json['Director'],
      writer: json['Writer'],
      actors: json['Actors'],
      imdbRating: json['imdbRating'],
      runtime: json['Runtime'],
      released: json['Released'],
      rated: json['Rated'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Title': title,
      'Year': year,
      'imdbID': imdbID,
      'Type': type,
      'Poster': poster,
      'Plot': plot,
      'Genre': genre,
      'Director': director,
      'Writer': writer,
      'Actors': actors,
      'imdbRating': imdbRating,
      'Runtime': runtime,
      'Released': released,
      'Rated': rated,
    };
  }
}

class MovieSearchResult {
  final List<Movie> movies;
  final int totalResults;
  final bool response;
  final String? error;

  MovieSearchResult({
    required this.movies,
    required this.totalResults,
    required this.response,
    this.error,
  });

  factory MovieSearchResult.fromJson(Map<String, dynamic> json) {
    if (json['Response'] == 'True') {
      final List searchResults = json['Search'];
      return MovieSearchResult(
        movies: searchResults.map((m) => Movie.fromJson(m)).toList(),
        totalResults: int.tryParse(json['totalResults'] ?? '0') ?? 0,
        response: true,
      );
    } else {
      return MovieSearchResult(
        movies: [],
        totalResults: 0,
        response: false,
        error: json['Error'],
      );
    }
  }
}
