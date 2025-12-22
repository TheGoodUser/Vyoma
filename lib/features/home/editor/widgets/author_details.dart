import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/widgets/circular_image.dart';
import 'package:vyoma/core/widgets/custom_snack_bar.dart';
import 'package:vyoma/features/home/editor/models/article.dart';
import 'package:vyoma/features/home/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/editor/widgets/box_title.dart';

class AuthorDetails extends StatefulWidget {
  const AuthorDetails({super.key});

  @override
  State<AuthorDetails> createState() => _AuthorDetailsState();
}

class _AuthorDetailsState extends State<AuthorDetails> {
  ArticleModel? _articleModel;

  @override
  void initState() {
    super.initState();
    _articleModel = context.read<ArticleContentProvider>().articleModel;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: AppStrings.authorTitle),
        _articleModel != null
            ? GestureDetector(
                onTap: () {
                  if (!mounted) return;
                  final scaffoldMessenger = ScaffoldMessenger.of(context);
                  scaffoldMessenger.showSnackBar(
                    CustomSnackBar.inform(
                      snackBarMessages: AppStrings.cannotEditAuthorInfo,
                    ),
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.black, width: 1.5),
                  ),
                  child: Row(
                    spacing: 10,
                    children: [
                      /// [DEBUG] here
                      CircularImage(
                        imageUrl: _articleModel?.authorImage ?? "NA",
                        size: 55,
                      ),
                      Text(
                        _articleModel?.author ?? "NA",
                        style: Theme.of(context).textTheme.labelMedium!
                            .copyWith(
                              decoration: TextDecoration.none,
                              color: Colors.black,
                            ),
                      ),
                    ],
                  ),
                ),
              )
            : Center(child: Text('Load default author details')),
      ],
    );
  }
}
