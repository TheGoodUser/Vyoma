import 'package:flutter/material.dart';

class ClearArticleButton extends StatelessWidget {
  final VoidCallback onPressed;

  const ClearArticleButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 18),
      ),
      icon: Icon(Icons.clear),
      onPressed: onPressed,
      label: Text('Clear'),
    );
  }
}
