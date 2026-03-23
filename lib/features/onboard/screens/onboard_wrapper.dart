import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/features/home/home.dart';
import 'package:vyoma/features/local_storage/onboard_status/providers/onboard_status_provider.dart';
import 'package:vyoma/features/onboard/screens/personal_details_form.dart';

/// This manages the onboarding of the new users, and redirects them to Home
/// screen or the details fill up screen
class OnboardWrapper extends StatefulWidget {
  const OnboardWrapper({super.key});

  @override
  State<OnboardWrapper> createState() => _OnboardWrapperState();
}

class _OnboardWrapperState extends State<OnboardWrapper> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<OnboardStatusProvider>().startChecking();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<OnboardStatusProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: Colors.greenAccent),
            ),
          );
        }

        return provider.onBoardComplete ? Home() : PersonalDetailsForm();
      },
    );
  }
}
