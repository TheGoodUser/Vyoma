import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/core/widgets/custom_snack_bar.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/articles_by_filter_provider.dart';
import 'package:vyoma/features/home/screens/editor/models/snack_bar_messages.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/screens/editor/widgets/upload_dialog.dart';
import 'package:vyoma/features/home/providers/bottom_navigation_provider.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class PublishButton extends StatelessWidget {
  final QuillController quillController;

  const PublishButton({super.key, required this.quillController});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF38A169),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
      ),
      child: Text(
        'Upload',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          color: Colors.white,
          fontSize: 14.5,
        ),
      ),
      onPressed: () async {
        final deltaJson = quillController.document.toDelta().toJson();

        // providers
        final accProvider = context.read<AccDetailsMgmtProvider>();
        final articleByFilterProvider = context
            .read<ArticlesByFilterProvider>();
        final navProvider = context.read<BottomNavigationProvider>();
        final articleProvider = context.read<ArticleContentProvider>();

        /// error message
        final error = _validateParameters(articleProvider.article!);
        if (deltaJson.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            CustomSnackBar.inform(
              snackBarMessages: SnackBarMessages.fromJson({
                "label": "Validation Error",
                "message": 'Content should not be empty',
                "isDismissible": true,
              }),
            ),
          );
        } else if (error != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            CustomSnackBar.inform(
              snackBarMessages: SnackBarMessages.fromJson({
                "label": "Validation Error",
                "message": error,
                "isDismissible": true,
              }),
            ),
          );
        } else {
          // started conversion in dialog only
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => UploadDialog(deltaJson: deltaJson),
          );

          /// TODO: remove this afterwards
          /// Refresh the whole screen
          await articleByFilterProvider.initialize(
            category: null,
            channelId: accProvider.details.channelId!,
          );

          // go the dashboard
          navProvider.updateIndex(0);
        }
      },
    );
  }

  String? _validateParameters(ArticleModel article) {
    // Check for == null because these are REQUIRED
    if (article.category == null) {
      return 'Category is required';
    }
    if (article.title == null || article.title!.trim().isEmpty) {
      return 'Title is required';
    }
    if (article.thumbnailImage == null ||
        article.thumbnailImage!.trim().isEmpty) {
      return 'Thumbnail is required';
    }
    if (article.location == null || article.location!.trim().isEmpty) {
      return 'Location is required';
    }
    if (article.publishedDate == null) {
      return 'Published Date is required';
    }

    return null; // All checks passed
  }
}
