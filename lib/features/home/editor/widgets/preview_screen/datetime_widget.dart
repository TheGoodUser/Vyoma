import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DatetimeWidget extends StatelessWidget {
  final DateTime datetime;

  const DatetimeWidget({super.key, required this.datetime});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 5,
      children: [
        Text(
          style: Theme.of(context).textTheme.labelSmall!.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
          DateFormat("MMM dd, yyyy").format(datetime),
        ),
        Text(
          "•",
          style: Theme.of(context).textTheme.labelSmall!.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
        ),
        Text(
          style: Theme.of(context).textTheme.labelSmall!.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
          "Updated 1 week ago",
        ),
      ],
    );
  }
}
