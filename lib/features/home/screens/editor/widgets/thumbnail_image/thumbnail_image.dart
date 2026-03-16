import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/screens/editor/widgets/thumbnail_image/thumbnail_preview.dart';
import 'package:vyoma/features/home/screens/editor/widgets/thumbnail_image/thumbnail_select_view.dart';

class ThumbnailImage extends StatelessWidget {
  const ThumbnailImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ArticleContentProvider>(
      builder: (context, provider, child) {
        var img = provider.article?.thumbnailImage;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BoxTitle(title: AppStrings.coverImageTitle),
            img != null ? ThumbnailPreview() : ThumbnailSelectView(),
          ],
        );
      },
    );
  }
}
