import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vyoma/core/constants/enums/article_category_enum.dart';
import 'package:vyoma/features/home/screens/dashboard/models/channel_analytics_model.dart';

class DashboardDetailsService {
  static final SupabaseClient _supabase = Supabase.instance.client;
  static final _articlesTable = "articles";
  static final _articlesBucket = "article_details";

  DashboardDetailsService._();

  static String? _currentUserId() {
    final id = _supabase.auth.currentUser?.id;
    return id;
  }

  /// In realtime fetches only the most recent article
  static Stream<Map<String, dynamic>?> mostRecentArticle(String channelId) {
    final id = _currentUserId();
    if (id == null) return Stream.value(null);
    return _supabase
        .from(_articlesTable)
        .stream(primaryKey: ['id'])
        .eq('channelId', channelId)
        .order('publishedDate', ascending: false)
        .limit(1)
        .map((list) => list.isNotEmpty ? list.first : null);
  }

  /// Fetches all or category wise articles
  static Future<PostgrestList?> fetchArticle({
    ArticleCategoryEnum? category,
    required int from,
    required int to,
    required String channelId,
  }) async {
    final id = _currentUserId();
    if (id == null) return null;
    var query = _supabase
        .from(_articlesTable)
        .select()
        .eq('channelId', channelId);
    if (category != null) {
      query = query.eq('category', category.displayName);
    }
    return await query.order('publishedDate', ascending: false).range(from, to);
  }

  /// Fetches the search results (RPC)
  static Future<List<Map<String, dynamic>>> fetchSearchResults({
    required String matchValue,
    required String channelId,
  }) async {
    if (matchValue.isNotEmpty || channelId.isNotEmpty) {
      final List<Map<String, dynamic>> results = await _supabase.rpc(
        'search_results',
        params: {'match_value': matchValue, 'channel_id': channelId},
      );

      return results;
    }
    return [];
  }

  /// Fetch article based on its id and channel id (RPC)
  static Future<Map<String, dynamic>> articleFetchById(
    String articleId,
    String channelId,
  ) async {
    if (articleId.isNotEmpty || channelId.isNotEmpty) {
      final Map<String, dynamic> results = await _supabase.rpc(
        'get_article_by_id',
        params: {'article_id': articleId, 'channel_id': channelId},
      );

      return results;
    }
    return {};
  }

  /// Get Channel Analytics
  static Stream<ChannelAnalyticsModel> getChannelAnalytics(String channelId) {
    final id = _currentUserId();
    if (id == null) return Stream.value(ChannelAnalyticsModel.fromJson({}));
    return _supabase
        .rpc('get_channel_stats', params: {'channel_id': channelId})
        .asStream()
        .map((event) => ChannelAnalyticsModel.fromJson(event));
  }

  /// Delete an article table
  static Future<void> deleteArticleTable(String articleId) async {
    final id = _currentUserId();
    if (id == null) return;
    await _supabase.from(_articlesTable).delete().eq('id', articleId);
  }

  /// Delete an article storage
  static Future<void> deleteArticleStorage(
    String channelId,
    String articleId,
  ) async {
    final id = _currentUserId();
    if (id == null) return;
    final bucket = _supabase.storage.from(_articlesBucket);
    final String basePath = '$channelId/$articleId';

    List<String> allFilesToDelete = [];

    /// Recursive traversing to get all the files in side these directories
    for (String subDir in ['image', 'video', 'audio']) {
      final String fullSubPath = '$basePath/$subDir';

      // THE FILES
      final List<FileObject> files = await bucket.list(path: fullSubPath);

      if (files.isNotEmpty) {
        allFilesToDelete.addAll(
          files.map((file) => '$fullSubPath/${file.name}').toList(),
        );
      }
    }

    if (allFilesToDelete.isNotEmpty) {
      await bucket.remove(allFilesToDelete);
    }
  }
}
