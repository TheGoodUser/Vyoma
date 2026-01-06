import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/asset_paths.dart';
import 'package:vyoma/features/auth/providers/auth_labels_provider.dart';
import 'package:vyoma/features/auth/providers/auth_provider.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    final authLabel = context.watch<AuthLabelsProvider>();
    final bool isSignUp = authLabel.authType == AuthType.signUp;
    final authProvider = context.watch<AuthProvider>();
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            stops: [0.58, 0.87],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Color(0xC7000000), Color(0xFF3A4CB4)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 50),
              // logo
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(width: 6, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Vyoma',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              // Text('Beyond the Feed.'),
              const SizedBox(height: 150),
              // label
              FittedBox(
                child: Text(
                  textAlign: TextAlign.center,
                  authLabel.label,
                  style: TextStyle(
                    fontSize: 40,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              // label message (desc)
              FittedBox(
                child: Text(
                  textAlign: TextAlign.center,
                  authLabel.des,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey.shade300,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 50),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                icon: Padding(
                  padding: const EdgeInsets.fromLTRB(0, 0, 2, 0),
                  child: Image.asset(AssetPaths.google, height: 25),
                ),
                label: Text(
                  'Google',
                  style: TextStyle(
                    color: Colors.white,
                    // fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
                onPressed: () async {
                  await authProvider.signInWithGoogle();
                },
              ),
              const SizedBox(height: 20),
              RichText(
                text: TextSpan(
                  style: TextStyle(fontSize: 14),
                  text: isSignUp
                      ? 'Already have an account? '
                      : 'Don\'t have an account? ',
                  children: [
                    TextSpan(
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          if (isSignUp) {
                            authLabel.updateLabel(AuthType.signIn);
                          } else {
                            authLabel.updateLabel(AuthType.signUp);
                          }
                        },
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14.5,
                        decoration: TextDecoration.underline,
                      ),
                      text: isSignUp ? 'Sign in' : 'Sign up',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
