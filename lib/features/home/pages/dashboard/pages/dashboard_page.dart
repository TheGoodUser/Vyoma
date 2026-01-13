import 'package:flutter/material.dart';
import 'package:vyoma/core/services/app_refresh.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/home/pages/dashboard/widgets/channel_analytics_box.dart';
import 'package:vyoma/features/home/pages/dashboard/widgets/latest_article_card.dart';
import 'package:vyoma/features/home/pages/dashboard/widgets/notification_builder.dart';
import 'package:vyoma/features/home/pages/dashboard/widgets/search_field.dart';
import 'package:vyoma/features/home/pages/dashboard/widgets/your_articles_section.dart';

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
            child: ListView(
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
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(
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
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 5,
                          children: [
                            Row(
                              spacing: 5,
                              children: [
                                Expanded(
                                  child: ChannelAnalyticsBox(
                                    value: '208',
                                    icon: Icon(
                                      Icons.remove_red_eye_outlined,
                                      color: Color(0xFFE55050),
                                    ),
                                    description: 'views by now',
                                  ),
                                ),
                                Expanded(
                                  child: ChannelAnalyticsBox(
                                    value: '450',
                                    icon: Icon(
                                      Icons.edit_note,
                                      color: Color(0xFFE55050),
                                    ),
                                    description: 'articles yet',
                                  ),
                                ),
                              ],
                            ),
                            ChannelAnalyticsBox(
                              value: '0',
                              icon: Icon(
                                Icons.timelapse_outlined,
                                color: Color(0xFFE55050),
                              ),
                              description: 'pending articles by team',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // your articles
                YourArticlesSection(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
