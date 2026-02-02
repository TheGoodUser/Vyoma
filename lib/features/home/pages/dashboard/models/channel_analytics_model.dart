class ChannelAnalyticsModel {
  int? totalViews;
  int? totalArticles;

  ChannelAnalyticsModel({this.totalViews, this.totalArticles});

  ChannelAnalyticsModel.fromJson(Map<String, dynamic> json) {
    totalViews = json['total_views'];
    totalArticles = json['total_articles'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_views'] = totalViews;
    data['total_articles'] = totalArticles;
    return data;
  }
}
