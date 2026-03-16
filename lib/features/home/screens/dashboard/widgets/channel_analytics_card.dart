import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/home/screens/dashboard/models/channel_analytics_model.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/channel_analytics_provider.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/channel_analytics_box.dart';

class ChannelAnalyticsCard extends StatelessWidget {
  const ChannelAnalyticsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ChannelAnalyticsProvider>();
    final ChannelAnalyticsModel details =
        provider.details ??
        ChannelAnalyticsModel(totalViews: 0, totalArticles: 0, totalShares: 0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            BoxTitle(title: 'Channel Analytics'),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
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
                        value: details.totalViews.toString(),
                        icon: Icon(
                          Icons.remove_red_eye_outlined,
                          color: Color(0xFFE55050),
                        ),
                        description: 'views by now',
                      ),
                    ),
                    Expanded(
                      child: ChannelAnalyticsBox(
                        value: details.totalArticles.toString(),
                        icon: Icon(Icons.edit_note, color: Color(0xFFE55050)),
                        description: 'articles yet',
                      ),
                    ),
                  ],
                ),
                Row(
                  spacing: 5,
                  children: [
                    Expanded(
                      child: ChannelAnalyticsBox(
                        value: details.totalShares.toString(),
                        icon: Icon(Icons.share, color: Color(0xFFE55050)),
                        description: 'total shares',
                      ),
                    ),
                    Expanded(
                      child: ChannelAnalyticsBox(
                        value: '0',
                        icon: Icon(
                          Icons.timelapse_outlined,
                          color: Color(0xFFE55050),
                        ),
                        description: 'pending story',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
