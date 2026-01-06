import 'package:flutter/material.dart';

class ToolbarFocusProvider extends ChangeNotifier {
  bool _isToolbarVisible = false;

  bool get isToolbarVisible => _isToolbarVisible;

  void updateToolbarVisibility() {
    _isToolbarVisible = !isToolbarVisible;
    notifyListeners();
  }

  void reset() {
    _isToolbarVisible = false;
    notifyListeners();
  }

}
