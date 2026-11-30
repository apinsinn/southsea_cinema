import 'dart:convert';
import 'package:southsea_cinema/models/movie.dart';
import 'package:flutter/services.dart';

class MovieRepository {
  List<Movie>? _cachedMovies;

  List<Movie> getMovies() {
    final List<Movie>? cachedMovies = _cachedMovies;
    if (cachedMovies != null) {
      return cachedMovies;
    }
    
    return const [
      Movie(
        id: '1',
        title: 'Spirited Away',
        synopsis:
            'During her family\'s move to the suburbs, a sullen 10-year-old girl wanders into a world ruled by gods, witches, and spirits, and where humans are changed into beasts.',
        ageRating: 'PG',
        screeningTime: '2026-10-14 19:00:00',
        ticketPrice: 10.00,
        imageUrl: 'assets/images/spirited.jpg',
      ),
      Movie(
        id: '2',
        title: 'Akira',
        synopsis:
            'Set in a dystopian 2019, 31 years after World War III, Akira takes place in Neo-Tokyo, a city teetering on the brink of collapse due to corruption, anti-government protests, and gang violence.',
        ageRating: 'PG',
        screeningTime: '2026-10-13 19:00:00',
        ticketPrice: 10.00,
        imageUrl: 'assets/images/akira.jpg',
      ),
    ];
  }

  Movie? getMovieById(String id) {
   
    for (final movie in getMovies()) {
      if (movie.id == id) {
        return movie;
      }
    }

    return null;
  }

  Future<List<Movie>> loadMoviesFromAsset({
    String assetPath = 'assets/data/movies.json',
  }) async {
    final String jsonString = await rootBundle.loadString(assetPath);
    final dynamic decodedData = jsonDecode(jsonString);
    final List<dynamic> jsonList = decodedData as List<dynamic>;
    final List<Movie> loadedMovies = [];

    for (final dynamic item in jsonList) {
      final Map<String, dynamic> itemMap = item as Map<String, dynamic>;
      final Movie movie = Movie.fromJson(itemMap);
      loadedMovies.add(movie);
    }

    _cachedMovies = loadedMovies;
    return loadedMovies;

  }
}

