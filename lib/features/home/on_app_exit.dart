import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vyoma/core/widgets/confirming_dialog.dart';

class OnAppExit {
  OnAppExit._();

  static Future<void> call(BuildContext context) async {
    final shouldExit = await showConfirmDialog(
      context: context,
      title: 'Exit App',
      message: 'Are you sure you want to exit Vyoma?',
      icon: Icons.exit_to_app_rounded,
      iconColor: Colors.redAccent,
      yesColor: Colors.redAccent,
      noColor: Colors.grey.shade400,
      yesText: 'Exit',
      noText: 'Stay',
    );

    if (shouldExit != null && context.mounted) {
      if (shouldExit) {
        await SystemNavigator.pop();
      }
    }
  }
}
