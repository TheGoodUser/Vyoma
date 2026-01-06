import 'package:flutter/material.dart';

enum ArticleCategoryEnum {
  news("News", Icons.newspaper, Color(0xFF1E88E5)),          // Blue
  opinion("Opinion", Icons.forum, Color(0xFF8E24AA)),       // Purple
  review("Review", Icons.rate_review, Color(0xFFF4511E)),   // Deep Orange
  interview("Interview", Icons.mic, Color(0xFF00897B)),     // Teal
  feature("Feature", Icons.star, Color(0xFFFFB300)),        // Amber
  analysis("Analysis", Icons.insights, Color(0xFF3949AB)),  // Indigo
  guide("Guide", Icons.explore, Color(0xFF43A047)),         // Green
  tutorial("Tutorial", Icons.school, Color(0xFF5D4037)),    // Brown
  report("Report", Icons.assessment, Color(0xFF546E7A)),    // Blue Grey
  editorial("Editorial", Icons.edit_note, Color(0xFFD81B60)),// Pink
  announcement("Announcement", Icons.campaign, Color(0xFFE53935)), // Red
  column("Column", Icons.view_column, Color(0xFF795548)),   // Light Brown
  profile("Profile", Icons.person_search, Color(0xFF00ACC1)),// Cyan
  commentary("Commentary", Icons.comment, Color(0xFF689F38)),// Light Green
  investigation("Investigation", Icons.search_off, Color(0xFF212121)), // Black/Grey
  political("Political", Icons.gavel, Color(0xFF5C6BC0));

  // The string value used in the database/JSON
  final String displayName;
  final IconData iconData;
  final Color color;

  const ArticleCategoryEnum(this.displayName, this.iconData, this.color);

  /// Helper to convert a string from JSON back into an Enum
  static ArticleCategoryEnum fromString(String val) {
    return ArticleCategoryEnum.values.firstWhere(
      (e) => e.displayName.toLowerCase() == val.toLowerCase(),
      orElse: () => ArticleCategoryEnum.news, // Default fallback
    );
  }
}
