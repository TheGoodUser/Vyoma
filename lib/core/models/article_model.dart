import 'package:vyoma/core/constants/enums/article_category_enum.dart';

class ArticleModel {
  String? id;
  String? title;
  String? author;
  int? readTime;
  List<String>? content;
  String? slug;
  String? publishedDate;
  String? thumbnailImage;
  String? authorImage;
  String? authorBio;
  String? updatedAt;
  String? location;
  String? category;
  List<String>? tags;
  List<String>? summaryByAI;
  String? description;
  String? articleUrl;
  int? views;
  bool? isExclusive;
  String? channelId;
  int? shares;

  ArticleModel({
    this.id,
    this.title,
    this.author,
    this.readTime,
    this.content,
    this.slug,
    this.publishedDate,
    this.thumbnailImage,
    this.authorImage,
    this.authorBio,
    this.updatedAt,
    this.location,
    this.category,
    this.tags,
    this.summaryByAI,
    this.description,
    this.articleUrl,
    this.views,
    this.isExclusive = false,
    this.channelId,
    this.shares,
  });

  ArticleModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    author = json['author'];
    readTime = json['readTime'];
    content = json['content'] != null
        ? List<String>.from(json['content'])
        : null;
    slug = json['slug'];
    publishedDate = json['publishedDate'];
    thumbnailImage = json['thumbnailImage'];
    authorImage = json['authorImage'];
    authorBio = json['authorBio'];
    updatedAt = json['updatedAt'];
    location = json['location'];
    category = ArticleCategoryEnum.fromString(
      json['category'] ?? "news",
    ).displayName;
    tags = json['tags']?.cast<String>();
    summaryByAI = json['summaryByAI']?.cast<String>();
    description = json['description'];
    articleUrl = json['articleUrl'];
    views = json['views'];
    isExclusive = json['isExclusive'];
    channelId = json['channelId'];
    shares = json['shares'] ?? 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['title'] = title;
    data['author'] = author;
    data['readTime'] = readTime;
    data['content'] = content;
    data['slug'] = slug;
    data['publishedDate'] = publishedDate;
    data['thumbnailImage'] = thumbnailImage;
    data['authorImage'] = authorImage;
    data['authorBio'] = authorBio;
    data['updatedAt'] = updatedAt;
    data['location'] = location;
    data['category'] = category;
    data['tags'] = tags;
    data['summaryByAI'] = summaryByAI;
    data['description'] = description;
    data['articleUrl'] = articleUrl;
    data['views'] = views;
    data['isExclusive'] = isExclusive;
    data['channelId'] = channelId;
    data['shares'] = shares ?? 0;
    return data;
  }
}
