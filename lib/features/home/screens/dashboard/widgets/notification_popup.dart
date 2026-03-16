import 'package:flutter/material.dart';
import 'package:vyoma/features/home/screens/dashboard/_sample/notification_sample.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/notification_filter_chip.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/notification_tile.dart';

class NotificationPopup extends StatefulWidget {
  const NotificationPopup({super.key});

  @override
  State<NotificationPopup> createState() => _NotificationPopupState();
}

class _NotificationPopupState extends State<NotificationPopup> {
  late List _notificationMessages;

  @override
  void initState() {
    super.initState();
    _notificationMessages = notificationData.reversed.toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(color: Colors.white),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Notifications (Under Development)',
                style: TextStyle(fontSize: 22, color: Colors.black),
                // style: Theme.of(context).textTheme.headlineSmall,
              ),
              Spacer(),
              NotificationFilterChip(),
            ],
          ),
          const SizedBox(height: 5),
          Divider(
            color: Colors.grey.shade300,
            thickness: 1,
            radius: BorderRadius.circular(2),
          ),
          const SizedBox(height: 15),
          // list of messages
          ClipRRect(
          borderRadius: BorderRadius.circular(15),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: 100, maxHeight: 500),
              child: SingleChildScrollView(
                child: Column(
                  children: _notificationMessages.isEmpty
                      ? [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.delete_forever,
                                color: Colors.black,
                                size: 30,
                              ),
                              Text(
                                'No messages yet',
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                            ],
                          ),
                        ]
                      : List.generate(
                          _notificationMessages.length,
                          (index) => NotificationTile(
                            notificationDetails:
                                _notificationMessages[index]
                                    as Map<String, dynamic>,
                          ),
                        ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 5),
        ],
      ),
    );
  }
}
