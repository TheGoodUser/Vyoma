import 'package:flutter/material.dart';

class BoxTitle extends StatelessWidget {
  final String title;

  const BoxTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
    );
  }
}
