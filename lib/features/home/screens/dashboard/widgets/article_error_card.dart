import 'package:flutter/material.dart';

class ArticleErrorCard extends StatelessWidget {
  final String? message;

  const ArticleErrorCard({super.key, this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8),
      child: Center(
        child: Text(
          message ?? "No article yet",
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            height: 1.3,
            shadows: [Shadow(color: Colors.black26, blurRadius: 4)],
          ),
        ),
      ),
    );
  }
}
