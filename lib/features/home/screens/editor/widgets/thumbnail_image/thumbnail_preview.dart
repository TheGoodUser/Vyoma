import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/services/network_url_validator.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';

class ThumbnailPreview extends StatelessWidget {
  const ThumbnailPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ArticleContentProvider>(
      builder: (context, provider, child) {
        final String imageUrl = provider.article!.thumbnailImage!;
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
                image: isNetworkUrl(imageUrl)
                    ? NetworkImage(imageUrl)
                    : FileImage(File(imageUrl)),
              ),
            ),
            child: Align(
              // remove button
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: () {
                  if (provider.article != null) {
                    provider.article!.thumbnailImage = null;
                    provider.notify();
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
      },
    );
  }
}
