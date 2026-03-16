import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final Widget icon;
  final String title;
  final VoidCallback? onPressed;
  final String? subtitle;
  final Color? iconBackgroundColor;

  const CustomListTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onPressed,
    this.subtitle,
    this.iconBackgroundColor
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: ListTile(
        subtitle: subtitle != null ? Text(subtitle!) : null,
        onTap: onPressed,
        focusColor: Color(0xFFCBCBCB),
        splashColor: Color(0xFFCBCBCB),
        contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
        leading: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconBackgroundColor ?? Colors.grey.shade300,
            shape: BoxShape.circle,
            border: Border.all(color: Color(0xFFE0E0E0)),
          ),
          child: icon,
        ),
        title: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontSize: 18),
        ),
      ),
    );
  }
}
