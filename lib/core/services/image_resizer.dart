import 'dart:developer';
import 'dart:typed_data';

import 'package:image/image.dart';

class ImageConversion {
  static const int _maxBytes = 300 * 1024;
  static const int _targetWidth = 1200;

  ImageConversion._();

  /// resize and conversion [jpeg] format
  static Future<Uint8List> start({
    required Uint8List originalBytes,
    int maxWidth = 1200,
  }) async {
    // Decode image
    Image? image = decodeImage(originalBytes);

    if (image == null) return originalBytes;

    // resize image
    Image resizedDimension = copyResize(
      image,
      width: _targetWidth,
      interpolation: Interpolation.average,
    );

    Uint8List? finalBytes;
    int quality = 90;

    do {
      finalBytes = Uint8List.fromList(
        encodeJpg(resizedDimension, quality: quality),
      );
      if (finalBytes.length > _maxBytes) {
        quality -= 10;
      }
    } while (finalBytes.length > _maxBytes && quality > 10);

    log("IMAGE_RESIZED: ${(finalBytes.length / 1024).toStringAsFixed(2)} KB");

    return finalBytes;
  }
}
