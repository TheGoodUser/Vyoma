import 'package:flutter/material.dart';

class CategoryCircularAnimation extends StatefulWidget {
  const CategoryCircularAnimation({super.key});

  @override
  State<CategoryCircularAnimation> createState() =>
      _CategoryCircularAnimationState();
}

class _CategoryCircularAnimationState extends State<CategoryCircularAnimation>
    with SingleTickerProviderStateMixin {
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
    return Positioned(
      bottom: 80,
      right: 70,
      left: 70,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey.shade700,
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 5),
        ),
        onPressed: () {},
        child: Text(
          'Start Editing',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 17,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
