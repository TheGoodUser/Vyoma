import 'package:flutter/material.dart';
import 'package:vyoma/features/home/editor/models/article.dart';

/// [ArticleContentProvider] This holds the state management of articles.
class ArticleContentProvider extends ChangeNotifier {
  // model
  ArticleModel? _articleModel;

  ArticleModel? get articleModel => _articleModel;

  /*
  // article items
  String? _title;
  String? _author;
  int? _readTime;
  List<String>? _content;
  String? _publishedDate;
  String? _thumbnailImage;
  String? _authorImage;
  String? _location;
  String? _category;
  List<String>? _tags;
  List<String>? _summaryByAI;
  String? _description;
  bool? _isExclusive;

  // getter functions
  String? get title => _title;

  String? get author => _author;

  int? get readTime => _readTime;

  List<String>? get content => _content;

  String? get publishedDate => _publishedDate;

  String? get thumbnailImage => _thumbnailImage;

  String? get authorImage => _authorImage;

  String? get location => _location;

  String? get category => _category;

  List<String>? get tags => _tags;

  List<String>? get summaryByAI => _summaryByAI;

  String? get description => _description;

  bool? get isExclusive => _isExclusive;
*/

  void updateArticleModel(ArticleModel article) {
    _articleModel = article;
    notifyListeners();
  }
}
