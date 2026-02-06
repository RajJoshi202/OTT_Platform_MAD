import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/movie_model.dart';
import '../services/api_service.dart';
import '../widgets/movie_card.dart';

/// Home screen with trending, coming soon, and popular movies
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  
  List<Movie> _trendingMovies = [];
  List<Movie> _upcomingMovies = [];
  List<Movie> _popularMovies = [];
  
  bool _isLoading = true;
  String _selectedCategory = 'Popular';
  
  @override
  void initState() {
    super.initState();
    _loadMovies();
  }
  
  /// Load all movie categories
  Future<void> _loadMovies() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
    });
    
    try {
      print('Loading movies...');
      final trending = await _apiService.getTrendingMovies();
      print('Trending movies loaded: ${trending.length}');
      final upcoming = await _apiService.getUpcomingMovies();
      print('Upcoming movies loaded: ${upcoming.length}');
      final popular = await _apiService.getPopularMovies();
      print('Popular movies loaded: ${popular.length}');
      
      if (!mounted) return;
      setState(() {
        _trendingMovies = trending;
        _upcomingMovies = upcoming;
        _popularMovies = popular;
        _isLoading = false;
      });
      print('Movies display updated');
    } catch (e) {
      print('Error loading movies: $e');
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _loadMovies,
        color: AppConstants.primaryPurple,
        child: CustomScrollView(
          slivers: [
            // App bar with gradient
            SliverAppBar(
              floating: true,
              pinned: true,
              expandedHeight: 120,
              flexibleSpace: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppConstants.primaryPurple.withOpacity(0.8),
                      AppConstants.accentPink.withOpacity(0.6),
                    ],
                  ),
                ),
                child: FlexibleSpaceBar(
                  title: const Text(
                    AppConstants.appName,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppConstants.textPrimary,
                    ),
                  ),
                  centerTitle: false,
                  titlePadding: const EdgeInsets.only(left: 16, bottom: 16),
                ),
              ),
            ),
            
            // Category chips
            SliverToBoxAdapter(
              child: _buildCategoryChips(),
            ),
            
            // Content based on loading state
            if (_isLoading)
              const SliverFillRemaining(
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppConstants.primaryPurple,
                  ),
                ),
              )
            else
              SliverList(
                delegate: SliverChildListDelegate([
                  _buildMovieSection(
                    AppConstants.trendingNow,
                    _trendingMovies,
                  ),
                  const SizedBox(height: 24),
                  _buildMovieSection(
                    AppConstants.comingSoon,
                    _upcomingMovies,
                  ),
                  const SizedBox(height: 24),
                  _buildMovieSection(
                    AppConstants.bestForKids,
                    _popularMovies,
                  ),
                  const SizedBox(height: 24),
                ]),
              ),
          ],
        ),
      ),
    );
  }
  
  /// Build category chips
  Widget _buildCategoryChips() {
    final categories = ['Popular', 'Action', 'Love', 'Drama'];
    
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == _selectedCategory;
          
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                gradient: isSelected
                    ? LinearGradient(
                        colors: [
                          AppConstants.primaryPurple,
                          AppConstants.accentPink,
                        ],
                      )
                    : null,
                color: isSelected ? null : AppConstants.cardBackground,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected
                        ? AppConstants.textPrimary
                        : AppConstants.textSecondary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
  
  /// Build a horizontal scrolling movie section
  Widget _buildMovieSection(String title, List<Movie> movies) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: AppConstants.subheadingStyle,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 250,
          child: movies.isEmpty
              ? const Center(
                  child: Text(
                    'No movies available',
                    style: AppConstants.bodyStyle,
                  ),
                )
              : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    return MovieCard(movie: movies[index]);
                  },
                ),
        ),
      ],
    );
  }
}
