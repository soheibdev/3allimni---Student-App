import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Typography styles matching the design system.
/// Display = Lalezar (titles, game letters)
/// Body    = Cairo   (everything else)
class AppTypography {
  AppTypography._();

  // ── Display (Lalezar) ────────────────────────────────────
  static TextStyle get displayLarge => GoogleFonts.lalezar(
        fontSize: 88,
        color: AppColors.white,
        height: 1.0,
      );

  static TextStyle get displayMedium => GoogleFonts.lalezar(
        fontSize: 48,
        color: AppColors.ink,
        height: 1.1,
      );

  static TextStyle get displaySmall => GoogleFonts.lalezar(
        fontSize: 36,
        color: AppColors.ink,
        height: 1.1,
      );

  static TextStyle get gameLetter => GoogleFonts.lalezar(
        fontSize: 48,
        color: AppColors.white,
      );

  static TextStyle get mapLetter => GoogleFonts.lalezar(
        fontSize: 30,
        color: AppColors.white,
      );

  // ── Body (Cairo) ─────────────────────────────────────────
  static TextStyle get titleLarge => GoogleFonts.cairo(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
        height: 1.2,
      );

  static TextStyle get titleMedium => GoogleFonts.cairo(
        fontSize: 17,
        fontWeight: FontWeight.w800,
        color: AppColors.ink,
      );

  static TextStyle get titleSmall => GoogleFonts.cairo(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.subInk,
      );

  static TextStyle get bodyLarge => GoogleFonts.cairo(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
        height: 1.6,
      );

  static TextStyle get bodyMedium => GoogleFonts.cairo(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: AppColors.subInk,
        height: 1.5,
      );

  static TextStyle get bodySmall => GoogleFonts.cairo(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.subInk,
      );

  static TextStyle get caption => GoogleFonts.cairo(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.muted,
      );

  static TextStyle get buttonLarge => GoogleFonts.cairo(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: AppColors.white,
        letterSpacing: 0.01,
      );

  static TextStyle get buttonMedium => GoogleFonts.cairo(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.white,
        letterSpacing: 0.01,
      );

  static TextStyle get chipText => GoogleFonts.cairo(
        fontSize: 15,
        fontWeight: FontWeight.w800,
        color: AppColors.ink,
      );

  static TextStyle get sectionHeader => GoogleFonts.cairo(
        fontSize: 14,
        fontWeight: FontWeight.w800,
        color: AppColors.muted,
        letterSpacing: 1.0,
      );
}
