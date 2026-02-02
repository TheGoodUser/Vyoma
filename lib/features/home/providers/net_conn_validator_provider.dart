import 'dart:async';

import 'package:flutter/material.dart';
import 'package:vyoma/core/services/net_conn_validator.dart';

class NetConnValidatorProvider extends ChangeNotifier {
  bool _hasConn = false;
  StreamSubscription<bool>? _subscription;

  bool get connected => _hasConn;

  NetConnValidatorProvider() {
    _listenConnChanges();
  }

  void _listenConnChanges() {
    _subscription?.cancel();

    _subscription = NetConnValidator.hasConn().listen(
      (bool isConnected) {
        _hasConn = isConnected;
        debugPrint("Connection Changed: $isConnected");
        notifyListeners();
      },
      onError: (error) {
        debugPrint("Connection Error: $error");
        _hasConn = false;
        notifyListeners();
      },
    );
  }

  void reset() {
    _hasConn = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _subscription = null;
    super.dispose();
  }
}
