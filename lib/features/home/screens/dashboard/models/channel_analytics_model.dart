class ChannelAnalyticsModel {
  int totalViews = 0;
  int totalArticles = 0;
  int totalShares = 0;

  ChannelAnalyticsModel({
    required this.totalViews,
    required this.totalArticles,
    required this.totalShares,
  });

  ChannelAnalyticsModel.fromJson(Map<String, dynamic> json) {
    totalViews = json['total_views'] ?? 0;
    totalArticles = json['total_articles'] ?? 0;
    totalShares = json['total_shares'] ?? 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_views'] = totalViews;
    data['total_articles'] = totalArticles;
    data['total_shares'] = totalShares;
    return data;
  }
}
