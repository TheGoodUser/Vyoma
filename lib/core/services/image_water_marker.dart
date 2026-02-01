import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class ImageWaterMarker {
  ImageWaterMarker._();

  /// Adds a text watermark diagonally on an image (no external packages)
  static Future<Uint8List?> start({
    required Uint8List originalImageBytes, // ← from file, memory, asset, camera
    required String watermarkText,
    double opacity = 0.18,
    double fontSize = 72,
    Color textColor = Colors.white,
    double rotationDegrees = 35,
    bool repeat = true, // repeat watermark multiple times?
    int repeatSpacing = 280,
  }) async {
    // Step 1: Decode original image
    final ui.Codec codec = await ui.instantiateImageCodec(originalImageBytes);
    final ui.FrameInfo frame = await codec.getNextFrame();
    final ui.Image original = frame.image;

    final int width = original.width;
    final int height = original.height;

    // Step 2: Prepare canvas
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(
      recorder,
      Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
    );

    // Step 3: Draw original image
    canvas.drawImage(original, Offset.zero, Paint());

    // Step 4: Prepare text style
    final textPainter = TextPainter(textDirection: TextDirection.ltr,);

    final textStyle = TextStyle(
      color: textColor.withValues(alpha: opacity),
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      shadows: const [
        Shadow(blurRadius: 2, color: Colors.black26, offset: Offset(1.5, 1.5)),
      ],
    );

    // Step 5: Draw watermark(s)
    if (repeat) {
      // Repeated diagonal pattern (most common for strong watermark)
      for (double x = -width * 0.5; x < width * 1.5; x += repeatSpacing) {
        for (double y = -height * 0.5; y < height * 1.5; y += repeatSpacing) {
          textPainter.text = TextSpan(text: watermarkText, style: textStyle);
          textPainter.layout();

          canvas.save();
          canvas.translate(x, y);
          canvas.rotate(rotationDegrees * 3.14159 / 180);
          textPainter.paint(
            canvas,
            Offset(-textPainter.width / 2, -textPainter.height / 2),
          );
          canvas.restore();
        }
      }
    } else {
      // Single centered watermark (less common)
      textPainter.text = TextSpan(text: watermarkText, style: textStyle);
      textPainter.layout();

      canvas.save();
      canvas.translate(width / 2, height / 2);
      canvas.rotate(rotationDegrees * 3.14159 / 180);
      textPainter.paint(
        canvas,
        Offset(-textPainter.width / 2, -textPainter.height / 2),
      );
      canvas.restore();
    }

    // Step 6: Finish and convert to bytes
    final picture = recorder.endRecording();
    final ui.Image finalImage = await picture.toImage(width, height);

    final byteData = await finalImage.toByteData(
      format: ui.ImageByteFormat.png,
    );
    final pngBytes = byteData?.buffer.asUint8List();

    // Clean up
    original.dispose();
    finalImage.dispose();
    picture.dispose();

    return pngBytes;
  }
}
