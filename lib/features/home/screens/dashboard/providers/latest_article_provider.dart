import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/features/home/screens/dashboard/services/dashboard_details_service.dart';

class LatestArticleProvider extends ChangeNotifier {
  /// Variables
  String? _channelId;
  ArticleModel? _article;
  String? _error;
  bool _isLoading = false;
  StreamSubscription<Map<String, dynamic>?>? _articleSubscription;

  /// Getters
  bool get hasChannelId => _channelId != null;

  ArticleModel? get article => _article;

  String? get error => _error;

  bool get isLoading => _isLoading;

  bool get hasError => _error != null;

  bool get hasArticle => _article != null;

  void initializeArticleStream(String channelId) {
    _channelId = channelId;
    if (_isLoading) return;
    _clearError();
    _setLoading(true);

    // Cancel any existing subscription
    _articleSubscription?.cancel();

    if (hasChannelId && _channelId!.isNotEmpty) {
      _articleSubscription =
          DashboardDetailsService.mostRecentArticle(_channelId!).listen(
            _handleArticleData,
            onError: _handleError,
            onDone: _handleStreamDone,
            cancelOnError: false,
          );
    } else {
      _handleError('No articles found');
    }
  }

  void _handleArticleData(Map<String, dynamic>? data) {
    try {
      if (data != null && data.isNotEmpty) {
        final newArticle = ArticleModel.fromJson(data);

        if (_article?.id != newArticle.id) {
          _article = newArticle;
          _clearError();
        }
      } else {
        _article = null;
        _error = "No article yet";
      }
    } catch (e) {
      _handleError(e);
    } finally {
      _setLoading(false);
    }
  }

  void _handleError(dynamic error) {
    debugPrint("LATEST_ARTICLE_PROVIDER_ERROR: $error");
    _error = kDebugMode ? error.toString() : "Failed to load article.";
    _article = null;
  }

  void _handleStreamDone() {
    debugPrint('LATEST_ARTICLE_PROVIDER: Stream Complete');
    _setLoading(false);
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  Future<void> refreshArticle() async {
    if (hasChannelId) {
      initializeArticleStream(_channelId!);
    }
  }

  void reset() {
    _channelId = null;
    _article = null;
    _error = null;
    _isLoading = false;
    _articleSubscription = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _articleSubscription?.cancel();
    super.dispose();
  }
}
