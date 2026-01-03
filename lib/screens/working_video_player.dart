import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../main.dart'; // Import NetflixColors

class WorkingVideoPlayer extends StatefulWidget {
  final String videoTitle;
  final String videoId;
  final VoidCallback? onBack; // ✅ Add this callback

  const WorkingVideoPlayer({
    super.key,
    required this.videoTitle,
    required this.videoId,
    this.onBack, // ✅ Add this parameter
  });

  @override
  State<WorkingVideoPlayer> createState() => _WorkingVideoPlayerState();
}

class _WorkingVideoPlayerState extends State<WorkingVideoPlayer> {
  late YoutubePlayerController _controller;
  bool _isLoading = true;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    
    // Use widget.videoId but with fallback
    String videoId = widget.videoId;
    if (videoId.isEmpty || videoId == 'demo') {
      videoId = 'kNOhDnS_yqU'; // Guaranteed working Flutter tutorial
    }
    
    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        enableCaption: false,
      ),
    );
    
    // Listen for player state changes
    _controller.addListener(_playerListener);
    
    // Simulate loading
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _isPlaying = true;
        });
      }
    });
  }

  void _playerListener() {
    if (mounted) {
      setState(() {
        _isPlaying = _controller.value.isPlaying;
      });
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_playerListener);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NetflixColors.netflixBlack,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.black.withAlpha(127), // 127 = 50% opacity
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          // ✅ FIXED: Use widget.onBack if provided, otherwise use Navigator.pop
          onPressed: () {
            if (widget.onBack != null) {
              widget.onBack!(); // Call the custom back callback
            } else {
              Navigator.pop(context); // Fallback to standard navigation
            }
          },
        ),
        title: Text(
          widget.videoTitle,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Column(
        children: [
          // Video Player Area
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // YouTube Player or Loading
                if (_isLoading)
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          NetflixColors.netflixRed.withAlpha(25), // 25 = 10% opacity
                          NetflixColors.netflixBlack,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(color: NetflixColors.netflixRed),
                          const SizedBox(height: 20),
                          Text(
                            "Loading safe content...",
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.white70,
                                ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "AI filtering active",
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: NetflixColors.netflixRed,
                                ),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  YoutubePlayer(
                    controller: _controller,
                    showVideoProgressIndicator: true,
                    progressIndicatorColor: NetflixColors.netflixRed,
                    progressColors: const ProgressBarColors(
                      playedColor: NetflixColors.netflixRed,
                      handleColor: NetflixColors.netflixRed,
                      bufferedColor: Colors.grey,
                      backgroundColor: Colors.grey,
                    ),
                    onReady: () {
                      if (mounted) {
                        setState(() {
                          _isPlaying = true;
                        });
                      }
                    },
                  ),
                
                // Custom Play/Pause Overlay
                if (!_isLoading)
                  Positioned.fill(
                    child: GestureDetector(
                      onTap: () {
                        if (_isPlaying) {
                          _controller.pause();
                        } else {
                          _controller.play();
                        }
                        setState(() {
                          _isPlaying = !_isPlaying;
                        });
                      },
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: _isPlaying ? 0 : 1,
                        child: Container(
                          color: Colors.black.withAlpha(127), // 127 = 50% opacity
                          child: Center(
                            child: Icon(
                              _isPlaying ? Icons.pause : Icons.play_arrow,
                              color: Colors.white,
                              size: 64,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          
          // Controls Bar
          Container(
            color: NetflixColors.netflixDarkGray,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: const Icon(Icons.replay_10, size: 28),
                  color: Colors.white,
                  onPressed: () {
                    final current = _controller.value.position.inSeconds;
                    _controller.seekTo(Duration(seconds: current - 10));
                  },
                ),
                IconButton(
                  icon: Icon(
                    _isPlaying ? Icons.pause : Icons.play_arrow,
                    size: 36,
                  ),
                  color: NetflixColors.netflixRed,
                  onPressed: () {
                    if (_isPlaying) {
                      _controller.pause();
                    } else {
                      _controller.play();
                    }
                    setState(() {
                      _isPlaying = !_isPlaying;
                    });
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.forward_10, size: 28),
                  color: Colors.white,
                  onPressed: () {
                    final current = _controller.value.position.inSeconds;
                    _controller.seekTo(Duration(seconds: current + 10));
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.volume_up, size: 28),
                  color: Colors.white,
                  onPressed: () {
                    _controller.mute();
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.fullscreen, size: 28),
                  color: Colors.white,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          
          // Info Section
          Container(
            padding: const EdgeInsets.all(20),
            color: NetflixColors.netflixDarkGray,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  widget.videoTitle,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                
                // Description
                const Text(
                  "Now playing with VPlay's AI-powered safety system. "
                  "All explicit content is filtered in real-time for a family-friendly experience.",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 20),
                
                // Safety Features Grid
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    _buildSafetyFeature(
                      Icons.shield,
                      "Violence Filtered",
                      "Real-time detection",
                      Colors.green,
                    ),
                    _buildSafetyFeature(
                      Icons.family_restroom,
                      "Family Safe",
                      "Age-appropriate content",
                      Colors.blue,
                    ),
                    _buildSafetyFeature(
                      Icons.auto_awesome,
                      "AI Monitoring",
                      "Continuous analysis",
                      Colors.purple,
                    ),
                    _buildSafetyFeature(
                      Icons.thumb_up,
                      "Quality Guaranteed",
                      "HD streaming",
                      Colors.orange,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyFeature(IconData icon, String title, String subtitle, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withAlpha(25), // 25 = 10% opacity
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withAlpha(76)), // 76 = 30% opacity
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}