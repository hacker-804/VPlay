import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPlayerScreen extends StatefulWidget {
  final String videoTitle;
  final String videoId;

  const VideoPlayerScreen({
    super.key,
    required this.videoTitle,
    required this.videoId,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;

  @override
  void initState() {
    super.initState();
    
    // Initialize YouTube player
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        enableCaption: true,
        captionLanguage: 'en',
      ),
    )..addListener(_listener);
  }

  void _listener() {
    if (_isPlayerReady && mounted && !_controller.value.isFullScreen) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.videoTitle,
          style: const TextStyle(color: Colors.white, fontSize: 16),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Column(
        children: [
          // YouTube Player
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            progressIndicatorColor: Colors.deepPurple,
            progressColors: const ProgressBarColors(
              playedColor: Colors.deepPurple,
              handleColor: Colors.deepPurpleAccent,
            ),
            onReady: () {
              setState(() {
                _isPlayerReady = true;
              });
            },
          ),

          // Video Controls
          Container(
            color: Colors.black,
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: Icon(
                    _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                    size: 30,
                  ),
                  onPressed: _isPlayerReady
                      ? () {
                          _controller.value.isPlaying
                              ? _controller.pause()
                              : _controller.play();
                        }
                      : null,
                ),
                IconButton(
                  icon: const Icon(Icons.skip_previous, color: Colors.white, size: 30),
                  onPressed: _isPlayerReady
                      ? () {
                          _controller.seekTo(const Duration(seconds: 0));
                        }
                      : null,
                ),
                IconButton(
                  icon: const Icon(Icons.forward_10, color: Colors.white, size: 30),
                  onPressed: _isPlayerReady
                      ? () {
                          _controller.seekTo(
                            Duration(seconds: _controller.value.position.inSeconds + 10),
                          );
                        }
                      : null,
                ),
                IconButton(
                  icon: const Icon(Icons.replay_10, color: Colors.white, size: 30),
                  onPressed: _isPlayerReady
                      ? () {
                          _controller.seekTo(
                            Duration(seconds: _controller.value.position.inSeconds - 10),
                          );
                        }
                      : null,
                ),
                IconButton(
                  icon: const Icon(Icons.volume_up, color: Colors.white, size: 30),
                  onPressed: _isPlayerReady
                      ? () {
                          _controller.mute();
                        }
                      : null,
                ),
              ],
            ),
          ),

          // Video Info
          Expanded(
            child: Container(
              color: const Color(0xFF1E1E2C),
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.videoTitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Now playing with VPlay's intelligent filtering system. "
                      "All explicit content is automatically filtered to provide a safe viewing experience.",
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 20),
                    
                    // Safety Features
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
                        color: Colors.deepPurple.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.deepPurple),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.shield, color: Colors.green),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "AI Filtering Active: Violence, nudity, and abusive language are being filtered in real-time.",
                              style: TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Video Stats
                    const Text(
                      "Video Statistics",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    
                    Row(
                      children: [
                        _buildStatItem(Icons.thumb_up, "Safe Content", Colors.green),
                        _buildStatItem(Icons.high_quality, "HD Quality", Colors.blue),
                        _buildStatItem(Icons.language, "Subtitles", Colors.orange),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String text, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
          color: Colors.black.withOpacity(0.3),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 10),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}