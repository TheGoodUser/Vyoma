import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/features/home/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/editor/widgets/box_title.dart';

class ExclusiveStoryTile extends StatelessWidget {
  const ExclusiveStoryTile({super.key});

  @override
  Widget build(BuildContext context) {
    final ref = context.watch<ArticleContentProvider>();
    final articleObj = ref.articleModel;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: AppStrings.exclusiveStoryTitle),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFF5E6F0),
            border: Border.all(color: const Color(0xFF2D2D2D), width: 2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    spacing: 7,
                    children: [
                      // Star icon
                      const Icon(
                        Icons.auto_awesome,
                        color: Color(0xFFE91E8C),
                        size: 25,
                      ),

                      Text(
                        AppStrings.exclusiveStoryTag,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF2D2D2D),
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    AppStrings.exclusiveStoryMessage,
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF7D7D7D),
                      height: 1.3,
                    ),
                  ),
                ],
              ),
              // Toggle switch
              GestureDetector(
                onTap: () {
                  if (articleObj != null) {
                    articleObj.isExclusive = !(articleObj.isExclusive ?? true);
                    ref.updateArticleModel(articleObj);
                  }
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 52,
                  height: 32,
                  decoration: BoxDecoration(
                    color: articleObj?.isExclusive ?? false
                        ? const Color(0xFFE91E8C)
                        : const Color(0xFFD1D1D1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: AnimatedAlign(
                    duration: const Duration(milliseconds: 200),
                    alignment: articleObj?.isExclusive ?? false
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
