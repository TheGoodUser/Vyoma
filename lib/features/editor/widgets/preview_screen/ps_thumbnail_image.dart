import 'dart:io';

import 'package:flutter/material.dart';

class PsThumbnailImage extends StatelessWidget {
  /// [imagePath] can be either a local file path or network url
  final String imagePath;

  const PsThumbnailImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return imagePath.contains("http")
        ? Image.network(imagePath, width: double.infinity)
        : Image.file(width: double.infinity, File(imagePath));
  }
}
