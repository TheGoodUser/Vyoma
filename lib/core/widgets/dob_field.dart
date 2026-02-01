import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/strings.dart';
import 'package:vyoma/core/services/datetime_formatter.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class DOBField extends StatelessWidget {
  final FormFieldState field;

  const DOBField({super.key, required this.field});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AccDetailsMgmtProvider>();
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
          provider.details.dob = date.toIso8601String();
          provider.notify();
          field.didChange(date.toIso8601String());
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BoxTitle(title: "Date of Birth"),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.black, width: 1),
            ),
            child: Row(
              spacing: 10,
              children: [
                Icon(
                  Icons.calendar_month_outlined,
                  color: Colors.grey.shade500,
                ),
                Text(
                  provider.details.dob != null
                      ? DatetimeFunctions.dateTimeFormatter(
                          dateTime: provider.details.dob!,
                          customFormat: 'dd MMM yyyy',
                        )
                      : "Select",
                  style: provider.details.dob != null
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
