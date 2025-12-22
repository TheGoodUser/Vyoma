import 'package:flutter/material.dart';
import 'package:vyoma/core/constants/asset_paths.dart';

class TimeAndControls extends StatelessWidget {
  const TimeAndControls({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // listen time
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            Image.asset(AssetPaths.playButton),
            Text('5 min', style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
        // share
        Row(
          spacing: 20,
          children: [
            Image.asset(AssetPaths.share),
            // bookmark
            Image.asset(AssetPaths.bookmark),
            // comments
            Image.asset(AssetPaths.comments),
          ],
        ),
      ],
    );
  }
}
