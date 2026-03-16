import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_by_id_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_card.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_card_shimmer.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/article_error_card.dart';
import 'package:vyoma/features/home/screens/editor/screens/editor_screen.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// This widget shows a preview after the search result is selected in search field
/// Args :-
///   [articleId] & [channelId] are important
///                   OR
///              [articleModel]
///   One of them has to provided as arguments
class ArticleSmallPreview extends StatefulWidget {
  final String? articleId;
  final String? channelId;
  final ArticleModel? articleModel;

  const ArticleSmallPreview({
    super.key,
    this.articleId,
    this.channelId,
    this.articleModel,
  });

  @override
  State<ArticleSmallPreview> createState() => _ArticleSmallPreviewState();
}

class _ArticleSmallPreviewState extends State<ArticleSmallPreview> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.articleId != null && widget.channelId != null) {
        context.read<ArticleByIdProvider>().fetchArticleById(
          widget.articleId!,
          widget.channelId!,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.articleModel == null
        ? Consumer<ArticleByIdProvider>(
            builder: (context, provider, child) {
              if (provider.isLoading) {
                return _wrapper(child: ArticleCardShimmer());
              }

              if (provider.hasError) {
                return _wrapper(
                  child: ArticleErrorCard(message: provider.error),
                );
              }

              if (provider.hasArticle) {
                return _wrapper(
                  child: _articleCardBuilder(provider.articleModel!),
                );
              }

              // Load the default
              return _articleCardBuilder(
                ArticleModel.fromJson(AppStrings.sampleArticle),
              );
            },
          )
        : _articleCardBuilder(widget.articleModel!);
  }

  Widget _wrapper({required Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [child],
      ),
    );
  }

  Widget _articleCardBuilder(ArticleModel model) {
    return _wrapper(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ArticleCard(articleObj: model),
          const SizedBox(height: 20),
          Row(
            children: [
              // Edit Button
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditorScreen(article: model),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(color: Colors.grey.shade300, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: Icon(Icons.edit, color: Colors.grey.shade800),
                  label: Text(
                    'Edit',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Preview
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    final provider = context.read<AccDetailsMgmtProvider>();
                    if (provider.hasWebUrl) {
                      final url =
                          '${provider.details.channelUrl}/${model.location}/${model.category}/${model.slug}';
                      final webViewController = WebViewController()
                        ..setJavaScriptMode(JavaScriptMode.unrestricted)
                        ..loadRequest(Uri.parse(url));
                      showDialog(
                        context: context,
                        builder: (context) {
                          return WebViewWidget(controller: webViewController);
                        },
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Colors.brown,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  iconAlignment: IconAlignment.end,
                  icon: Icon(Icons.north_east, color: Colors.white),
                  label: Text(
                    'Preview',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
