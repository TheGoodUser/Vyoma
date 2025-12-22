import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/services/file_picker.dart';
import 'package:vyoma/features/home/editor/providers/article_content_provider.dart';

class ThumbnailSelectView extends StatefulWidget {
  const ThumbnailSelectView({super.key});

  @override
  State<ThumbnailSelectView> createState() => _ThumbnailSelectViewState();
}

class _ThumbnailSelectViewState extends State<ThumbnailSelectView> {
  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: Radius.circular(5),
        dashPattern: [8, 5],
        strokeWidth: 3,
        color: Theme.of(context).highlightColor,
        padding: EdgeInsets.all(16),
      ),
      child: SizedBox(
        height: 250,
        width: double.infinity,
        child: Column(
          spacing: 5,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () async {
                final String image = await AppFilePicker.insertImage();
                if (image.isNotEmpty) {
                  if (context.mounted) {
                    final provider = context.read<ArticleContentProvider>();
                    final articleModel = provider.articleModel;
                    if (articleModel != null) {
                      articleModel.thumbnailImage = image;
                      provider.updateArticleModel(articleModel);
                    }
                  }
                }
              },
              child: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue.shade200,
                ),
                child: Icon(
                  Icons.file_upload_outlined,
                  color: Colors.blue.shade800,
                  size: 30,
                ),
              ),
            ),
            Text(
              AppStrings.thumbnailImageSelect,
              style: Theme.of(context).textTheme.headlineSmall!.copyWith(),
            ),
          ],
        ),
      ),
    );
  }
}
