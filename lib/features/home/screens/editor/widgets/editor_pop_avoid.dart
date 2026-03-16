import 'package:flutter/material.dart';
import 'package:vyoma/core/widgets/confirming_dialog.dart';

class EditorPopAvoid {
  EditorPopAvoid._();

  static Future<void> call(BuildContext context) async {
    final continue_ = await showConfirmDialog(
      context: context,
      title: 'Unsaved Changes',
      message: 'You have unsaved changes. Do you want to discard them?',
      icon: Icons.warning_amber_rounded,
      iconColor: Colors.orange,
      yesColor: Colors.brown,
      noColor: Colors.grey.shade400,
      yesText: 'Continue',
      noText: 'Discard',
    );

    if (context.mounted && continue_ != null) {
      if (!continue_) {
        Navigator.of(context).pop();
      }
    }
  }
}
