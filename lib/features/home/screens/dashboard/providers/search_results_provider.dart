import 'package:flutter/foundation.dart';
import 'package:vyoma/features/home/screens/dashboard/models/search_results_model.dart';
import 'package:vyoma/features/home/screens/dashboard/services/dashboard_details_service.dart';

class SearchResultsProvider extends ChangeNotifier {
  List<SearchResult>? _results;
  bool _isLoading = false;
  String? _error;

  /// getters
  bool get hasError => _error != null;

  String? get error => _error;

  bool get hasResults => _results != null;

  bool get isLoading => _isLoading;

  List<SearchResult>? get results => _results;

  /// Methods
  Future<void> fetchMatches(String matchValue, String channelId) async {
    _clearError();
    _setLoading(true);

    try {
      final data = await DashboardDetailsService.fetchSearchResults(
        matchValue: matchValue,
        channelId: channelId,
      );
      if (data.isNotEmpty) {
        _results = data.map((e) => SearchResult.fromJson(e)).toList();
      } else {
        _setError("No results found!");
      }
    } catch (e) {
      _setError(e);
    } finally {
      _setLoading(false);
    }
  }

  /// setters
  void _setError(dynamic e) {
    debugPrint('SEARCH_RESULTS_PROVIDER: $e');
    _error = kDebugMode ? e.toString() : "No results found!";
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  void reset() {
    _results = null;
    _isLoading = false;
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _results?.clear();
    super.dispose();
  }
}
