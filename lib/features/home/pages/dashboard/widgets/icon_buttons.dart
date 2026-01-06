import 'package:flutter/material.dart';

class CustomIconBox extends StatelessWidget {
  final Widget child;

  const CustomIconBox({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Color(0xFFFCD8CD), width: 1.5),
      ),
      child: InkWell(
        focusColor: Color(0xFF687FE5),
        borderRadius: BorderRadius.circular(10),
        splashColor: Color(0xFFFFE8CD),
        highlightColor: Colors.transparent,
        child: child,
      ),
    );
  }
}
