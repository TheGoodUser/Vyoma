import 'package:flutter/material.dart';
import 'package:vyoma/core/constants/enums/article_category_enum.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_filter_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/articles_by_filter_provider.dart';

class ArticleFilterDropdown extends StatelessWidget {
  final ArticleFilterProvider filterProv;
  final ArticlesByFilterProvider articlesProv;

  const ArticleFilterDropdown({
    super.key,
    required this.filterProv,
    required this.articlesProv,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(15),
      ),
      child: PopupMenuButton<ArticleCategoryEnum>(
        onSelected: (ArticleCategoryEnum category) async {
          // Sync both providers
          filterProv.setCategory(category);
          await articlesProv.filterByCategory(category);
        },
        tooltip: 'Article Category',
        elevation: 15,
        color: Colors.white,
        offset: const Offset(0, 40),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.filter_list_rounded,
              size: 18,
              color: Colors.grey.shade600,
            ),
            const SizedBox(width: 6),
            Text(
              filterProv.category?.displayName ?? 'All',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        itemBuilder: (context) => ArticleCategoryEnum.values.map((e) {
          final bool isSelected = filterProv.category == e;
          return PopupMenuItem<ArticleCategoryEnum>(
            value: e,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? Colors.greenAccent.shade200
                    : null,
                borderRadius: BorderRadius.circular(8),
                border: isSelected
                    ? Border.all(color: Colors.greenAccent)
                    : null,
              ),
              child: Text(e.displayName),
            ),
          );
        }).toList(),
      ),
    );
  }
}
