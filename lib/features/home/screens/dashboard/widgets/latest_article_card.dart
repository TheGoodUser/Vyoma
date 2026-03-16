import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/latest_article_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_card.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_card_shimmer.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_error_card.dart';

class LatestArticleCard extends StatelessWidget {
  const LatestArticleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BoxTitle(title: 'Most Recent'),
          const SizedBox(height: 10),
          Consumer<LatestArticleProvider>(
            builder: (context, provider, child) {
              // loading
              if (provider.isLoading) {
                return ArticleCardShimmer();
              }

              // error
              if (provider.hasError) {
                return ArticleErrorCard(message: provider.error);
              }

              // has article
              if (provider.hasArticle) {
                return ArticleCard(
                  key: Key(provider.article!.id!),
                  articleObj: provider.article!,
                  clickable: true,
                );
              }

              // empty
              return ArticleCard(
                articleObj: ArticleModel(),
                isJustOnboarded: true,
              );
            },
          ),
        ],
      ),
    );
  }
}
