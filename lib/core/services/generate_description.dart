class GenerateDescription {
  GenerateDescription._();

  static String generate(List<String> content, {int maxLength = 160}) {
    StringBuffer buffer = StringBuffer();

    for (String fragment in content) {
      // 1. Skip images and empty breaks
      if (fragment.contains('<img') ||
          fragment.trim().isEmpty ||
          fragment == "<br>") {
        continue;
      }

      // 2. Strip HTML tags using Regex
      String cleanText = fragment.replaceAll(RegExp(r'<[^>]*>'), '').trim();

      if (cleanText.isNotEmpty) {
        buffer.write('$cleanText ');
      }

      // 3. Stop if we have enough text for 2-3 lines
      if (buffer.length >= maxLength) break;
    }

    String result = buffer.toString().trim();

    // 4. Add ellipsis if it's longer than our limit
    if (result.length > maxLength) {
      return '${result.substring(0, maxLength)}...';
    }

    return result;
  }
}
