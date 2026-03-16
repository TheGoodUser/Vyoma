import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:vyoma/features/home/screens/editor/services/get_file_extension.dart';
import 'package:watermark_kit/watermark_kit.dart';

class VideoWaterMarker {
  VideoWaterMarker._();

  static Future<File?> start({
    required String inputVideoPath,
    required String watermarkText,
    Duration timeout = const Duration(minutes: 5),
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
        bitrateBps: 2000000, // Reduced slightly for better compatibility
        maxFps: 30.0,
      );

      // We wrap the completion in a timeout to prevent indefinite hangs
      // on devices with encoder issues.
      final result = await task.done.timeout(
        timeout,
        onTimeout: () {
          debugPrint("Video watermarking TIMED OUT after ${timeout.inMinutes} minutes");
          throw Exception("Watermarking timeout");
        },
      );

      final file = File(result.path);

      if (await file.exists()) {
        debugPrint(
            "DONE WATERMARKING VIDEO → ${file.path} (${file.lengthSync()} bytes)");
        return file;
      } else {
        debugPrint("File reported as done but does not exist: ${result.path}");
        return null;
      }
    } catch (e, stack) {
      debugPrint("Watermarking failed or timed out: $e");
      // Clean up partial file if it exists
      final partialFile = File(outputPath);
      if (await partialFile.exists()) {
        await partialFile.delete();
      }
      return null;
    }
  }
}
