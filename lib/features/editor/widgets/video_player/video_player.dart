import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/features/editor/widgets/video_player/controls_overlay.dart';

class VideoPlayerWidget extends StatefulWidget {
  final String src;

  const VideoPlayerWidget({super.key, required this.src});

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// [_initializeVideo] checks for network and asset video url and initializes
  /// the video controller
  void _initializeVideo() {
    String videoSrc = widget.src;

    if (videoSrc.contains('http')) {
      _controller = VideoPlayerController.networkUrl(Uri.parse(videoSrc))
        ..initialize().then((value) => setState(() {}));
    } else {
      _controller = VideoPlayerController.file(File(videoSrc))
        ..initialize().then((value) => setState(() {}));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _controller.value.isInitialized
          ? ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: Stack(
                  children: [
                    VideoPlayer(_controller),
                    ControlsOverlay(controller: _controller),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: VideoProgressIndicator(
                        padding: EdgeInsets.all(10),
                        _controller,
                        allowScrubbing: true,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : LinearProgressIndicator(),
    );
  }
}
