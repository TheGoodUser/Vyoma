import 'package:flutter/material.dart';

class SnackBarMessages {
  String? label;
  String? message;
  String? actionButtonLabel;
  VoidCallback? onPressed;
  bool? isDismissible;
  Duration? duration;

  SnackBarMessages({
    this.label,
    this.message,
    this.actionButtonLabel,
    this.onPressed,
    this.isDismissible,
    this.duration,
  });

  /// Args: -
  ///     String? [label]
  ///     String? [message]
  ///     String? [actionButtonLabel]
  ///     VoidCallback? [onPressed]
  ///     bool? [isDismissible]
  ///     String? [duration]
  /// Returns: -
  ///   [null]
  SnackBarMessages.fromJson(Map<String, dynamic> json) {
    label = json['label'];
    message = json['message'];
    actionButtonLabel = json['actionButtonLabel'];
    onPressed = json['onPressed'];
    isDismissible = json['isDismissible'];
    duration = json['duration'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['label'] = label;
    data['message'] = message;
    data['actionButtonLabel'] = actionButtonLabel;
    data['onPressed'] = onPressed;
    data['isDismissible'] = isDismissible;
    data['duration'] = duration;
    return data;
  }
}
