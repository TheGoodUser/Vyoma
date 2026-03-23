import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/features/auth/pages/auth_page.dart';
import 'package:vyoma/features/onboard/screens/onboard_wrapper.dart';

import '../providers/auth_provider.dart';

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, provider, child) {
        if (provider.isAuthenticated) {
          return OnboardWrapper();
        }
        return AuthPage();
      },
    );
  }
}
