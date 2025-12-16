extension StringExtension on String {
  String toTitle() {
    if (isEmpty) return this;
    return split("pattern")
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}',
        )
        .join(' ');
  }
}
