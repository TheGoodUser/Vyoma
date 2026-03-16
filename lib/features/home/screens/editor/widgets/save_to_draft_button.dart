import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/core/widgets/custom_snack_bar.dart';
import 'package:vyoma/features/home/screens/editor/models/snack_bar_messages.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/screens/editor/widgets/article_save_dialog.dart';

class SaveToDraftButton extends StatelessWidget {
  final QuillController quillController;

  const SaveToDraftButton({super.key, required this.quillController});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF4A5568),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
      ),
      child: Text(
        'Save',
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          color: Colors.white,
          fontSize: 14.5,
        ),
      ),
      onPressed: () async {
        final deltaJson = quillController.document.toDelta().toJson();

        // providers
        final articleProvider = context.read<ArticleContentProvider>();

        /// error message
        final error = _validateParameters(articleProvider.article!);
        if (error != null) {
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
          showDialog(
            barrierDismissible: false,
            context: context,
            builder: (context) => ArticleSaveDialog(deltaJson: deltaJson),
          );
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
    return null; // All checks passed
  }
}
