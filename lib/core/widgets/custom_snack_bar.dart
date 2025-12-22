import 'package:flutter/material.dart';
import 'package:vyoma/features/home/editor/models/snack_bar_messages.dart';

class CustomSnackBar {
  static SnackBar inform({required SnackBarMessages snackBarMessages}) {
    return SnackBar(
      content: Row(
        children: [
          // Cartoon newspaper illustration
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Colors.black, width: 2),
            ),
            child: Stack(
              children: [
                // Newspaper lines
                Positioned(
                  top: 8,
                  left: 6,
                  right: 6,
                  child: Column(
                    children: [
                      Container(height: 3, color: Colors.black),
                      SizedBox(height: 3),
                      Container(height: 2, color: Colors.black),
                      SizedBox(height: 2),
                      Container(height: 2, color: Colors.black),
                      SizedBox(height: 2),
                      Container(height: 2, color: Colors.black),
                    ],
                  ),
                ),
                // Red X mark
                Positioned(
                  bottom: 6,
                  right: 6,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: Color(0xFFE63946),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black, width: 2),
                    ),
                    child: Center(
                      child: Text(
                        '✕',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  snackBarMessages.label ?? "INFO",
                  style: TextStyle(
                    fontFamily: 'Arial',
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5,
                    color: Color(0xFFE63946),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  snackBarMessages.message ?? "An Error Occurred",
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF2B2D42),
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      margin: EdgeInsets.all(15),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      duration: snackBarMessages.duration ?? Duration(seconds: 0),
      elevation: 0,
      action: snackBarMessages.actionButtonLabel != null
          ? SnackBarAction(
              label: snackBarMessages.actionButtonLabel!,
              textColor: Color(0xFF2B2D42),
              disabledTextColor: Colors.grey,
              onPressed: snackBarMessages.onPressed ?? () {},
            )
          : null,
    );
  }
}
