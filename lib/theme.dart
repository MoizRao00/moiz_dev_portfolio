import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const orange = Color(0xFFE2561E);
  static const ink = Color(0xFF111111);
  static const paper = Color(0xFFF4F4F2);
  static const chip = Color(0xFFE8E8E4);
  static const body = Color(0xFF5E5E5A);
  static const mute = Color(
    0xFF8A8A85,
  ); // second line of two-tone headings, 3.3:1 on paper
  static const night = Color(0xFF0E0E0E);
}

TextStyle heavy(double size, {Color color = AppColors.ink}) =>
    GoogleFonts.interTight(
      fontSize: size,
      fontWeight: FontWeight.w800,
      height: .94,
      letterSpacing: -.045 * size,
      color: color,
    );

/// Small uppercase label; pass the text already uppercased.
TextStyle label({Color color = AppColors.ink, double size = 13}) =>
    GoogleFonts.interTight(
      fontSize: size,
      fontWeight: FontWeight.w600,
      height: 1.55,
      letterSpacing: .04 * size,
      color: color,
    );

TextStyle body({Color color = AppColors.body, double size = 15}) =>
    GoogleFonts.interTight(fontSize: size, height: 1.55, color: color);

final appTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.paper,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.orange,
    primary: AppColors.orange,
  ),
  textTheme: GoogleFonts.interTightTextTheme().apply(
    bodyColor: AppColors.ink,
    displayColor: AppColors.ink,
  ),
  textSelectionTheme: const TextSelectionThemeData(
    cursorColor: AppColors.orange,
    selectionColor: Color(0x55E2561E),
  ),
);
