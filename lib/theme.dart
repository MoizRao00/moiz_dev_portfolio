import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF0E1116); // Dark background
  static const Color textPrimary = Colors.white;      // Main text
  static const Color accent = Color(0xFF00C2FF);      // Cyan blue
  static const Color highlight = Color(0xFF00FF88);   // Neon green
  static const Color card = Color(0xFF1A1F26);        // Card background
}

final ThemeData appTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  // 1. Set the custom font family defined in pubspec.yaml
  fontFamily: 'LibertinusMath',
  scaffoldBackgroundColor: AppColors.background,
  // 2. Apply the font to the entire TextTheme
  textTheme: const TextTheme().apply(
    fontFamily: 'LibertinusMath',
    bodyColor: AppColors.textPrimary,
    displayColor: AppColors.textPrimary,
  ),
  primaryColor: AppColors.accent,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.accent,
    secondary: AppColors.highlight,
    surface: AppColors.card,
  ),
);
