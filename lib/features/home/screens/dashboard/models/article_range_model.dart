import 'package:vyoma/features/home/screens/dashboard/pages/dashboard_page.dart';

/// This Class Model is for the range of the articles being fetched starting
/// from [from] to [to], used for [DashboardPage]
class ArticleRange {
  final int from;
  final int to;

  ArticleRange({required this.from, required this.to});
}
