import 'package:flutter/foundation.dart';
import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/features/home/screens/dashboard/services/dashboard_details_service.dart';

class ArticleByIdProvider extends ChangeNotifier {
  ArticleModel? _articleModel;
  bool _isLoading = false;
  String? _error;

  bool get hasArticle => _articleModel != null;

  bool get hasError => _error != null;

  ArticleModel? get articleModel => _articleModel;

  bool get isLoading => _isLoading;

  String? get error => _error;

  Future<void> fetchArticleById(String articleId, String channelId) async {
    _clearError();
    _setLoading(true);
    try {
      final data = await DashboardDetailsService.articleFetchById(
        articleId,
        channelId,
      );
      if (data.isEmpty) {
        _setError("fetching by id caused to be empty");
        _articleModel = null;
      } else {
        _articleModel = ArticleModel.fromJson(data);
      }
    } catch (e) {
      _setError(e);
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  void _setError(dynamic e) {
    _error = kDebugMode ? e.toString() : "Article Not Found";
  }

  void reset() {
    _articleModel = null;
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}
