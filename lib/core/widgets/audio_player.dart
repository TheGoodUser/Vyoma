// import 'package:audioplayers/audioplayers.dart';
// import 'package:flutter/material.dart';
//
// class AudioPlayerWidget extends StatefulWidget {
//   final String src;
//
//   const AudioPlayerWidget({super.key, required this.src});
//
//   @override
//   State<AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
// }
//
// class _AudioPlayerWidgetState extends State<AudioPlayerWidget> {
//   late AudioPlayer _player;
//   bool _isPlaying = false;
//   Duration _duration = Duration.zero;
//   Duration _position = Duration.zero;
//
//   @override
//   void initState() {
//     super.initState();
//     _player = AudioPlayer();
//     _player.onDurationChanged.listen(
//       (duration) => setState(() => _duration = duration),
//     );
//     _player.onPositionChanged.listen(
//       (position) => setState(() => _position = position),
//     );
//     _player.onPlayerStateChanged.listen(
//       (state) => setState(() => _isPlaying = state == PlayerState.playing),
//     );
//   }
//
//   @override
//   void dispose() {
//     setState(() {
//       _isPlaying = false;
//     });
//     _player.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         IconButton(
//           icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
//           onPressed: () => _isPlaying
//               ? _player.pause()
//               : _player.play(DeviceFileSource(widget.src)),
//           iconSize: 24,
//         ),
//         Expanded(
//           child: Slider(
//             value: _position.inMilliseconds.toDouble().clamp(
//               0,
//               _duration.inMilliseconds.toDouble(),
//             ),
//             max: _duration.inMilliseconds.toDouble(),
//             onChanged: (value) =>
//                 _player.seek(Duration(milliseconds: value.toInt())),
//           ),
//         ),
//         Text(_formatDuration(_position)),
//         const SizedBox(width: 8),
//         Text('/ ${_formatDuration(_duration)}'),
//       ],
//     );
//   }
//
//   String _formatDuration(Duration duration) =>
//       '${duration.inMinutes}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
// }
