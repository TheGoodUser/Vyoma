import 'package:flutter/material.dart';

class NavigateBackButton extends StatelessWidget {
  final VoidCallback? onTap;

  const NavigateBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: GestureDetector(
        onTap: onTap ?? () => Navigator.pop(context),
        child: Container(
          margin: EdgeInsets.all(8),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.brown,
            shape: BoxShape.circle,
          ),
          child: Icon(size: 30, Icons.arrow_back, color: Colors.white),
        ),
      ),
    );
  }
}
