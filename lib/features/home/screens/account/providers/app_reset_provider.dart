import 'package:flutter/material.dart';

class AppResetProvider extends ChangeNotifier {
  /// parameter
  bool _isResetDone = false;
  bool _isLoading = false;

  /// getters
  bool get isResetDone => _isResetDone;

  bool get isLoading => _isLoading;

  /// methods
  Future<void> start({required List<Function> resetMethods}) async {
    _isResetDone = false;
    _setLoading(true);
    try {
      // show a small loading delay
      await Future.delayed(const Duration(milliseconds: 1000));

      // start resetting
      debugPrint('\nStarted Resetting App...');
      for (var reset in resetMethods) {
        debugPrint('Executing method: $reset');
        reset();
      }
      debugPrint('Completed Resetting App!\n');
      _isResetDone = true;
    } catch (e) {
      debugPrint('APP RESET PROVIDER: $e');
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool isLoading) {
    _isLoading = isLoading;
    notifyListeners();
  }

  /// It ensures the [AppResetProvider] it self resets after log out happens
  void reset() {
    _isResetDone = false;
    _isLoading = false;
  }
}
