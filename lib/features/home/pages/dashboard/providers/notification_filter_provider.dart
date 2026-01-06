import 'package:flutter/material.dart';

enum NotificationFilter { all, unread }

class NotificationFilterProvider extends ChangeNotifier {
  NotificationFilter _filter = NotificationFilter.all;

  get filter => _filter;

  void updateFilter(NotificationFilter filter) {
    _filter = filter;
    notifyListeners();
  }
}
