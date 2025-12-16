import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/features/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/editor/widgets/box_title.dart';

class ThumbnailPreview extends StatelessWidget {
  final String imageUrl;

  const ThumbnailPreview({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(5),
      child: Container(
        height: 250,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Theme.of(context).highlightColor),
          image: DecorationImage(
            fit: BoxFit.fitWidth,
            image: imageUrl.startsWith("http")
                ? NetworkImage(imageUrl)
                : FileImage(File(imageUrl)),
          ),
        ),
        child: Align(
          alignment: Alignment.topRight,
          child: GestureDetector(
            onTap: () {
              final provider = context.read<ArticleContentProvider>();
              final articleModel = provider.articleModel;
              if (articleModel != null) {
                articleModel.thumbnailImage = null;
                provider.updateArticleModel(articleModel);
              }
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.brown,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.delete, color: Colors.white, size: 28),
            ),
          ),
        ),
      ),
    );
  }
}
