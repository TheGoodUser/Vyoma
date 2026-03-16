import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_filter_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/articles_by_filter_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_card.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_card_shimmer.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_error_card.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_filter_dropdown.dart';

class YourArticlesSection extends StatelessWidget {
  const YourArticlesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Consumer2<ArticleFilterProvider, ArticlesByFilterProvider>(
        builder: (context, filterProvider, articleByFilterProvider, child) {
          final articles = articleByFilterProvider.articles;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Header Section ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const BoxTitle(title: 'Your Articles'),
                  ArticleFilterDropdown(
                    filterProv: filterProvider,
                    articlesProv: articleByFilterProvider,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // --- Body Section: Based on Provider State ---

              // 2. Initial Loading (Shimmer)
              if (articleByFilterProvider.isLoading && articles.isEmpty)
                const ArticleCardShimmer(),

              // 3. Error State (Full page error if no data)
              if (articleByFilterProvider.hasError && articles.isEmpty)
                ArticleErrorCard(message: articleByFilterProvider.error!),

              // 4. Data List
              if (articles.isNotEmpty) ...[
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: articles.length,
                  itemBuilder: (context, index) =>
                      ArticleCard(articleObj: articles[index], clickable: true,),
                ),

                const SizedBox(height: 16),

                // 5. Load More UI logic
                _buildLoadMoreButton(articleByFilterProvider),
              ],

              // 6. Empty State (No results found)
              if (!articleByFilterProvider.isLoading &&
                  articles.isEmpty &&
                  !articleByFilterProvider.hasError)
                ArticleErrorCard(message: articleByFilterProvider.error),
            ],
          );
        },
      ),
    );
  }

  /// Pagination Button Logic
  Widget _buildLoadMoreButton(ArticlesByFilterProvider provider) {
    if (provider.hasReachedEnd) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Text(
            "No more articles to show.",
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
        ),
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: SizedBox(
          width: 150,
          child: ElevatedButton(
            onPressed: provider.isLoading ? null : () => provider.loadMore(),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: provider.isLoading
                ? const SizedBox(
                    height: 15,
                    width: 15,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text("Load More"),
          ),
        ),
      ),
    );
  }
}
