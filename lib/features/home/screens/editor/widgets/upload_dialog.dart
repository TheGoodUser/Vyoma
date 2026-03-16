import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_upload_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/delta_to_html_provider.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class UploadDialog extends StatefulWidget {
  final List<Map<String, dynamic>> deltaJson;

  const UploadDialog({super.key, required this.deltaJson});

  @override
  State<UploadDialog> createState() => _UploadDialogState();
}

class _UploadDialogState extends State<UploadDialog> {
  @override
  void initState() {
    super.initState();
    final converterProvider = context.read<DeltaToHtmlProvider>();
    final accDetailProvider = context.read<AccDetailsMgmtProvider>();
    final articleProvider = context.read<ArticleContentProvider>();
    final uploadProvider = context.read<ArticleUploadProvider>();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      // 1. Wait for conversion to finish
      await converterProvider.startConversion(widget.deltaJson);

      // 2. Trigger the upload immediately after while dialog is still open
      await uploadProvider.start(
        converterProvider: converterProvider,
        accDetailProvider: accDetailProvider,
        articleProvider: articleProvider,
      );

      if (mounted) {
        if (!uploadProvider.hasError) {
          /// Close the Dialog
          Navigator.of(context).pop();

          /// Close the Editor (back to home/list)
          Navigator.of(context).pop();
        } else {
          // Keep the error message visible for a bit
          await Future.delayed(const Duration(milliseconds: 3500));

          if (mounted) {
            Navigator.of(context).pop();
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<DeltaToHtmlProvider, ArticleUploadProvider>(
      builder: (context, d2HProvider, articleUploadProvider, child) {
        String? message;
        bool isError = false;

        // Error Messages
        if (d2HProvider.hasError) {
          message = d2HProvider.error;
          isError = true;
        } else if (articleUploadProvider.hasError) {
          message = articleUploadProvider.error;
          isError = true;
        } else if (d2HProvider.isLoading) {
          message = 'Converting data...';
        } else if (articleUploadProvider.isLoading) {
          message = 'Processing and Uploading...';
        }

        return PopScope(
          canPop: !(d2HProvider.isLoading || articleUploadProvider.isLoading),
          child: AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isError ? Colors.red.shade50 : Colors.grey.shade100,
                    shape: BoxShape.circle,
                  ),
                  child: isError
                      ? const Icon(Icons.error_outline, color: Colors.red, size: 32)
                      : const CircularProgressIndicator(
                          strokeWidth: 3,
                          color: Colors.black,
                        ),
                ),
                const SizedBox(height: 24),
                Text(
                  isError ? "Upload Failed" : (message ?? "Completing"),
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isError ? Colors.red : Colors.black,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  isError ? (message ?? "An unexpected error occurred") : "Please wait while your article is being processed and uploaded.",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
