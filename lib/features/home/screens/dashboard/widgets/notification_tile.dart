import 'package:flutter/material.dart';
import 'package:vyoma/core/services/datetime_formatter.dart';
import 'package:vyoma/features/home/screens/dashboard/models/notification_model.dart';
import 'package:vyoma/features/home/screens/dashboard/widgets/notification_buttons.dart';

class NotificationTile extends StatefulWidget {
  final Map notificationDetails;

  const NotificationTile({super.key, required this.notificationDetails});

  @override
  State<NotificationTile> createState() => _NotificationTileState();
}

class _NotificationTileState extends State<NotificationTile> {
  bool _buttonVisible = false;
  late NotificationModel _notificationObj;

  @override
  void initState() {
    super.initState();
    _notificationObj = NotificationModel.fromJson(
      widget.notificationDetails as Map<String, dynamic>,
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: _notificationObj.messageRead ? Color(0xFFFFF0BD) : null,
        borderRadius: BorderRadius.circular(15),
        border: Border(
          bottom: BorderSide(color: Color(0xFFF49BAB), width: 1),
          right: BorderSide(color: Color(0xFFF49BAB), width: 1),
        ),
      ),
      child: Row(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.message),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _buttonVisible = !_buttonVisible;
                  });
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _notificationObj.title ?? "Unknown",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(
                      width: width * 0.7,
                      child: Text(
                        _notificationObj.message ?? "No message",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    if (_notificationObj.timestamp != null)
                      Text(
                        DatetimeFunctions.formatTimeAgo(
                          _notificationObj.timestamp!,
                        ),
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ),

              if (_buttonVisible) ...[
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ...?NotificationButtons.responseButtons(
                      notificationType: _notificationObj.type ?? "",
                      positiveResponse: () {},
                      negativeResponse: () {},
                    ),
                    const SizedBox(width: 30),
                    // Mark as read
                    IconButton(
                      onPressed: () {},
                      icon: !_notificationObj.messageRead
                          ? Icon(Icons.mark_email_unread, color: Colors.black)
                          : Icon(Icons.mark_email_read),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
