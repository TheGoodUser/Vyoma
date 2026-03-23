import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:vyoma/core/constants/asset_paths.dart';
import 'package:vyoma/core/constants/enums/article_category_enum.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/core/services/app_refresh.dart';
import 'package:vyoma/core/services/datetime_formatter.dart';
import 'package:vyoma/core/widgets/confirming_dialog.dart';
import 'package:vyoma/core/widgets/error_pop_up.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_deletion_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_small_preview.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/stat_icons.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class ArticleCard extends StatefulWidget {
  final ArticleModel articleObj;
  final bool? isJustOnboarded;
  final bool? clickable;

  const ArticleCard({
    super.key,
    required this.articleObj,
    this.isJustOnboarded = false,
    this.clickable = false,
  });

  @override
  State<ArticleCard> createState() => _ArticleCardState();
}

class _ArticleCardState extends State<ArticleCard> {
  bool isUrlCopied = false;

  Future<void> setUrlCopied() async {
    isUrlCopied = true;
    setState(() {});
    await Future.delayed(const Duration(milliseconds: 500));
    isUrlCopied = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    ArticleModel? article;
    if (widget.isJustOnboarded!) {
      article = ArticleModel.fromJson(AppStrings.sampleArticle);
    } else {
      article = widget.articleObj;
    }

    final ImageProvider coverImage = NetworkImage(article.thumbnailImage!);
    final ImageProvider authorImage = NetworkImage(article.authorImage!);
    final ImageProvider errorImage = AssetImage(AssetPaths.networkErrorImg);

    final acProvider = context.read<AccDetailsMgmtProvider>();

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          if (widget.clickable != null && widget.clickable!) {
            showDialog(
              context: context,
              builder: (context) => ArticleSmallPreview(
                articleId: article!.id,
                channelId: article.channelId,
              ),
            );
          }
        },
        splashColor: Color(0xFFCAE0BC),
        highlightColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image with gradient overlay and title
              ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Stack(
                  children: [
                    // Cover image
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image(
                        width: double.infinity,
                        image: coverImage,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Image(
                            image: errorImage,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),

                    // Category
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        margin: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.brown),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        child: Row(
                          spacing: 5,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              ArticleCategoryEnum.fromString(
                                article.category!,
                              ).iconData,
                              size: 16,
                            ),
                            Text(
                              article.category ?? "NA",
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(color: Colors.black, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Gradient overlay
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Color(0xDD000000)],
                            stops: [0.3, 1.0],
                          ),
                        ),
                      ),
                    ),

                    // Title overlay
                    Positioned(
                      bottom: 16,
                      left: 16,
                      right: 16,
                      child: Text(
                        article.title!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              height: 1.3,
                              shadows: [
                                Shadow(color: Colors.black26, blurRadius: 4),
                              ],
                            ),
                      ),
                    ),
                  ],
                ),
              ),

              // Content section
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),

                  // Stats row
                  Row(
                    children: [
                      StatIcons(
                        icon: Icons.remove_red_eye_outlined,
                        count: '${article.views ?? 0}',
                      ),
                      const SizedBox(width: 24),
                      StatIcons(
                        icon: Icons.share_outlined,
                        count: '${article.shares ?? 0}',
                      ),
                      const SizedBox(width: 24),
                      StatIcons(icon: Icons.comment_outlined, count: '0'),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Divider
                  Divider(color: Colors.grey.shade300, height: 1),

                  const SizedBox(height: 10),

                  // Author and date info
                  Row(
                    children: [
                      // Author avatar
                      CircleAvatar(
                        radius: 20,
                        backgroundColor: Colors.brown.shade100,
                        backgroundImage: authorImage,
                      ),
                      const SizedBox(width: 12),

                      // Author details
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            article.author ?? "N/A",
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey.shade800,
                                ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            DatetimeFunctions.dateTimeFormatter(
                              dateTime: article.publishedDate!,
                              customFormat: 'dd MMM yyyy',
                            ),
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(
                                  fontSize: 13,
                                  color: Colors.grey.shade500,
                                ),
                          ),
                        ],
                      ),

                      Spacer(),

                      // Delete Article
                      Consumer<ArticleDeletionProvider>(
                        builder: (context, provider, child) {
                          return SizedBox(
                            height: 32,
                            child: Center(
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 2,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  backgroundColor: Colors.redAccent,
                                ),
                                onPressed: () async {
                                  if (provider.hasError) {
                                    ErrorPopUp.showErrorPopUp(context);
                                  } else {
                                    final shouldDelete = await showConfirmDialog(
                                      context: context,
                                      title: 'Delete News Article',
                                      message:
                                          'Are you sure you want to delete this news article?\nThis action cannot be undone.',
                                      icon: Icons.delete_forever_rounded,
                                      iconColor: Colors.red,
                                      yesColor: Colors.red,
                                      noColor: Colors.grey.shade400,
                                      yesText: 'Delete',
                                      noText: 'Cancel',
                                    );

                                    if (shouldDelete != null && shouldDelete) {
                                      await provider.deleteArticle(
                                        article!.channelId!,
                                        article.id!,
                                      );
                                      if (context.mounted) {
                                        await AppRefresh.refresh(context);
                                      }
                                    }
                                  }
                                },
                                iconAlignment: IconAlignment.end,
                                label: FittedBox(
                                  child: Text(
                                    provider.isLoading ? "Removing" : "Remove",
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                  ),
                                ),
                                icon: provider.isLoading
                                    ? SizedBox(
                                        height: kDefaultFontSize, // 14
                                        width: kDefaultFontSize, // 14
                                        child: const CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Icon(
                                        Icons.delete_outline,
                                        color: Colors.white,
                                        size: 15,
                                      ),
                              ),
                            ),
                          );
                        },
                      ),

                      const SizedBox(width: 12),

                      // Share
                      SizedBox(
                        height: 32,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                              // side: BorderSide(color: Colors.brown),
                            ),
                            backgroundColor: Colors.greenAccent,
                          ),
                          onPressed:
                              (article.articleUrl != null &&
                                  acProvider.hasWebUrl)
                              ? () async {
                                  // BASE URL
                                  final baseUrl =
                                      acProvider.details.channelUrl!;
                                  // ARTICLE URL
                                  final articleUrl =
                                      '${article!.location}/${article.category}/${article.slug}';
                                  final shareableUrl = Uri.parse(
                                    baseUrl + articleUrl,
                                  );

                                  // set url to clipboard
                                  await Clipboard.setData(
                                    ClipboardData(text: '$shareableUrl'),
                                  );

                                  // set data to clipboard
                                  await setUrlCopied();

                                  await SharePlus.instance.share(
                                    ShareParams(
                                      title: article.title,
                                      uri: shareableUrl,
                                    ),
                                  );
                                }
                              : null,
                          iconAlignment: IconAlignment.end,
                          label: FittedBox(
                            child: Text(
                              isUrlCopied ? "Copied" : "Share",
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(
                                    color: Colors.blueGrey.shade700,
                                    fontSize: 12,
                                  ),
                            ),
                          ),
                          icon: Icon(
                            isUrlCopied ? Icons.done_all : Icons.copy,
                            size: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
