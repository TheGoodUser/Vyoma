import 'package:flutter/material.dart';
import 'package:vyoma/core/services/account_details_service.dart';

class OnboardWrapperProvider extends ChangeNotifier {
  bool _isOnboardingComplete = false;
  bool _isLoading = false;

  bool get isOnboardingComplete => _isOnboardingComplete;

  bool get isLoading => _isLoading;

  // Check onboarding status
  Future<void> checkOnboardingStatus() async {
    _isLoading = true;
    notifyListeners();

    try {
      _isOnboardingComplete =
      _isOnboardingComplete =
          await AccountDetailsService.isOnboardingComplete();
    } catch (e) {
      debugPrint('[ACCOUNT_DETAILS_SERVICE]: $e');
      _isOnboardingComplete = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void reset() {
    _isOnboardingComplete = false;
    _isLoading = false;
    notifyListeners();
  }
}
