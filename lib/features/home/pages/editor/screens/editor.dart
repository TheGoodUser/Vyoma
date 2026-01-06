import 'dart:math';

import 'package:flutter/material.dart';
import 'package:vyoma/core/constants/enums/article_category_enum.dart';
import 'package:vyoma/features/home/pages/editor/screens/editor_screen.dart';
import 'package:vyoma/features/home/pages/editor/widgets/circular_widget_arrangement.dart';

class Editor extends StatefulWidget {
  const Editor({super.key});

  @override
  State<Editor> createState() => _EditorState();
}

class _EditorState extends State<Editor> with SingleTickerProviderStateMixin {
  late AnimationController _rotateAnimationController;

  @override
  void initState() {
    super.initState();
    _rotateAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();
  }

  @override
  void dispose() {
    _rotateAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: Stack(
          children: [
            // start editing button
            Positioned(
              bottom: 80,
              right: 70,
              left: 70,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade700,
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 5),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EditorScreen(article: null),
                  ),
                ),
                child: Text(
                  'Start Editing',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 17,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // animation
            Positioned(
              top: 50,
              left: width / -2 - 10,
              child: RotationTransition(
                turns: _rotateAnimationController,
                child: CircularWidgetArrangement(
                  radius: 250,
                  children: List.generate(ArticleCategoryEnum.values.length, (
                    index,
                  ) {
                    final article = ArticleCategoryEnum.values[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      spacing: 40,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // text
                        Transform.rotate(
                          angle: -pi / 2,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Colors.black),
                            ),
                            child: Text(
                              article.displayName,
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(fontSize: 14),
                            ),
                          ),
                        ),

                        // icon
                        Transform.rotate(
                          angle: -pi / 2,
                          child: Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.grey.shade200),
                              color: article.color,
                            ),
                            child: Icon(article.iconData, color: Colors.white),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
