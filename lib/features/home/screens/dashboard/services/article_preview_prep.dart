import 'package:vyoma/core/models/article_model.dart';
import 'package:vyoma/features/home/screens/dashboard/services/dashboard_details_service.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';

class ArticlePreview {
  final ArticleContentProvider provider;

  ArticlePreview(this.provider);

  fetch({
    required String articleId,
    required String channelId,
  }) async {
    final data = await DashboardDetailsService.articleFetchById(
      articleId,
      channelId,
    );
    if (data.isNotEmpty) {
      final articleModel = ArticleModel.fromJson(data);
      provider.setArticle(articleModel);
    }
    // else statement will be managed afterwards
  }
}
