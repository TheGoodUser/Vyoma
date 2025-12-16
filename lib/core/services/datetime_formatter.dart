import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:vyoma/core/constants/strings.dart';

class DatetimeFormatter {
  /// [dateTimeFormatter] converts given [dateTime] in standard [AppStrings.dateParseFormat] or [AppStrings.dateTimeParseFormat] format
  static String dateTimeFormatter(String dateTime) {
    try {
      return DateFormat(
        AppStrings.dateTimeFormat,
      ).format(DateTime.parse(dateTime).toLocal());
    } catch (e) {
      if (kDebugMode) {
        debugPrint("[dateTimeFormatter Error]: $e");
      }
      return DateFormat(AppStrings.dateTimeFormat).format(DateTime.now());
    }
  }
}
