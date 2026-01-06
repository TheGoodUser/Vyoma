import 'package:flutter/material.dart';

class BoxTitle extends StatelessWidget {
  final String title;
  final EdgeInsetsGeometry? padding;

  const BoxTitle({super.key, required this.title, this.padding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
    );
  }
}
