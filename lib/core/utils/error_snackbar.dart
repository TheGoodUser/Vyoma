import 'package:flutter/material.dart';

SnackBar errorSnackBar(String message) {
  return SnackBar(
    duration: const Duration(milliseconds: 2200),
    backgroundColor: Colors.brown.shade300,
    padding: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
    elevation: 5,
    // width: ,
    margin: EdgeInsets.fromLTRB(100, 0, 100, 50),
    shape: RoundedRectangleBorder(
      side: BorderSide.none,
      borderRadius: BorderRadius.circular(18),
    ),
    content: Center(
      child: Text(message, style: TextStyle(color: Colors.white)),
    ),
  );
}
