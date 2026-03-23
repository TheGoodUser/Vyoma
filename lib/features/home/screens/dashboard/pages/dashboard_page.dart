import 'package:flutter/material.dart';
import 'package:vyoma/core/services/app_refresh.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/channel_analytics_card.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/latest_article_card.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/notification_builder.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/search_field.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/your_articles_section.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  late TextEditingController _searchTextController;

  @override
  void initState() {
    super.initState();
    _searchTextController = TextEditingController();
  }

  @override
  void dispose() {
    _searchTextController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {
          await AppRefresh.refresh(context);
        },
        child: Container(
          decoration: BoxDecoration(color: Colors.grey.shade300),
          child: Padding(
            padding: EdgeInsets.fromLTRB(8, 20, 8, 0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth > constraints.maxHeight) {
                  return _desktop(constraints);
                } else {
                  return _mobile();
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _mobile() => ListView(
    children: [
      // search
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [SearchField(), NotificationBuilder()],
      ),

      const SizedBox(height: 30),

      // most recent
      LatestArticleCard(),
      const SizedBox(height: 30),

      // channel analysis
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with filter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BoxTitle(title: 'Channel Analytics'),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'All',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Channel Analytics
          ChannelAnalyticsCard(),
        ],
      ),
      const SizedBox(height: 30),

      // your articles
      YourArticlesSection(),
      const SizedBox(height: 30),
    ],
  );

  Widget _desktop(BoxConstraints constraints) => Row(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SizedBox(
        width: constraints.maxWidth * .4,
        child: ListView(
          children: [
            Row(children: [SearchField(), NotificationBuilder()]),
            const SizedBox(height: 20),
            LatestArticleCard(),
          ],
        ),
      ),

      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 30),
        child: VerticalDivider(
          color: Colors.grey.shade700,
          width: 0.8,
          radius: BorderRadius.circular(10),
        ),
      ),

      Expanded(
        flex: 1,
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              expandedHeight: 300,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: ChannelAnalyticsCard(),
                collapseMode: CollapseMode.parallax,
              ),
            ),
            SliverToBoxAdapter(child: YourArticlesSection()),
          ],
        ),
      ),
    ],
  );
}
