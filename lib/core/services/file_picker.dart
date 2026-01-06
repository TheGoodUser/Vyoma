import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vyoma/core/constants/strings.dart';

class AppFilePicker {
  // now this class cannot be instantiated
  AppFilePicker._();

  /// Gallery Image Insertion
  static Future<String> insertImage() async {
    if (await Permission.photos.request().isGranted ||
        await Permission.storage.isGranted) {
      XFile? pickedFile = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );
      if (pickedFile == null) return '';

      String imagePath = pickedFile.path;
      return imagePath;
    }
    return '';
  }

  /// Gallery Video Insertion
  static Future<String> insertVideo() async {
    if (await Permission.videos.request().isGranted ||
        await Permission.storage.isGranted) {
      XFile? pickedFile = await ImagePicker().pickVideo(
        source: ImageSource.gallery,
      );
      if (pickedFile == null) return '';

      final File file = File(pickedFile.path);
      int fileSize = await file.length();

      if (fileSize < AppStrings.maxSizeBytes) {
        String videoPath = pickedFile.path;
        return videoPath;
      }
      debugPrint(
        'TOTAL SIZE: ${(fileSize / (1024 * 1024)).toStringAsFixed(2)} MB '
            '|| '
        'SIZE LIMIT: ${(AppStrings.maxSizeBytes / (1024 * 1024)).toStringAsFixed(2)}MB',
      );
    }
    return '';
  }

  /// Audio Insertion
  static Future<String> insertAudio() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
      allowMultiple: false,
    );
    if (result != null &&
        result.files.isNotEmpty &&
        result.files.single.path != null) {
      String filePath = result.files.single.path!;
      final validAudioExtensions = [
        'mp3',
        'wav',
        'aac',
        'm4a',
        'ogg',
        'flac',
        'wma',
        'opus',
        'amr',
        'aiff',
      ];
      String extension = filePath.toLowerCase().split('.').last;
      if (!validAudioExtensions.contains(extension)) {
        return '';
      }
      return filePath;
    }
    return '';
  }
}
