import 'dart:io';

import 'package:flutter/material.dart';
import 'package:vyoma/core/constants/enums/article_category_enum.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/core/services/network_url_validator.dart';
import 'package:vyoma/core/widgets/confirming_dialog.dart';
import 'package:vyoma/features/home/screens/editor/screens/editor_screen.dart';
import 'package:vyoma/features/local_storage/articles/services/article_store_services.dart';

class SavedArticleCards extends StatelessWidget {
  final ArticleModel article;

  const SavedArticleCards({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final ImageProvider coverImage = safeImageManager(article);
    return Dismissible(
      key: UniqueKey(),
      direction: DismissDirection.endToStart,
      dismissThresholds: {DismissDirection.endToStart: 0.8},
      confirmDismiss: (DismissDirection direction) async {
        bool? confirmed = await showConfirmDialog(
          context: context,
          barrierDismissible: true,
          title: 'Manage Article',
          message:
              'Would you like to remove this article from your saves or edit it?',
          icon: Icons.edit_note,
          iconColor: Colors.blueAccent,
          yesText: 'Remove',
          yesColor: const Color(0xFFE53E3E),
          noText: 'Edit',
          noColor: const Color(0xFF4A5568),
        );

        if (context.mounted && confirmed != null) {
          // remove article
          if (confirmed) {
            await ArticleStoreService.remove(article.id!);
          } else {
            // edit article
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => EditorScreen(article: article),
              ),
            );
          }
        }

        return confirmed ?? false;
      },
      background: _buildDismissBackground(),
      child: Container(
        height: 130,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.grey[50]!],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
              spreadRadius: 0,
            ),
          ],
          border: Border.all(
            color: Colors.grey.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            // Drag Handle Indicator
            Container(
              width: 6,
              margin: const EdgeInsets.symmetric(vertical: 35, horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                color: Colors.grey[300],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 3,
                    height: 18,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: Colors.grey[400],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 3,
                    height: 18,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: Colors.grey[400],
                    ),
                  ),
                ],
              ),
            ),

            // Image Section with overlay
            AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
                child: Image(
                  image: coverImage,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[200],
                      child: Icon(
                        Icons.broken_image_outlined,
                        color: Colors.grey[400],
                        size: 40,
                      ),
                    );
                  },
                ),
              ),
            ),

            // Content Section
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Title Section
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            article.title ?? 'Untitled Article',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1A202C),
                              height: 1.3,
                              letterSpacing: -0.3,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 6),
                          // Author or source info
                          Text(
                            article.author!,
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),

                    // Bottom Info Bar
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: ArticleCategoryEnum.fromString(
                            article.category!,
                          ).color,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      child: Row(
                        spacing: 5,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            ArticleCategoryEnum.fromString(
                              article.category!,
                            ).iconData,
                            size: 16,
                          ),
                          Text(
                            article.category ?? "NA",
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(color: Colors.black, fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Trailing swipe indicator
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.chevron_left, color: Colors.grey[400], size: 18),
                  const SizedBox(height: 2),
                  Icon(Icons.chevron_left, color: Colors.grey[300], size: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Build the swipe background
  Widget _buildDismissBackground() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.edit_note, color: Colors.brown, size: 32),
          const SizedBox(height: 4),
          Text(
            'Take actions',
            style: TextStyle(
              color: Colors.brown,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  ImageProvider safeImageManager(ArticleModel article) {
    if (isNetworkUrl(article.thumbnailImage!)) {
      return NetworkImage(article.thumbnailImage!);
    }
    return FileImage(File(article.thumbnailImage!));
  }
}
