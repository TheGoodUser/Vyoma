import 'package:flutter/foundation.dart' as foundation;
import 'package:flutter/material.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/home/screens/editor/providers/delta_to_html_provider.dart';
import 'package:vyoma/features/local_storage/articles/services/article_store_services.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class ArticleStoreProvider extends ChangeNotifier {
  String? _error;
  bool _isLoading = false;

  /// Getters
  String? get error => _error;

  bool get isLoading => _isLoading;

  bool get hasError => _error != null;

  Future<void> add(
    DeltaToHtmlProvider converterProvider,
    AccDetailsMgmtProvider accDetailProvider,
    ArticleContentProvider articleProvider,
  ) async {
    _clearError();
    _setLoading(true);
    try {
      await ArticleStoreService.add(
        converterProvider,
        accDetailProvider,
        articleProvider,
      );
    } catch (e) {
      _setError(e);
    } finally {
      _setLoading(false);
    }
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
    ArticleStoreService.clear();
    _error = null;
    _isLoading = false;
    notifyListeners();
  }
}
