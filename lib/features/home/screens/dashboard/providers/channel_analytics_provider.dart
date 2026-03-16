import 'dart:async';

import 'package:flutter/foundation.dart' as fd;
import 'package:flutter/material.dart';
import 'package:vyoma/features/home/screens/dashboard/models/channel_analytics_model.dart';
import 'package:vyoma/features/home/screens/dashboard/services/dashboard_details_service.dart';

class ChannelAnalyticsProvider extends ChangeNotifier {
  ChannelAnalyticsModel? _details;
  String? _error;
  bool _isLoading = false;
  StreamSubscription<ChannelAnalyticsModel>? _detailsSubscription;

  /// Getters
  bool get isLoading => _isLoading;

  String? get error => _error;

  bool get hasError => _error != null;

  bool get hasDetails => _details != null;

  ChannelAnalyticsModel? get details => _details;

  /// Methods
  void init(String channelId) {
    if (_isLoading) return;
    _clearError();
    _setLoading(true);

    // cancel previous subscriptions
    _detailsSubscription?.cancel();

    _detailsSubscription =
        DashboardDetailsService.getChannelAnalytics(channelId).listen(
          (ChannelAnalyticsModel data) {
            _details = data;
            if (_isLoading) _setLoading(false);
          },
          onError: (e) {
            _setError(e);
            _setLoading(false);
          },
          onDone: () {
            _setLoading(false);
          },
          cancelOnError: false,
        );
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
  }

  void _setError(dynamic e) {
    _error = fd.kDebugMode ? e.toString() : "Please try again!";
  }

  void reset() {
    _error = null;
    _isLoading = false;
    _detailsSubscription = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _detailsSubscription?.cancel();
    super.dispose();
  }
}
