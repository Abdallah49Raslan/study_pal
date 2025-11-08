import 'package:flutter/material.dart';

class AppColors {
  static const seed = Color(0xFF2D6A9B); // قريب من ألوان اللوجو
  static const brand = Color(0xFF2D6A9B);
  static const accent = Color(0xFF27AE60);

  static ColorScheme lightScheme = ColorScheme.fromSeed(
    seedColor: seed,
    brightness: Brightness.light,
  );

  static ColorScheme darkScheme = ColorScheme.fromSeed(
    seedColor: seed,
    brightness: Brightness.dark,
  );
}
