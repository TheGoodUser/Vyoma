import 'package:path/path.dart' as p;

  /// Returns with '.'
  /// example: '.jpg', '.mp4', etc.
String getFileExtension(String fileName) {
  return p.extension(fileName).toLowerCase();
}