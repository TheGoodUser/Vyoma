import 'dart:io';

import 'package:flutter/foundation.dart'; // for debugPrint
import 'package:path_provider/path_provider.dart';
import 'package:vyoma/features/home/pages/editor/services/get_file_extension.dart';
import 'package:watermark_kit/watermark_kit.dart';

class VideoWaterMarker {
  VideoWaterMarker._();

  static Future<File?> start({
    required String inputVideoPath,
    required String watermarkText,
  }) async {
    final tempDir = await getTemporaryDirectory();
    final ext = getFileExtension(inputVideoPath);
    final outputPath =
        '${tempDir.path}/watermarked_${DateTime.now().millisecondsSinceEpoch}$ext';

    debugPrint("VIDEO WATERMARKING STARTED → output: $outputPath");

    try {
      final task = await WatermarkKit().composeVideo(
        inputVideoPath: inputVideoPath,
        outputVideoPath: outputPath,
        text: watermarkText,
        anchor: 'center',
        margin: 80.0,
        marginUnit: 'px',
        opacity: 0.4,
        widthPercent: 0.45,
        codec: 'h264',
        bitrateBps: 2500000,              // good balance
        maxFps: 30.0,
      );

      // Optional: listen to progress (very useful for UX)
      // task.progress.listen((progress) {
      //   debugPrint("Progress: ${(progress * 100).toStringAsFixed(1)}%");
      // });

      // This is the critical line – wait for actual completion
      final result = await task.done;

      final file = File(result.path);

      if (await file.exists()) {
        debugPrint("DONE WATERMARKING VIDEO → ${file.path} (${file.lengthSync()} bytes)");
        return file;
      } else {
        debugPrint("File reported as done but does not exist: ${result.path}");
        return null;
      }
    } catch (e, stack) {
      debugPrint("Watermarking failed: $e");
      debugPrintStack(stackTrace: stack);
      return null;
    }
  }
}