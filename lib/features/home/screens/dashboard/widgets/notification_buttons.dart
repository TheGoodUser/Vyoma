import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:vyoma/features/home/screens/dashboard/enums/notification_types.dart';

class NotificationButtons {
  NotificationButtons._();

  static List<Widget>? responseButtons({
    required String notificationType,
    required VoidCallback positiveResponse,
    required VoidCallback negativeResponse,
  }) {
    if (notificationType == NotificationTypes.articlePush.label) {
      return _workApplication(
        onDeclined: negativeResponse,
        onAccepted: positiveResponse,
      );
    } else if (notificationType == NotificationTypes.workApplication.label) {
      return _articlePush(
        onReviewPressed: negativeResponse,
        onPublishedPressed: positiveResponse,
      );
    }
    if(kDebugMode) {
      return [Text('Format Iss. in noti. res. type')];
    }
    return null;
  }

  static List<Widget> _workApplication({
    required VoidCallback onDeclined,
    required VoidCallback onAccepted,
  }) {
    return [
      // Decline Button
      ElevatedButton(
        onPressed: onDeclined,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          'Decline',
          style: TextStyle(fontSize: 14, color: Colors.white),
        ),
      ),
      const SizedBox(width: 10),
      // Accept Button
      ElevatedButton(
        onPressed: onAccepted,
        style: OutlinedButton.styleFrom(
        elevation: 3,
          backgroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          'Accept',
          style: TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ),
    ];
  }

  static List<Widget> _articlePush({
    required VoidCallback onReviewPressed,
    required VoidCallback onPublishedPressed,
  }) {
    return [
      // Review Button
      ElevatedButton(
        onPressed: onReviewPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          'Review',
          style: TextStyle(fontSize: 14, color: Colors.black87),
        ),
      ),
      const SizedBox(width: 10),
      // Publish Button
      ElevatedButton(
        onPressed: onPublishedPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: Text('Publish', style: TextStyle(fontSize: 14)),
      ),
    ];
  }
}
