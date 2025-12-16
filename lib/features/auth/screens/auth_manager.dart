import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthManager extends StatefulWidget {
  const AuthManager({super.key});

  @override
  State<AuthManager> createState() => _AuthManagerState();
}

class _AuthManagerState extends State<AuthManager> {
  late SupabaseClient _supabaseClient;

  @override
  void initState() {
    super.initState();
    _supabaseClient = Supabase.instance.client;
  }

  @override
  void dispose() {
    _supabaseClient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await _supabaseClient.auth.signInWithOAuth(
              OAuthProvider.google,
              redirectTo: 'vyoma://login-callback',
            );
          },
          child: Text('Google SSO'),
        ),
      ),
    );
  }
}
