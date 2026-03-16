import 'package:flutter/material.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/icon_buttons.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/notification_popup.dart';

class NotificationBuilder extends StatelessWidget {
  const NotificationBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return LayoutBuilder(
      builder: (context, constraints) {
        return PopupMenuButton<Widget>(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: Colors.grey.shade200),
          ),
          elevation: 15,
          color: Colors.white,
          constraints: BoxConstraints(
            maxWidth: width * 0.9,
            maxHeight: height * 0.65,
          ),
          padding: EdgeInsets.zero,
          icon: CustomIconBox(
            child: Icon(Icons.notifications, color: Color(0xFFAF3E3E)),
          ),
          offset: Offset(0, 65),
          itemBuilder: (context) {
            return [
              PopupMenuItem(
                padding: EdgeInsets.zero,
                enabled: false,
                child: NotificationPopup(),
              ),
            ];
          },
        );
      },
    );
  }
}
