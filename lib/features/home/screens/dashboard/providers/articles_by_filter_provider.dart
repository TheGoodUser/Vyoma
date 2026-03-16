import 'package:flutter/foundation.dart';
import 'package:vyoma/core/constants/enums/article_category_enum.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/features/home/screens/dashboard/models/article_range_model.dart';
import 'package:vyoma/features/home/screens/dashboard/services/dashboard_details_service.dart';

class ArticlesByFilterProvider extends ChangeNotifier {
  // State
  String? _channelId;

  final List<ArticleModel> _articles = [];
  String? _error;
  bool _isLoading = false;
  bool _hasReachedEnd = false;
  ArticleCategoryEnum? _currentCategory;

  // Pagination config
  static const int _pageSize = 4;
  int _currentPage = 0;

  /// Getters
  bool get hasChannelId => _channelId != null;

  List<ArticleModel> get articles => List.unmodifiable(_articles);

  String? get error => _error;

  bool get isLoading => _isLoading;

  bool get hasError => _error != null;

  bool get hasArticles => _articles.isNotEmpty;

  bool get hasReachedEnd => _hasReachedEnd;

  bool get canLoadMore => !_isLoading && !_hasReachedEnd;

  int get totalArticles => _articles.length;

  ArticleRange get range => ArticleRange(
    from: _currentPage * _pageSize,
    to: (_currentPage + 1) * _pageSize,
  );

  /// Initialize - Fetch first page
  Future<void> initialize({
    ArticleCategoryEnum? category,
    required String channelId,
  }) async {
    _reset();
    _currentCategory = category;
    _channelId = channelId;
    await fetchArticles(category: category);
  }

  /// Load more articles (pagination)
  Future<void> loadMore() async {
    if (!canLoadMore) {
      debugPrint(
        'ARTICLES_PROVIDER: Cannot load more (loading: $_isLoading, reached end: $_hasReachedEnd)',
      );
      return;
    }

    _currentPage++;
    await fetchArticles(category: _currentCategory, isLoadMore: true);
  }

  /// Fetch articles
  Future<void> fetchArticles({
    ArticleCategoryEnum? category,
    bool isLoadMore = false,
  }) async {
    if (_isLoading) {
      debugPrint('ARTICLES_PROVIDER: Already loading, skipping request');
      return;
    }

    _setLoading(true);
    if (!isLoadMore) {
      _clearError();
    }

    try {
      final from = _currentPage * _pageSize;
      final to = from + _pageSize;

      debugPrint(
        'ARTICLES_PROVIDER: Fetching articles [$from, $to] for category: ${category?.name ?? "all"}',
      );

      if (hasChannelId && _channelId!.isNotEmpty) {
        final data = await DashboardDetailsService.fetchArticle(
          from: from,
          to: to,
          category: category,
          channelId: _channelId!,
        );

        if (data != null && data.isNotEmpty) {
          final newArticles = data
              .map((json) => ArticleModel.fromJson(json))
              .toList();

          // Remove duplicates based on article ID
          final existingIds = _articles.map((a) => a.id).toSet();
          final uniqueArticles = newArticles
              .where((article) => !existingIds.contains(article.id))
              .toList();

          if (uniqueArticles.isNotEmpty) {
            _articles.addAll(uniqueArticles);
            _clearError();
            debugPrint(
              'ARTICLES_PROVIDER: Loaded ${uniqueArticles.length} new articles. Total: ${_articles.length}',
            );
          }

          // Check if we've reached the end
          if (data.length < _pageSize) {
            _hasReachedEnd = true;
            debugPrint('ARTICLES_PROVIDER: Reached end of articles');
          }
        } else {
          _hasReachedEnd = true;

          if (_articles.isEmpty) {
            _error = "No articles found";
          } else {
            debugPrint('ARTICLES_PROVIDER: No more articles to load');
          }
        }
      } else {
        _error = "No articles found";
      }
    } catch (e, stackTrace) {
      _handleError(e, stackTrace, isLoadMore);
    } finally {
      _setLoading(false);
    }
  }

  /// Refresh articles (pull to refresh)
  Future<void> refresh({ArticleCategoryEnum? category}) async {
    _reset();
    _currentCategory = category;
    await fetchArticles(category: category);
  }

  /// Filter by category
  Future<void> filterByCategory(ArticleCategoryEnum? category) async {
    if (_currentCategory == category) {
      debugPrint(
        'ARTICLES_PROVIDER: Already filtering by ${category?.name ?? "all"}',
      );
      return;
    }

    _reset();
    _currentCategory = category;
    await fetchArticles(category: category);
  }

  /// Clear all filters
  Future<void> clearFilters() async {
    if (_currentCategory == null) return;

    _reset();
    _currentCategory = null;
    await fetchArticles();
  }

  /// Private helper methods
  void _reset() {
    _articles.clear();
    _currentPage = 0;
    _hasReachedEnd = false;
    _error = null;
    _isLoading = false;
  }

  void _setLoading(bool isLoading) {
    if (_isLoading != isLoading) {
      _isLoading = isLoading;
      notifyListeners();
    }
  }

  void _clearError() {
    _error = null;
  }

  void _handleError(dynamic error, StackTrace stackTrace, bool isLoadMore) {
    debugPrint('ARTICLES_PROVIDER ERROR: $error');
    if (kDebugMode) {
      debugPrint('Stack trace: $stackTrace');
    }

    _error = kDebugMode
        ? error.toString()
        : "Failed to load articles. Please try again.";

    // Don't clear existing articles on load more error
    if (!isLoadMore) {
      _articles.clear();
    } else {
      // Roll back page increment on error
      if (_currentPage > 0) {
        _currentPage--;
      }
    }
  }

  void reset() {
    _channelId = null;

    _articles.clear();
    _error = null;
    _isLoading = false;
    _hasReachedEnd = false;
    _currentCategory = null;

    // Pagination config
    _currentPage = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _articles.clear();
    super.dispose();
  }
}
