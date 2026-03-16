import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/article_filter_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/articles_by_filter_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/channel_analytics_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/latest_article_provider.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

/// On app refresh
class AppRefresh {
  AppRefresh._();

  static Future<void> refresh(BuildContext context) async {
    final accProvider = context.read<AccDetailsMgmtProvider>();
    final filterProv = context.read<ArticleFilterProvider>();
    final latestArticleProvider = context.read<LatestArticleProvider>();
    final articleByFilterProvider = context.read<ArticlesByFilterProvider>();
    final channelAnalyticsProvider = context.read<ChannelAnalyticsProvider>();

    // set account details
    await accProvider.downloadData();

    /// initialize article stream via channelId (Stream)
    final String id = accProvider.details.channelId!;
    latestArticleProvider.initializeArticleStream(id);

    /// set articles by filter
    await articleByFilterProvider.initialize(
      category: filterProv.category,
      channelId: id,
    );

    /// channel analytics (Stream)
    channelAnalyticsProvider.init(id);
  }
}
