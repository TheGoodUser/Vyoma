import 'package:flutter/material.dart';

class Themes {
  Themes._();

  static ThemeData theme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    scaffoldBackgroundColor: Colors.white,
    highlightColor: Colors.black,
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        color: Colors.black,
        fontSize: 25,
        fontFamily: "Mukta",
        fontWeight: FontWeight.w600,
      ),
      headlineMedium: TextStyle(
        color: Colors.black,
        fontSize: 10,
        fontFamily: "SpaceGrotesk",
        fontWeight: FontWeight.w500,
      ),
      headlineSmall: TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontFamily: "SpaceGrotesk",
        fontWeight: FontWeight.w500,
      ),
      titleSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
        color: Colors.black87,
        fontFamily: 'sans-serif',
      ),
      titleMedium: TextStyle(
        fontFamily: "Mukta",
        fontWeight: FontWeight.w600,
        fontSize: 35,
      ),
      labelSmall: TextStyle(
        fontFamily: "Alexandria",
        fontWeight: FontWeight.w300,
        fontSize: 16,
      ),
      labelMedium: TextStyle(
        fontFamily: "Mukta",
        fontWeight: FontWeight.w600,
        decoration: TextDecoration.underline,
        fontSize: 20,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      labelStyle: TextStyle(color: Colors.grey.shade700),
      filled: true,
      fillColor: Colors.white,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.blueGrey, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.black, width: 2),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Color(0xFFFAF9F6),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.black, width: 2.5),
      ),
      elevation: 0,
    ),
    dividerTheme: DividerThemeData(color: Colors.black),
    useMaterial3: true,
  );
}
