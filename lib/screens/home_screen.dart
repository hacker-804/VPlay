import 'package:flutter/material.dart';
import '../data/content_data.dart';

// Netflix colors (copied from main.dart for access)
class NetflixColors {
  static const Color netflixRed = Color(0xFFE50914);
  static const Color netflixBlack = Color(0xFF141414);
  static const Color netflixDarkGray = Color(0xFF2D2D2D);
  static const Color netflixWhite = Colors.white;
}

class HomeScreen extends StatelessWidget {
  final String userName;
  final Function onVideoSelect;
  final Function onSettingsClick;
  final Function onExploreClick;

  const HomeScreen({
    super.key,
    required this.userName,
    required this.onVideoSelect,
    required this.onSettingsClick,
    required this.onExploreClick,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NetflixColors.netflixBlack,
      appBar: AppBar(
        title: Text(
          'Welcome, $userName!',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18, // Fixed size to prevent overflow
          ),
        ),
        backgroundColor: NetflixColors.netflixBlack,
        actions: [
          IconButton(
            icon: const Icon(Icons.explore, size: 24),
            onPressed: () => onExploreClick(),
            tooltip: 'Explore',
          ),
          IconButton(
            icon: const Icon(Icons.settings, size: 24),
            onPressed: () => onSettingsClick(),
            tooltip: 'Settings',
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Header with gradient
          SliverToBoxAdapter(
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    NetflixColors.netflixRed.withAlpha(204), // 204 = 80% opacity
                    Colors.transparent
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Continue Watching',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your personalized safe content',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Featured Content Section
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            sliver: SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Featured Content',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: NetflixColors.netflixWhite,
                  ),
                ),
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.only(left: 16, bottom: 24),
            sliver: SliverToBoxAdapter(
              child: SizedBox(
                height: 240, // Increased height to accommodate text
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: ContentDatabase.featuredContent.length,
                  itemBuilder: (context, index) {
                    final video = ContentDatabase.featuredContent[index];
                    return _buildFeaturedCard(video, context);
                  },
                ),
              ),
            ),
          ),

          // Family Friendly Section
          SliverPadding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            sliver: SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Family Friendly',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: NetflixColors.netflixWhite,
                  ),
                ),
              ),
            ),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final video = ContentDatabase.safeContent[index];
                return _buildFamilyItem(video, context);
              },
              childCount: ContentDatabase.safeContent.length,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedCard(VideoContent video, BuildContext context) {
    return GestureDetector(
      onTap: () => onVideoSelect(video),
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Card with gradient border
            Container(
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: LinearGradient(
                  colors: [
                    NetflixColors.netflixRed.withAlpha(76), // 76 = 30% opacity
                    NetflixColors.netflixDarkGray,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(76), // 76 = 30% opacity
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Center(
                    child: Text(
                      video.imageUrl,
                      style: const TextStyle(fontSize: 48),
                    ),
                  ),
                  // Play button overlay
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: NetflixColors.netflixRed,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                  // Safety badge
                  if (!video.isSafe)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFA500).withAlpha(229), // 229 = 90% opacity
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          '18+',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Title and info - Fixed overflow issues
            Text(
              video.title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: NetflixColors.netflixWhite,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: 14,
                ),
                const SizedBox(width: 4),
                Text(
                  '${video.rating}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${video.year}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFamilyItem(VideoContent video, BuildContext context) {
    return GestureDetector(
      onTap: () => onVideoSelect(video),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: NetflixColors.netflixDarkGray,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            // Thumbnail
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: NetflixColors.netflixRed.withAlpha(51), // 51 = 20% opacity
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: NetflixColors.netflixRed.withAlpha(127)), // 127 = 50% opacity
              ),
              child: Center(
                child: Text(
                  video.imageUrl,
                  style: const TextStyle(fontSize: 24),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Details - Fixed overflow
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: NetflixColors.netflixWhite,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${video.category} • ${video.year} • ${video.genres.take(2).join(', ')}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            // Play button
            IconButton(
              icon: const Icon(Icons.play_arrow, size: 24),
              color: NetflixColors.netflixRed,
              onPressed: () => onVideoSelect(video),
            ),
          ],
        ),
      ),
    );
  }
}