import 'package:flutter/material.dart';

class ToolbarFocusProvider extends ChangeNotifier {
  bool _isToolbarVisible = false;

  bool get isToolbarVisible => _isToolbarVisible;

  void updateToolbarVisibility(bool isVisible) {
    _isToolbarVisible = isVisible;
    notifyListeners();
  }

  void reset() {
    _isToolbarVisible = false;
    notifyListeners();
  }
}
