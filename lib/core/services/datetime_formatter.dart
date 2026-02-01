import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:vyoma/core/constants/strings.dart';

class DatetimeFunctions {
  /// [dateTimeFormatter] converts given [dateTime] in standard
  /// [AppStrings.dateParseFormat] or [AppStrings.dateTimeParseFormat] format.
  static String dateTimeFormatter({
    required String dateTime,
    String? customFormat,
  }) {
    try {
      return DateFormat(
        customFormat ?? AppStrings.dateTimeFormat,
      ).format(DateTime.parse(dateTime).toLocal());
    } catch (e) {
      if (kDebugMode) {
        debugPrint("[dateTimeFormatter Error]: $e");
      }
      return DateFormat(AppStrings.dateTimeFormat).format(DateTime.now());
    }
  }

  static String formatTimeAgo(String timestamp) {
    // Parse the ISO8601 string (2025-12-23T16:20:00Z)
    DateTime input = DateTime.parse(timestamp).toUtc();
    DateTime now = DateTime.now().toUtc();
    Duration difference = now.difference(input);

    if (difference.inSeconds < 10) {
      return 'just recent';
    } else if (difference.inSeconds < 60) {
      return '${difference.inSeconds} sec. ago';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} mins ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hrs. ago';
    } else if (difference.inDays < 30) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays < 365) {
      int months = (difference.inDays / 30).floor();
      return '$months mon. ago';
    } else {
      int years = (difference.inDays / 365).floor();
      return '$years yrs. ago';
    }
  }
}
