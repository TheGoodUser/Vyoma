import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/core/services/generate_description.dart';
import 'package:vyoma/core/services/hindi_eng_slug_generator.dart';
import 'package:vyoma/core/services/read_time_calculator.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/delta_to_html_provider.dart';
import 'package:vyoma/features/home/screens/editor/services/data_upload_service.dart';
import 'package:vyoma/features/local_storage/articles/services/article_store_services.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class ArticleUploadProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;

  /// Getters
  String? get error => _error;

  bool get hasError => _error != null;

  bool get isLoading => _isLoading;

  /// [channelName] is required for watermarking image
  Future<bool> start({
    required DeltaToHtmlProvider converterProvider,
    required AccDetailsMgmtProvider accDetailProvider,
    required ArticleContentProvider articleProvider,
  }) async {
    _clearError();
    _setLoading(true);
    try {
      // Validate prerequisites
      if (!_validateProviders(
        converterProvider,
        accDetailProvider,
        articleProvider,
      )) {
        _setError(
          "Missing required data: HTML content, account details, or article",
        );
        return false;
      }

      final article = articleProvider.article!;
      final String channelId = accDetailProvider.details.channelId!;

      // Prepare article metadata
      _prepareArticleMetadata(
        article: article,
        channelId: channelId,
        accDetailProvider: accDetailProvider,
        htmlContent: converterProvider.html!,
      );

      // Upload and process content
      await _uploadArticleContent(
        article: article,
        channelId: channelId,
        htmlContent: converterProvider.html!,
        channelName: accDetailProvider.details.channelName!,
      );

      // Upload cover image
      await _uploadCoverImage(
        article: article,
        channelId: channelId,
        channelName: accDetailProvider.details.channelName!,
      );

      /// Update article details in table
      await ArticleUploadService.upsertToTable(article.toJson(), article.id!);

      /// Remove the article from draft (if it exists there)
      await ArticleStoreService.remove(article.id!);
      return true;
    } catch (e) {
      FirebaseAnalytics.instance.logEvent(
        name: 'article_upload_error',
        parameters: {"logs": e.toString()},
      );
      _setError(e);
    } finally {
      _setLoading(false);
    }
    return false;
  }

  // Helper Methods
  bool _validateProviders(
    DeltaToHtmlProvider converterProvider,
    AccDetailsMgmtProvider accDetailProvider,
    ArticleContentProvider articleProvider,
  ) {
    return converterProvider.hasHtml &&
        accDetailProvider.hasData &&
        articleProvider.hasArticle;
  }

  /// This will ensure the following article details are fulfilled
  void _prepareArticleMetadata({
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
    article.authorBio ??= ''; // TODO: Add author bio if available

    // Set timestamps
    article.updatedAt ??= DateTime.now().toIso8601String();

    // Calculate read time
    article.readTime ??= ReadTimeCalculator.calculate(htmlContent);

    // Initialize empty fields
    article.tags ??= [];
    article.summaryByAI ??= [];
  }

  /// [channelName] is required for watermarking
  Future<void> _uploadArticleContent({
    required ArticleModel article,
    required String channelId,
    required String htmlContent,
    required String channelName,
  }) async {
    // Process and upload content media
    final List<String> contentData = await ArticleUploadService.getContentMedia(
      htmlContent: htmlContent,
      channelId: channelId,
      articleId: article.id!,
      channelName: channelName,
    );

    article.content = contentData;

    // Generate description from content
    article.description = GenerateDescription.generate(contentData);
  }

  /// [channelName] is required for watermarking
  Future<void> _uploadCoverImage({
    required ArticleModel article,
    required String channelId,
    required String channelName,
  }) async {
    final coverImageUrl = await ArticleUploadService.getCoverImageUrl(
      channelId: channelId,
      articleId: article.id!,
      coverImagePath: article.thumbnailImage!,
      channelName: channelName,
    );

    article.thumbnailImage = coverImageUrl;
  }

  /// Setters
  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  void _setError(dynamic e) {
    debugPrint(e.toString());
    _error = foundation.kDebugMode
        ? e.toString()
        : "Something went wrong, please try again!";
  }

  void reset() {
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}
