import 'package:flutter/material.dart';

class BottomNavigationProvider extends ChangeNotifier {
  int _index = 0;

  get index => _index;

  void updateIndex(int index) {
    if (index >= 0) {
      _index = index;
      notifyListeners();
      return;
    }
    _index = 0;
    notifyListeners();
  }

  void reset() {
    _index = 0;
    notifyListeners();
  }
}
