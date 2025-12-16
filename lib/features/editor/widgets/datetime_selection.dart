import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/services/datetime_formatter.dart';
import 'package:vyoma/features/editor/providers/article_content_provider.dart';
import 'package:vyoma/features/editor/widgets/box_title.dart';

class DatetimeSelection extends StatefulWidget {
  const DatetimeSelection({super.key});

  @override
  State<DatetimeSelection> createState() => _DatetimeSelectionState();
}

class _DatetimeSelectionState extends State<DatetimeSelection> {
  @override
  Widget build(BuildContext context) {
    final ref = context.watch<ArticleContentProvider>();
    String? publishedDate = ref.articleModel?.publishedDate;
    final articleObj = ref.articleModel;
    return GestureDetector(
      onTap: () async {
        DateTime? date = await showDatePicker(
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

        if (date != null && context.mounted) {
          if (articleObj != null) {
            DateTime currentTime = DateTime.now();
            // add current time
            final dateTime = date.add(
              Duration(
                hours: currentTime.hour,
                minutes: currentTime.minute,
                seconds: currentTime.second,
              ),
            );
            articleObj.publishedDate = dateTime.toIso8601String();
            debugPrint(dateTime.toIso8601String());
            ref.updateArticleModel(articleObj);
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
                      ? DatetimeFormatter.dateTimeFormatter(publishedDate)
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
