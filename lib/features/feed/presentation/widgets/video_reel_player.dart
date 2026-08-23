import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class VideoReelPlayer extends StatefulWidget {
  final String videoUrl;
  final String thumbnailUrl;
  final String duration;
  final String title;
  final String authorName;

  const VideoReelPlayer({
    super.key,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.duration,
    required this.title,
    this.authorName = 'CLIFF Schools Administration',
  });

  @override
  State<VideoReelPlayer> createState() => _VideoReelPlayerState();
}

class _VideoReelPlayerState extends State<VideoReelPlayer> {
  bool _isPlaying = false;
  bool _isMuted = false;
  double _progress = 0.0;
  Timer? _timer;

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        _startProgressSimulation();
      } else {
        _timer?.cancel();
      }
    });
  }

  void _startProgressSimulation() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (!mounted) return;
      setState(() {
        if (_progress >= 1.0) {
          _progress = 0.0;
          _isPlaying = false;
          _timer?.cancel();
        } else {
          _progress += 0.02;
        }
      });
    });
  }

  void _openFullScreen() {
    showDialog(
      context: context,
      useSafeArea: false,
      builder: (ctx) => _FullScreenReelDialog(
        videoUrl: widget.videoUrl,
        thumbnailUrl: widget.thumbnailUrl,
        title: widget.title,
        authorName: widget.authorName,
        duration: widget.duration,
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Video Thumbnail Background
          Image.network(
            widget.thumbnailUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: const Color(0xFF1E293B),
              child: const Center(
                child: Icon(Icons.videocam_rounded, color: Colors.white38, size: 48),
              ),
            ),
          ),

          // Dark Dimmer Overlay when playing or paused
          Container(
            color: Colors.black.withValues(alpha: _isPlaying ? 0.2 : 0.45),
          ),

          // Center Big Play / Pause Button
          Center(
            child: GestureDetector(
              onTap: _togglePlay,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: _isPlaying ? 46 : 60,
                height: _isPlaying ? 46 : 60,
                decoration: BoxDecoration(
                  color: _isPlaying
                      ? Colors.black.withValues(alpha: 0.5)
                      : AppColors.primary.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withValues(alpha: 0.8), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Icon(
                  _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: _isPlaying ? 24 : 34,
                ),
              ),
            ),
          ),

          // Top Header Overlay (Video Reel badge, Mute & Fullscreen)
          Positioned(
            top: 10,
            left: 10,
            right: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.videocam_rounded, color: Color(0xFFEF4444), size: 12),
                      const SizedBox(width: 4),
                      Text(
                        'CAMPUS REEL (HD)',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 9.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => setState(() => _isMuted = !_isMuted),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.65),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _isMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: _openFullScreen,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.65),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.fullscreen_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bottom Progress Bar & Duration
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Colors.black.withValues(alpha: 0.8)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _isPlaying ? 'Streaming in 1080p' : 'Tap to stream',
                        style: GoogleFonts.inter(color: Colors.white70, fontSize: 10),
                      ),
                      Text(
                        widget.duration,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: _progress,
                      minHeight: 3,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFEF4444)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FullScreenReelDialog extends StatefulWidget {
  final String videoUrl;
  final String thumbnailUrl;
  final String title;
  final String authorName;
  final String duration;

  const _FullScreenReelDialog({
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.title,
    required this.authorName,
    required this.duration,
  });

  @override
  State<_FullScreenReelDialog> createState() => _FullScreenReelDialogState();
}

class _FullScreenReelDialogState extends State<_FullScreenReelDialog> {
  bool _isPlaying = true;
  double _progress = 0.25;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (!mounted) return;
      setState(() {
        if (_progress >= 1.0) {
          _progress = 0.0;
        } else {
          _progress += 0.015;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Media
          Image.network(
            widget.thumbnailUrl,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: const Color(0xFF1E293B),
              child: const Center(
                child: Icon(Icons.videocam_rounded, color: Colors.white38, size: 48),
              ),
            ),
          ),
          Container(color: Colors.black.withValues(alpha: 0.3)),

          // Play / Pause Gesture
          GestureDetector(
            onTap: () => setState(() => _isPlaying = !_isPlaying),
            child: Center(
              child: AnimatedOpacity(
                opacity: _isPlaying ? 0.0 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.6),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 48),
                ),
              ),
            ),
          ),

          // Top Back & Badge
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.close_rounded, color: Colors.white, size: 28),
                  onPressed: () => Navigator.pop(context),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.videocam_rounded, color: Colors.white, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        'CAMPUS REEL',
                        style: GoogleFonts.inter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom Caption & Controls
          Positioned(
            bottom: 24,
            left: 16,
            right: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.authorName,
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.title,
                  style: GoogleFonts.inter(color: Colors.white.withValues(alpha: 0.9), fontSize: 13),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: _progress,
                    minHeight: 4,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFEF4444)),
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
