import 'package:flutter/material.dart';
import 'package:vyoma/core/constants/enums/article_category_enum.dart';

class ArticleFilterProvider extends ChangeNotifier {
  ArticleCategoryEnum? _category;

  /// getter
  ArticleCategoryEnum? get category => _category;

  /// setter
  void setCategory(ArticleCategoryEnum category) {
    _category = category;
    notifyListeners();
  }

  /// reset
  void reset() {
    _category = null;
    notifyListeners();
  }
}
