import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vyoma/core/constants/asset_paths.dart';
import 'package:vyoma/features/home/home.dart';

class NetConnError extends StatefulWidget {
  const NetConnError({super.key});

  @override
  State<NetConnError> createState() => _NetConnErrorState();
}

class _NetConnErrorState extends State<NetConnError> {
  bool shownShimmer = false;

  Future<void> setShownShimmer(bool value) async {
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      shownShimmer = value;
    });
  }

  @override
  void initState() {
    super.initState();
    setShownShimmer(true);
  }

  @override
  Widget build(BuildContext context) {
    if (!shownShimmer) {
      return _shimmerScaffold();
    }

    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // logo
            Image.asset(height: 220, AssetPaths.networkErrorImg),
            const SizedBox(height: 10),
            // No internet connection
            Text(
              'No internet connection',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 5),
            // Please check your network
            Text(
              'Please check your network',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 13,
                color: Colors.grey.shade600,
              ),
            ),
            const SizedBox(height: 20),
            // Try again
            SizedBox(
              height: 35,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Home()),
                  );
                },
                child: Text(
                  'Try again',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 14,
                    color: Colors.redAccent,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _shimmerScaffold() {
    return Scaffold(
      body: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo / Illustration placeholder
              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const SizedBox(height: 24),

              // Title placeholder
              Container(
                width: 240,
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 12),

              // Subtitle placeholder
              Container(
                width: 180,
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(height: 40),

              // Button placeholder
              Container(
                width: 140,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300, width: 1.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
