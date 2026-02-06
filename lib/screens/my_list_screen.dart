import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// My List screen showing downloads and saved content
class MyListScreen extends StatefulWidget {
  const MyListScreen({super.key});

  @override
  State<MyListScreen> createState() => _MyListScreenState();
}

class _MyListScreenState extends State<MyListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppConstants.myListTab,
          style: AppConstants.headingStyle,
        ),
        backgroundColor: AppConstants.darkBackground,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppConstants.primaryPurple,
          labelColor: AppConstants.primaryPurple,
          unselectedLabelColor: AppConstants.textSecondary,
          tabs: const [
            Tab(text: AppConstants.downloads),
            Tab(text: AppConstants.saved),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildEmptyState(
            Icons.download_outlined,
            'No Downloads',
            'Your downloaded movies will appear here',
          ),
          _buildEmptyState(
            Icons.bookmark_outline,
            'No Saved Movies',
            'Movies you save will appear here',
          ),
        ],
      ),
    );
  }
  
  /// Build empty state widget
  Widget _buildEmptyState(IconData icon, String title, String subtitle) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 100,
            color: AppConstants.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: AppConstants.subheadingStyle,
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: AppConstants.bodyStyle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              // Switch to home tab (would need to pass callback from parent)
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.primaryPurple,
              foregroundColor: AppConstants.textPrimary,
              padding: const EdgeInsets.symmetric(
                horizontal: 32,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Browse Movies'),
          ),
        ],
      ),
    );
  }
}
