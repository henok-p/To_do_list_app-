import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const background = Color(0xFFF2F2F7);
  static const primary = Color(0xFF24005C);
  static const chip = Color(0xFFEDEDF0);
  static const success = Color(0xFF34C759);
  static const ringTrack = Color(0xFFC7C7CC);
}

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    fontFamily: GoogleFonts.inter().fontFamily,
  );
}
