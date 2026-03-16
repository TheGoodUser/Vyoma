import 'package:flutter/foundation.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:uuid/uuid.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/core/services/hindi_eng_slug_generator.dart';
import 'package:vyoma/core/services/read_time_calculator.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/delta_to_html_provider.dart';
import 'package:vyoma/features/home/screens/editor/services/data_upload_service.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class ArticleStoreService {
  ArticleStoreService._();

  static final _box = Hive.box(AppStrings.articleStore);

  /// Adding new articles
  static add(
    DeltaToHtmlProvider converterProvider,
    AccDetailsMgmtProvider accDetailProvider,
    ArticleContentProvider articleProvider,
  ) async {
    if (!_validateProviders(
      converterProvider,
      accDetailProvider,
      articleProvider,
    )) {
      debugPrint(
        "ARTICLE_STORE_SERVICES: Missing required data: HTML content, account details, or article",
      );
    }

    final htmlContent = converterProvider.html!;
    final String channelId = accDetailProvider.details.channelId!;

    // Prepare article metadata
    _prepareArticleMetadata(
      article: articleProvider.article!,
      channelId: channelId,
      accDetailProvider: accDetailProvider,
      htmlContent: converterProvider.html!,
    );

    /// parsing html content
    final List<String> contentData = await ArticleUploadService.getContentMedia(
      isBeingSaved: true,
      htmlContent: htmlContent,
      channelId: channelId,
      articleId: articleProvider.article!.id!,
      channelName: accDetailProvider.details.channelName!,
    );

    /// set article content
    articleProvider.article!.content = contentData;

    final article = articleProvider.article!;

    _box.put(article.id, article.toJson());
  }

  /// Removing articles
  static remove(String id) async {
    if (_box.isNotEmpty && _box.containsKey(id)) {
      await _box.delete(id);
    }
  }

  static ValueListenable<Box> articleListenable() {
    return _box.listenable();
  }

  static void clear() async {
    await _box.clear();
  }

  static bool _validateProviders(
    DeltaToHtmlProvider converterProvider,
    AccDetailsMgmtProvider accDetailProvider,
    ArticleContentProvider articleProvider,
  ) {
    return converterProvider.hasHtml &&
        accDetailProvider.hasData &&
        articleProvider.hasArticle;
  }

  /// This will ensure the following article details are fulfilled
  static void _prepareArticleMetadata({
    required ArticleModel article,
    required String channelId,
    required AccDetailsMgmtProvider accDetailProvider,
    required String htmlContent,
  }) {
    // Generate unique ID if not exists
    article.id ??= const Uuid().v4();

    // Generate slug from title
    article.slug ??= hi2EngSlug(article.title!);

    // set views
    article.views ??= 0;

    // Set URL structure
    article.articleUrl ??=
        '/${article.location}/${article.category}/${article.slug}';

    // Set channel ID
    article.channelId ??= channelId;

    // Set author information
    article.author ??= accDetailProvider.details.name;
    article.authorImage ??= accDetailProvider.details.avatarUrl;
    article.authorBio ??= '';

    // Set timestamps
    article.updatedAt ??= DateTime.now().toIso8601String();

    // Calculate read time
    article.readTime ??= ReadTimeCalculator.calculate(htmlContent);

    // Initialize empty fields
    article.tags ??= [];
    article.summaryByAI ??= [];
  }
}
