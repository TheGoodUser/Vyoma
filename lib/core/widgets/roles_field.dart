import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vyoma/core/constants/enums/news_roles_enum.dart';
import 'package:vyoma/core/extensions/string_extension.dart';
import 'package:vyoma/core/widgets/box_title.dart';
import 'package:vyoma/features/onboard/providers/acc_details_mgmt_provider.dart';

class RolesField extends StatelessWidget {
  final FormFieldState field;
  const RolesField({super.key, required this.field});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AccDetailsMgmtProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BoxTitle(title: "Role"),
        DropdownMenu(
          inputDecorationTheme: InputDecorationTheme(
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.brown, width: 1),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          textStyle: Theme.of(
            context,
          ).textTheme.headlineSmall!.copyWith(fontSize: 15),
          trailingIcon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: Colors.grey,
          ),
          width: double.infinity,
          menuStyle: MenuStyle(
            alignment: Alignment.center,
            fixedSize: WidgetStatePropertyAll(Size(500, 600)),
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
          dropdownMenuEntries: NewsRole.values.map((role) {
            Color? color;
            if (provider.details.role?.toLowerCase() ==
                role.displayName.toLowerCase()) {
              color = Colors.pink;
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
                      role.displayName.toTitle(),
                      style: Theme.of(
                        context,
                      ).textTheme.headlineSmall!.copyWith(fontSize: 15),
                    ),
                  ],
                ),
              ),
              label: '',
              value: role.name.toLowerCase(),
            );
          }).toList(),
          label: Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.greenAccent,
            ),
            child: Text(
              provider.details.role != null ?
              NewsRole.values
                  .firstWhere(
                    (role) =>
                        role.name.toLowerCase() ==
                        provider.details.role?.toLowerCase(),
                  )
                  .displayName : "Select your role",
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(fontSize: 15),
            ),
          ),
          keyboardType: TextInputType.text,
          onSelected: (roleName) {
            final newsRole = NewsRole.values.firstWhere(
              (role) => role.name.toLowerCase() == roleName?.toLowerCase(),
              orElse: () => NewsRole.publisher,
            );
            provider.details.role = newsRole.name;
            provider.notify();
            field.didChange(newsRole.name);
          },
        ),
      ],
    );
  }
}
