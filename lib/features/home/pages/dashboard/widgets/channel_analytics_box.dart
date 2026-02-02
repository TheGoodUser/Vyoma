import 'package:flutter/material.dart';

class ChannelAnalyticsBox extends StatelessWidget {
  final String value;
  final String description;
  final Icon icon;

  const ChannelAnalyticsBox({
    super.key,
    required this.value,
    required this.icon,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 100),
      width: double.infinity,
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(color: Color(0xFFE7F2E4)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 45,
              color: Colors.black,
              fontWeight: FontWeight.w700,
            ),
          ),
          Row(
            spacing: 5,
            children: [
              icon,
              Text(
                description,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 15,
                  color: Color(0xFF123458),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
