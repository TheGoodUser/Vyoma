import 'package:flutter/material.dart';

class StatIcons extends StatelessWidget {
  final IconData icon;
  final String count;

  const StatIcons({
    super.key,
    required this.icon,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.brown),
        const SizedBox(width: 6),
        Text(
          count,
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }
}
