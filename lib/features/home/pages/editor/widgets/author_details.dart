import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/core/widgets/custom_snack_bar.dart';
import 'package:vyoma/features/home/pages/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class AuthorDetails extends StatelessWidget {
  const AuthorDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<ArticleContentProvider, AccDetailsMgmtProvider>(
      builder: (context, acProvider, accProvider, child) {
        if (acProvider.hasArticle && accProvider.dataDownloaded && acProvider.article?.author != null) {
          final article = acProvider.article;
          return _wrapper(context, article!);
        } else {

          if (accProvider.isDownloading) {
            return Center(child: LinearProgressIndicator());
          }

          if (accProvider.hasError) {
            return Center(child: Text(accProvider.error));
          }

          if (accProvider.dataDownloaded) {
            final article = ArticleModel(
              authorImage: accProvider.profilePicPath,
              author: accProvider.fullName,
            );
            return _wrapper(context, article);
          }
        }

        return Center(child: LinearProgressIndicator());
      },
    );
  }

  Widget _wrapper(BuildContext context, ArticleModel article) {
    return GestureDetector(
      onTap: () {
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
            CircleAvatar(
              backgroundImage: NetworkImage(article.authorImage!),
              radius: 27.5,
            ),
            Text(
              article.author!,
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                decoration: TextDecoration.none,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
