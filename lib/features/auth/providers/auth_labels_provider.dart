import 'package:flutter/material.dart';

enum AuthType { signIn, signUp }

class AuthLabelsProvider extends ChangeNotifier {
  AuthType _type = AuthType.signUp;
  String _label = "Create Account";
  String _desc = "Enter your details to get started.";

  String get label => _label;

  String get des => _desc;

  AuthType get authType => _type;

  void updateLabel(AuthType authType) {
    _type = authType;
    if (authType == AuthType.signIn) {
      _label = "Welcome back";
      _desc = "Enter your details to access your newsroom.";
    } else {
      _label = "Create Account";
      _desc = "Enter your details to get started.";
    }
    notifyListeners();
  }

  void reset() {
    _type = AuthType.signUp;
    _label = "Create Account";
    _desc = "Enter your details to get started.";
    notifyListeners();
  }
}
