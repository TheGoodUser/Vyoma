import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:vyoma/features/home/screens/dashboard/services/dashboard_details_service.dart';

class ArticleDeletionProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;

  bool get isLoading => _isLoading;

  String? get error => _error;

  bool get hasError => _error != null;

  Future<void> deleteArticle(String channelId, String articleId) async {
    _clearError();
    _setLoading(true);
    try {
      await Future.wait([
        DashboardDetailsService.deleteArticleTable(articleId),
        DashboardDetailsService.deleteArticleStorage(channelId, articleId),
      ]);
    } catch (e) {
      _setError(e);
    } finally {
      _setLoading(false);
    }
  }

  void _setError(dynamic error) {
    debugPrint("ARTICLE_DELETION_PROVIDER: $error");
    _error = foundation.kDebugMode
        ? error.toString()
        : "Failed to delete article!";
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  /// reset
  void reset() {
    _clearError();
    _setLoading(false);
  }
}
