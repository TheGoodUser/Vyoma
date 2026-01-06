import 'package:flutter/material.dart';
import 'package:vyoma/core/widgets/navigate_back_button.dart';

class ImageViewer extends StatelessWidget {
  final ImageProvider imageProvider;

  const ImageViewer({super.key, required this.imageProvider});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          NavigateBackButton(),
          InteractiveViewer(
            clipBehavior: Clip.none,
            child: Image(
              width: double.infinity,
              fit: BoxFit.fill,
              image: imageProvider,
            ),
          ),
          const SizedBox.shrink(),
        ],
      ),
    );
  }
}
