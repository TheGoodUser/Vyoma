import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:vyoma/core/models/article_model.dart';

/// [ArticleContentProvider] This holds the state management of articles.
class ArticleContentProvider extends ChangeNotifier {
  /// variables
  ArticleModel? _articleModel;
  bool _isLoading = false;
  String? _error;

  /// getters
  bool get hasArticle => _articleModel != null;

  bool get hasError => _error != null;

  bool get isLoading => _isLoading;

  String? get error => _error;

  ArticleModel? get article => _articleModel;

  /// setters
  void setArticle(ArticleModel article) {
    _clearData();
    _clearError();
    _setLoading(true);
    try {
      _articleModel = article;
    } catch (e) {
      _setError(e);
    } finally {
      _setLoading(false);
    }
    _articleModel = article;
    notifyListeners();
  }

  /// Setters
  void _clearData() {
    _articleModel = null;
    notifyListeners();
  }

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

  void notify() {
    notifyListeners();
  }

  void reset() {
    _articleModel = null;
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}
