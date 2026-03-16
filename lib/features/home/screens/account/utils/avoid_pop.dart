import 'package:flutter/material.dart';
import 'package:vyoma/core/widgets/confirming_dialog.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class AvoidPop {
  AvoidPop._();

  static Future<void> call(
    BuildContext context,
    AccDetailsMgmtProvider provider,
  ) async {
    final save = await showConfirmDialog(
      context: context,
      title: 'Unsaved Changes',
      message: 'You have unsaved changes. Do you want to discard them?',
      icon: Icons.warning_amber_rounded,
      iconColor: Colors.orange,
      yesColor: Colors.brown,
      noColor: Colors.grey.shade400,
      yesText: 'Update',
      noText: 'Discard',
    );

    if (save != null && context.mounted) {
      if (!save) {
        provider.downloadData();
        Navigator.pop(context);
      }
    }
  }
}
