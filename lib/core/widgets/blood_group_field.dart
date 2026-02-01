import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/enums/blood_group_enum.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class BloodGroupField extends StatelessWidget {
  final FormFieldState field;

  const BloodGroupField({super.key, required this.field});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AccDetailsMgmtProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: "Blood Group"),
        DropdownMenu(
          inputDecorationTheme: InputDecorationTheme(
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.brown, width: 1),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          textStyle: Theme.of(context).textTheme.headlineSmall!.copyWith(
            fontSize: 15,
            color: Colors.white,
          ),
          trailingIcon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.grey,
          ),
          width: double.infinity,
          menuStyle: MenuStyle(
            alignment: Alignment.center,
            fixedSize: WidgetStatePropertyAll(Size(200, 400)),
            elevation: WidgetStatePropertyAll(2),
            backgroundColor: WidgetStatePropertyAll(Colors.white),
            side: WidgetStatePropertyAll(
              BorderSide(color: Colors.brown, width: 1.5),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: BorderSide(color: Colors.black),
              ),
            ),
          ),
          dropdownMenuEntries: BloodGroup.values.map((group) {
            Color? color;
            if (provider.details.bloodGroup == group.displayName) {
              color = Colors.lightBlueAccent;
            }
            return DropdownMenuEntry(
              labelWidget: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: color ?? Colors.white,
                ),
                child: Row(
                  children: [
                    if (color != null) Icon(Icons.check),
                    if (color == null) SizedBox(width: 25),
                    SizedBox(width: 8),
                    Text(
                      group.displayName,
                      style: Theme.of(
                        context,
                      ).textTheme.headlineSmall!.copyWith(fontSize: 15),
                    ),
                  ],
                ),
              ),
              label: '',
              value: group.name,
            );
          }).toList(),
          label: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.purpleAccent,
            ),
            child: Text(
              provider.details.bloodGroup ?? "Select one",
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(fontSize: 15),
            ),
          ),
          keyboardType: TextInputType.text,
          onSelected: (selectedGroup) {
            final group = BloodGroup.values.firstWhere(
              (g) => g.name == selectedGroup,
            );
            provider.details.bloodGroup = group.displayName;
            provider.notify();
            field.didChange(group.displayName);
          },
        ),
      ],
    );
  }
}
