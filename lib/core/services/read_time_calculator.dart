class ReadTimeCalculator {
  /// Standard reading speed (Words Per Minute)
  static const int wordsPerMinute = 225;

  /// Calculates reading time for a given string.
  /// Returns 1 if the calculation is less than a minute.
  static int calculate(String text) {
    if (text.trim().isEmpty) return 0;

    // 1. Split by whitespace to get words
    // We use a RegExp to catch multiple spaces, tabs, and newlines
    final words = text.trim().split(RegExp(r'\s+'));
    final wordCount = words.length;

    // 2. Calculate minutes
    final minutes = (wordCount / wordsPerMinute).ceil();

    return minutes;
  }

  /// Returns a formatted string (e.g., "5 min read")
  static String format(String text) {
    final mins = calculate(text);
    if (mins <= 0) return "0 min read";
    return "$mins min read";
  }
}