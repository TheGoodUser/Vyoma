import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vyoma/core/constants/strings.dart';

class AuthProvider extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// parameters
  bool _isAuthenticated = false;

  /// getters
  bool get isAuthenticated => _isAuthenticated;

  AuthProvider() {
    _listenAuthChanges();
  }

  void _listenAuthChanges() {
    _supabase.auth.onAuthStateChange.listen((data) {
      final Session? session = data.session;

      _isAuthenticated = session != null;
      notifyListeners();
    });
  }

  Future<void> signInWithGoogle() async {
    try {
      _supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: AppStrings.redirectUri,
      );
    } catch (e) {
      debugPrint("[AUTH_PROVIDER]: $e");
    }
  }

  Future<void> logout() async {
    await _supabase.auth.signOut();
  }

  void reset() {
    _isAuthenticated = false;
    notifyListeners();
  }

}
