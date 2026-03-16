import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vyoma/core/constants/enums/card_face.dart';

class WidgetToImage {
  WidgetToImage._();

  /// Returns the error message or null on success
  static Future<void> capture(GlobalKey globalKey, CardFace face) async {
    final RenderRepaintBoundary boundary =
        globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    // pixel ratio (e.g., 3.0) for higher quality/resolution image
    final ui.Image image = await boundary.toImage(pixelRatio: 4.0);

    // convert to ByteData PNG
    final ByteData? byteData = await image.toByteData(
      format: ui.ImageByteFormat.png,
    );
    final Uint8List? pngBytes = byteData?.buffer.asUint8List();

    // Temp Dir Using path_provider
    final tempDir = await getTemporaryDirectory();

    // The Id Card Generation
    File file = await File('${tempDir.path}/${face.name}.png').create();

    // Finally write the file
    await file.writeAsBytes(pngBytes!);

    // Share the file
    await SharePlus.instance.share(
      ShareParams(files: [XFile(file.path)], text: 'Your Id Card'),
    );
  }
}
