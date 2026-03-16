import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/features/home/screens/account/providers/id_card_transfer_provider.dart';

class IdCardTransferDialog extends StatelessWidget {
  const IdCardTransferDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<IdCardTransferProvider>(
      builder: (context, provider, child) {
        String? message;

        // Error Messages
        if (provider.hasError) {
          message = provider.error;
        }

        if (provider.hasError) {
          message = provider.error;
        }

        // loading messages
        if (provider.isLoading) {
          message = 'Downloading';
        }

        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          contentPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 24),
              Text(
                message ?? "Completing",
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "Please wait while ID Card being generated",
                style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        );
      },
    );
  }
}
