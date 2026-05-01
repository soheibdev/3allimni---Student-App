import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Builds the app-wide ThemeData.
class AppTheme {
  AppTheme._();

  static ThemeData get light => ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.cream,
        primaryColor: AppColors.mango,
        colorScheme: ColorScheme.light(
          primary: AppColors.mango,
          secondary: AppColors.mint,
          tertiary: AppColors.grape,
          error: AppColors.coral,
          surface: AppColors.cream,
          onPrimary: AppColors.white,
          onSecondary: AppColors.white,
          onSurface: AppColors.ink,
        ),
        textTheme: GoogleFonts.cairoTextTheme().apply(
          bodyColor: AppColors.ink,
          displayColor: AppColors.ink,
        ),
        fontFamily: GoogleFonts.cairo().fontFamily,
        useMaterial3: true,
      );
}
