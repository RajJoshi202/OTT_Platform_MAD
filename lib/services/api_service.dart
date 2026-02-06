import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/movie_model.dart';

/// Service class for TMDB API integration
/// Handles all API calls to The Movie Database
class ApiService {
  // Singleton pattern - only one instance of ApiService
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();
  
  /// Mock movie data for development/testing
  static List<Movie> getMockMovies() {
    return [
      Movie(
        id: 1,
        title: 'The Matrix',
        overview: 'A hacker learns about the true nature of his reality and his role in the war against its controllers.',
        posterPath: 'https://via.placeholder.com/500x750/1a1a1a/6C63FF?text=The+Matrix',
        backdropPath: 'https://via.placeholder.com/1280x720/1a1a1a/6C63FF?text=The+Matrix',
        voteAverage: 8.7,
        releaseDate: '1999-03-30',
        genreIds: [28, 878],
      ),
      Movie(
        id: 2,
        title: 'Inception',
        overview: 'A skilled thief who steals corporate secrets through dream-sharing technology is given the inverse task of planting an idea.',
        posterPath: 'https://via.placeholder.com/500x750/1a1a1a/6C63FF?text=Inception',
        backdropPath: 'https://via.placeholder.com/1280x720/1a1a1a/6C63FF?text=Inception',
        voteAverage: 8.8,
        releaseDate: '2010-07-15',
        genreIds: [28, 878, 12],
      ),
      Movie(
        id: 3,
        title: 'The Dark Knight',
        overview: 'When a menace known as the Joker wrecks havoc and chaos on Gotham, Batman must accept one of the greatest tests.',
        posterPath: 'https://via.placeholder.com/500x750/1a1a1a/6C63FF?text=The+Dark+Knight',
        backdropPath: 'https://via.placeholder.com/1280x720/1a1a1a/6C63FF?text=The+Dark+Knight',
        voteAverage: 9.0,
        releaseDate: '2008-07-18',
        genreIds: [28, 80, 18],
      ),
      Movie(
        id: 4,
        title: 'Interstellar',
        overview: 'A team of explorers travel through a wormhole in space in an attempt to ensure humanity\'s survival.',
        posterPath: 'https://via.placeholder.com/500x750/1a1a1a/6C63FF?text=Interstellar',
        backdropPath: 'https://via.placeholder.com/1280x720/1a1a1a/6C63FF?text=Interstellar',
        voteAverage: 8.6,
        releaseDate: '2014-11-05',
        genreIds: [12, 878, 18],
      ),
      Movie(
        id: 5,
        title: 'Avatar',
        overview: 'A paraplegic Marine dispatched to the moon Pandora on a unique mission becomes torn between following his orders.',
        posterPath: 'https://via.placeholder.com/500x750/1a1a1a/6C63FF?text=Avatar',
        backdropPath: 'https://via.placeholder.com/1280x720/1a1a1a/6C63FF?text=Avatar',
        voteAverage: 7.8,
        releaseDate: '2009-12-18',
        genreIds: [28, 12, 878],
      ),
    ];
  }
  
  /// Fetch trending movies from TMDB
  Future<List<Movie>> getTrendingMovies() async {
    try {
      final url = Uri.parse(
        '${AppConstants.apiBaseUrl}/trending/movie/week?api_key=${AppConstants.apiKey}'
      );
      
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'] ?? [];
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        print('API Error: ${response.statusCode}');
        return getMockMovies();
      }
    } catch (e) {
      print('Error fetching trending movies: $e');
      return getMockMovies();
    }
  }
  
  /// Fetch upcoming movies (coming soon)
  Future<List<Movie>> getUpcomingMovies() async {
    try {
      final url = Uri.parse(
        '${AppConstants.apiBaseUrl}/movie/upcoming?api_key=${AppConstants.apiKey}'
      );
      
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'] ?? [];
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        print('API Error: ${response.statusCode}');
        return getMockMovies();
      }
    } catch (e) {
      print('Error fetching upcoming movies: $e');
      return getMockMovies();
    }
  }
  
  /// Fetch popular movies (best for kids - using family genre)
  Future<List<Movie>> getPopularMovies() async {
    try {
      final url = Uri.parse(
        '${AppConstants.apiBaseUrl}/movie/popular?api_key=${AppConstants.apiKey}'
      );
      
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'] ?? [];
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        print('API Error: ${response.statusCode}');
        return getMockMovies();
      }
    } catch (e) {
      print('Error fetching popular movies: $e');
      return getMockMovies();
    }
  }
  
  /// Fetch movie details by ID
  Future<Movie?> getMovieDetails(int movieId) async {
    try {
      final url = Uri.parse(
        '${AppConstants.apiBaseUrl}/movie/$movieId?api_key=${AppConstants.apiKey}'
      );
      
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Movie.fromJson(data);
      } else {
        throw Exception('Failed to load movie details: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching movie details: $e');
      return null;
    }
  }
  
  /// Fetch cast members for a movie
  Future<List<Cast>> getMovieCast(int movieId) async {
    try {
      final url = Uri.parse(
        '${AppConstants.apiBaseUrl}/movie/$movieId/credits?api_key=${AppConstants.apiKey}'
      );
      
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List castList = data['cast'] ?? [];
        // Return only first 10 cast members
        return castList
            .take(10)
            .map((json) => Cast.fromJson(json))
            .toList();
      } else {
        throw Exception('Failed to load cast: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching cast: $e');
      return [];
    }
  }
  
  /// Search movies by query
  Future<List<Movie>> searchMovies(String query) async {
    if (query.isEmpty) return [];
    
    try {
      final url = Uri.parse(
        '${AppConstants.apiBaseUrl}/search/movie?api_key=${AppConstants.apiKey}&query=${Uri.encodeComponent(query)}'
      );
      
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'] ?? [];
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception('Failed to search movies: ${response.statusCode}');
      }
    } catch (e) {
      print('Error searching movies: $e');
      return [];
    }
  }
  
  /// Fetch similar/related movies
  Future<List<Movie>> getSimilarMovies(int movieId) async {
    try {
      final url = Uri.parse(
        '${AppConstants.apiBaseUrl}/movie/$movieId/similar?api_key=${AppConstants.apiKey}'
      );
      
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List results = data['results'] ?? [];
        return results.map((json) => Movie.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load similar movies: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching similar movies: $e');
      return [];
    }
  }
}
