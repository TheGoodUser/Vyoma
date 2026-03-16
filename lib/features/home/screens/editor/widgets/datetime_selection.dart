import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/services/datetime_formatter.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/home/screens/editor/providers/article_content_provider.dart';

class DatetimeSelection extends StatelessWidget {
  const DatetimeSelection({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ArticleContentProvider>();
    String? publishedDate = provider.article!.publishedDate;
    return GestureDetector(
      onTap: () async {
        DateTime? pickedDate = await showDatePicker(
          context: context,
          firstDate: AppStrings.dateTimeInitial,
          lastDate: AppStrings.dateTimeFinal,
          builder: (context, child) {
            return DatePickerDialog(
              keyboardType: TextInputType.datetime,
              initialDate: AppStrings.dateTimeFinal,
              firstDate: AppStrings.dateTimeInitial,
              lastDate: AppStrings.dateTimeFinal.add(const Duration(days: 2)),
            );
          },
        );

        if (context.mounted) {
          if (pickedDate != null) {
            final TimeOfDay? pickedTime = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );

            if (pickedTime != null) {
              final dateTime = DateTime(
                pickedDate.year,
                pickedDate.month,
                pickedDate.day,
                pickedTime.hour,
                pickedTime.minute,
              );

              // add current time
              provider.article!.publishedDate = dateTime.toIso8601String();
              provider.notify();
            }
          }
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BoxTitle(title: AppStrings.dateTimeTitle),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.black, width: 1.5),
            ),
            child: Row(
              spacing: 10,
              children: [
                Text(
                  publishedDate != null
                      ? DatetimeFunctions.dateTimeFormatter(
                          dateTime: publishedDate,
                        )
                      : "Select the dateline",
                  style: publishedDate != null
                      ? Theme.of(context).textTheme.labelMedium!.copyWith(
                          decoration: TextDecoration.none,
                          color: Colors.black,
                        )
                      : Theme.of(context).textTheme.headlineSmall!.copyWith(
                          color: Colors.grey.shade500,
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
