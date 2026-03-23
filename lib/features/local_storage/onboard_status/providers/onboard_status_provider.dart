import 'package:flutter/material.dart';
import 'package:vyoma/core/services/account_details_service.dart';
import 'package:vyoma/features/local_storage/onboard_status/services/onboard_store_service.dart';

class OnboardStatusProvider extends ChangeNotifier {
  bool _onBoardComplete = false;
  bool _isLoading = false;

  // Getters
  bool get onBoardComplete => _onBoardComplete;

  bool get isLoading => _isLoading;

  /// NOTE: This [startChecking] manages task both as a Controller/Provider
  /// and Repository
  Future<void> startChecking() async {
    _setLoading(true);
    // check local
    if (OnboardStoreService.containsStatus()) {
      // Found locally
      _onBoardComplete = OnboardStoreService.status(); // update state
    } else {
      // Not Found locally
      final status =
          await AccountDetailsService.isOnboardingComplete(); // fetch
      await OnboardStoreService.update(status); // save locally
      _onBoardComplete = status; // update state
    }
    _setLoading(false);
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  Future<void> reset() async {
    await OnboardStoreService.reset();
    _onBoardComplete = false;
    _isLoading = false;
    notifyListeners();
  }
}
