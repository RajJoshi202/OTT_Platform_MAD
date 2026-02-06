import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constants/app_constants.dart';
import '../models/movie_model.dart';
import '../services/api_service.dart';
import '../widgets/movie_card.dart';

/// Movie details screen showing full information about a movie
class MovieDetailsScreen extends StatefulWidget {
  final Movie movie;
  
  const MovieDetailsScreen({
    super.key,
    required this.movie,
  });

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  final ApiService _apiService = ApiService();
  
  List<Cast> _cast = [];
  List<Movie> _similarMovies = [];
  bool _isLoading = true;
  
  @override
  void initState() {
    super.initState();
    _loadMovieDetails();
  }
  
  /// Load cast and similar movies
  Future<void> _loadMovieDetails() async {
    setState(() {
      _isLoading = true;
    });
    
    try {
      final cast = await _apiService.getMovieCast(widget.movie.id);
      final similar = await _apiService.getSimilarMovies(widget.movie.id);
      
      setState(() {
        _cast = cast;
        _similarMovies = similar;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading movie details: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App bar with backdrop image
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Backdrop image
                  widget.movie.backdropPath != null
                      ? CachedNetworkImage(
                          imageUrl: AppConstants.getBackdropUrl(
                            widget.movie.backdropPath,
                          ),
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppConstants.cardBackground,
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: AppConstants.cardBackground,
                            child: const Icon(
                              Icons.movie,
                              size: 100,
                              color: AppConstants.textSecondary,
                            ),
                          ),
                        )
                      : Container(
                          color: AppConstants.cardBackground,
                        ),
                  
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppConstants.darkBackground.withOpacity(0.7),
                          AppConstants.darkBackground,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Movie content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Movie title and rating
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.movie.title,
                          style: AppConstants.headingStyle,
                        ),
                      ),
                      if (widget.movie.voteAverage > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppConstants.cardBackground,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: AppConstants.ratingColor,
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                widget.movie.voteAverage.toStringAsFixed(1),
                                style: const TextStyle(
                                  color: AppConstants.textPrimary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Release date
                  if (widget.movie.releaseDate.isNotEmpty)
                    Text(
                      'Released: ${widget.movie.releaseDate}',
                      style: AppConstants.bodyStyle,
                    ),
                  
                  const SizedBox(height: 24),
                  
                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.play_arrow),
                          label: const Text('Play'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppConstants.primaryPurple,
                            foregroundColor: AppConstants.textPrimary,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.add),
                          label: const Text('My List'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppConstants.textPrimary,
                            side: const BorderSide(
                              color: AppConstants.primaryPurple,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Synopsis
                  const Text(
                    AppConstants.synopsis,
                    style: AppConstants.subheadingStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.movie.overview,
                    style: AppConstants.bodyStyle,
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Cast section
                  if (_cast.isNotEmpty) ...[
                    const Text(
                      AppConstants.cast,
                      style: AppConstants.subheadingStyle,
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _cast.length,
                        itemBuilder: (context, index) {
                          return _buildCastMember(_cast[index]);
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                  
                  // Similar movies section
                  if (_similarMovies.isNotEmpty) ...[
                    const Text(
                      AppConstants.relatedMovies,
                      style: AppConstants.subheadingStyle,
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 250,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _similarMovies.length,
                        itemBuilder: (context, index) {
                          return MovieCard(movie: _similarMovies[index]);
                        },
                      ),
                    ),
                  ],
                  
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  /// Build cast member widget
  Widget _buildCastMember(Cast cast) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          // Profile image
          ClipOval(
            child: cast.profilePath != null
                ? CachedNetworkImage(
                    imageUrl: AppConstants.getProfileUrl(cast.profilePath),
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      width: 60,
                      height: 60,
                      color: AppConstants.cardBackground,
                      child: const Icon(
                        Icons.person,
                        color: AppConstants.textSecondary,
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      width: 60,
                      height: 60,
                      color: AppConstants.cardBackground,
                      child: const Icon(
                        Icons.person,
                        color: AppConstants.textSecondary,
                      ),
                    ),
                  )
                : Container(
                    width: 60,
                    height: 60,
                    color: AppConstants.cardBackground,
                    child: const Icon(
                      Icons.person,
                      color: AppConstants.textSecondary,
                    ),
                  ),
          ),
          const SizedBox(height: 8),
          // Actor name
          Text(
            cast.name,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppConstants.textPrimary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
