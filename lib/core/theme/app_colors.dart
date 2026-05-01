import 'package:flutter/material.dart';

/// Design system color palette — "Candy Pop"
class AppColors {
  AppColors._();

  // ── Primary palette ──────────────────────────────────────
  static const Color mango = Color(0xFFFF8A3D);
  static const Color mint = Color(0xFF3DD1C8);
  static const Color grape = Color(0xFFB98CFF);
  static const Color coral = Color(0xFFFF6F91);
  static const Color sunny = Color(0xFFFFD166);
  static const Color sky = Color(0xFF6EC5FF);
  static const Color ink = Color(0xFF2B1D4A);
  static const Color cream = Color(0xFFFFF4E0);

  // ── Neutral / text ───────────────────────────────────────
  static const Color subInk = Color(0xFF4A3A70);
  static const Color muted = Color(0xFF8A7FA8);
  static const Color border = Color(0x1A2B1D4A); // 10% ink
  static const Color surface = Color(0xFFE5DFCF);

  // ── Semantic ─────────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);
  static const Color blush = Color(0xFFFFB6C1);

  // ── Shadow / darker variants (for PopButton bottom edge) ─
  static const Color mangoDark = Color(0xFFE86A1A);
  static const Color mintDark = Color(0xFF1FA89F);
  static const Color grapeDark = Color(0xFF8A5CE0);
  static const Color coralDark = Color(0xFFE04C6F);
  static const Color sunnyDark = Color(0xFFE8B43E);
  static const Color inkDark = Color(0xFF1A1032);
  static const Color whiteDark = Color(0xFFE5DFCF);
  static const Color skyDark = Color(0xFF4A9FDB);
  static const Color surfaceDark = Color(0xFFB8AE94);

  /// Returns the "darker" shadow color for a given base color.
  static Color darkerOf(Color base) {
    if (base == mango) return mangoDark;
    if (base == mint) return mintDark;
    if (base == grape) return grapeDark;
    if (base == coral) return coralDark;
    if (base == sunny) return sunnyDark;
    if (base == ink) return inkDark;
    if (base == white) return whiteDark;
    if (base == sky) return skyDark;
    if (base == surface) return surfaceDark;
    // fallback: darken by 20%
    final hsl = HSLColor.fromColor(base);
    return hsl.withLightness((hsl.lightness - 0.15).clamp(0.0, 1.0)).toColor();
  }
}
