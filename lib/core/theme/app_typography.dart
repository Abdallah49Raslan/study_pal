import 'package:flutter/material.dart';

class AppTypography {
  static TextTheme textTheme(ColorScheme cs) {
    return TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28, fontWeight: FontWeight.w700, color: cs.onBackground),
      titleLarge: TextStyle(
        fontSize: 20, fontWeight: FontWeight.w600, color: cs.onBackground),
      titleMedium: TextStyle(
        fontSize: 16, fontWeight: FontWeight.w600, color: cs.onBackground),
      bodyLarge: TextStyle(
        fontSize: 16, fontWeight: FontWeight.w500, color: cs.onBackground),
      bodyMedium: TextStyle(
        fontSize: 14, fontWeight: FontWeight.w400, color: cs.onBackground),
      labelLarge: TextStyle(
        fontSize: 14, fontWeight: FontWeight.w600, color: cs.onPrimary),
    );
  }
}
