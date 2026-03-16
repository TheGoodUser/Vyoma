import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/extensions/string_extension.dart';
import 'package:vyoma/features/home/screens/dashboard/providers/notification_filter_provider.dart';

class NotificationFilterChip extends StatelessWidget {
  const NotificationFilterChip({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      fontSize: 12.5,
      color: Colors.black,
      fontWeight: FontWeight.w400,
    );

    final filterProvider = context.watch<NotificationFilterProvider>();

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade200, width: 1.2),
        ),
        child: Row(
          children: List.generate(NotificationFilter.values.length, (index) {
            final filter = NotificationFilter.values[index];
            return GestureDetector(
              onTap: () {
                filterProvider.updateFilter(filter);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: filter == filterProvider.filter
                      ? Colors.grey.shade200
                      : null,
                ),
                child: Text(
                  filter.name.toTitle(),
                  style: textStyle.copyWith(
                    color: filter == filterProvider.filter
                        ? null
                        : Colors.grey.shade400,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
