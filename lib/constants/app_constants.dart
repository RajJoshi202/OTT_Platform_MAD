import 'package:flutter/material.dart';

/// App-wide constants including colors, API configuration, and strings
class AppConstants {
  // ============ COLOR SCHEME ============
  
  /// Primary purple color for branding
  static const Color primaryPurple = Color(0xFF6C63FF);
  
  /// Accent pink color for highlights
  static const Color accentPink = Color(0xFFFF6584);
  
  /// Dark background for main screens
  static const Color darkBackground = Color(0xFF0F0F0F);
  
  /// Slightly lighter background for cards
  static const Color cardBackground = Color(0xFF1A1A1A);
  
  /// Text color for primary content
  static const Color textPrimary = Color(0xFFFFFFFF);
  
  /// Text color for secondary content
  static const Color textSecondary = Color(0xFFB0B0B0);
  
  /// Rating star color
  static const Color ratingColor = Color(0xFFFFD700);
  
  // ============ TMDB API CONFIGURATION ============
  
  /// TMDB API base URL
  static const String apiBaseUrl = 'https://api.themoviedb.org/3';
  
  /// TMDB API Key - Using demo key for testing
  /// Get your own free API key from: https://www.themoviedb.org/settings/api
  static const String apiKey = '8265bd1679663a7ea12ac168da84d2e8';
  
  /// TMDB image base URL for posters and backdrops
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p';
  
  /// Poster size (w500 = 500px wide)
  static const String posterSize = '/w500';
  
  /// Backdrop size (original = full resolution)
  static const String backdropSize = '/original';
  
  /// Profile image size for cast members
  static const String profileSize = '/w185';
  
  // ============ APP STRINGS ============
  
  static const String appName = 'StreamFlix';
  static const String homeTab = 'Home';
  static const String searchTab = 'Search';
  static const String myListTab = 'My List';
  
  static const String trendingNow = 'Trending Now';
  static const String comingSoon = 'Coming Soon';
  static const String bestForKids = 'Best for Kids';
  static const String cast = 'Cast';
  static const String relatedMovies = 'Related Movies';
  static const String synopsis = 'Synopsis';
  
  static const String searchHint = 'Search movies...';
  static const String noResults = 'No results found';
  static const String downloads = 'Downloads';
  static const String saved = 'Saved';
  
  // ============ TEXT STYLES ============
  
  static const TextStyle headingStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: textPrimary,
  );
  
  static const TextStyle subheadingStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );
  
  static const TextStyle bodyStyle = TextStyle(
    fontSize: 14,
    color: textSecondary,
  );
  
  static const TextStyle captionStyle = TextStyle(
    fontSize: 12,
    color: textSecondary,
  );
  
  // ============ HELPER METHODS ============
  
  /// Get full poster URL from poster path
  static String getPosterUrl(String? posterPath) {
    if (posterPath == null || posterPath.isEmpty) {
      return '';
    }
    return '$imageBaseUrl$posterSize$posterPath';
  }
  
  /// Get full backdrop URL from backdrop path
  static String getBackdropUrl(String? backdropPath) {
    if (backdropPath == null || backdropPath.isEmpty) {
      return '';
    }
    return '$imageBaseUrl$backdropSize$backdropPath';
  }
  
  /// Get full profile URL from profile path
  static String getProfileUrl(String? profilePath) {
    if (profilePath == null || profilePath.isEmpty) {
      return '';
    }
    return '$imageBaseUrl$profileSize$profilePath';
  }
}
