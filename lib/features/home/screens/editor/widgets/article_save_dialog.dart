import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/delta_to_html_provider.dart';
import 'package:vyoma/features/local_storage/articles/providers/article_store_provider.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class ArticleSaveDialog extends StatefulWidget {
  final List<Map<String, dynamic>> deltaJson;

  const ArticleSaveDialog({super.key, required this.deltaJson});

  @override
  State<ArticleSaveDialog> createState() => _ArticleSaveDialogState();
}

class _ArticleSaveDialogState extends State<ArticleSaveDialog> {
  @override
  void initState() {
    super.initState();

    final converterProvider = context.read<DeltaToHtmlProvider>();
    final accDetailProvider = context.read<AccDetailsMgmtProvider>();
    final articleProvider = context.read<ArticleContentProvider>();
    final articleStoreProvider = context.read<ArticleStoreProvider>();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      // 1. Wait for conversion to finish
      await converterProvider.startConversion(widget.deltaJson);

      // 2. Trigger the upload immediately after while dialog is still open
      await articleStoreProvider.add(
        converterProvider,
        accDetailProvider,
        articleProvider,
      );

      if (mounted) {
        if (!articleStoreProvider.hasError) {
          /// Close the Dialog
          Navigator.of(context).pop();

          /// Close the Editor (back to home/list)
          Navigator.of(context).pop();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<DeltaToHtmlProvider, ArticleStoreProvider>(
      builder: (context, d2HProvider, articleSaveProvider, child) {
        String? message;
        // Error Messages
        if (d2HProvider.hasError) {
          message = d2HProvider.error;
        }
        if (articleSaveProvider.hasError) {
          message = articleSaveProvider.error;
        }

        // loading messages
        if (d2HProvider.isLoading) {
          message = 'Converting data';
        }
        if (articleSaveProvider.isLoading) {
          message = 'Saving on the device';
        }

        return PopScope(
          canPop: !(d2HProvider.isLoading || articleSaveProvider.isLoading),
          child: AlertDialog(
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
                  message ?? "Saving",
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Please wait while article being saved",
                  style: Theme.of(context).textTheme.headlineSmall!.copyWith(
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
