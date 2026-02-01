enum FileType {
  video,
  image,
  audio,
  iframe;

  /// Returns [FileType] based on the html tag provided
  static FileType typeOf(String value) {
    FileType? type;
    if (value.contains('video')) {
      type = FileType.video;
    } else if (value.contains('img')) {
      type = FileType.image;
    } else if (value.contains('iframe')) {
      type = FileType.video;
    } else {
      // TODO: This else case cannot be ignored easily (TGU)
      type = FileType.audio;
    }

    return type;
  }
}
