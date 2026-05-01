/// Shared spacing, sizing, and duration constants.
class AppConstants {
  AppConstants._();

  // ── Spacing ──────────────────────────────────────────────
  static const double s4 = 4;
  static const double s6 = 6;
  static const double s8 = 8;
  static const double s10 = 10;
  static const double s12 = 12;
  static const double s14 = 14;
  static const double s16 = 16;
  static const double s18 = 18;
  static const double s20 = 20;
  static const double s22 = 22;
  static const double s24 = 24;
  static const double s28 = 28;
  static const double s30 = 30;

  // ── Border radii ─────────────────────────────────────────
  static const double radiusCard = 22;
  static const double radiusButton = 999;
  static const double radiusSmall = 16;
  static const double radiusNode = 999; // circle
  static const double radiusTile = 22;

  // ── Button heights ───────────────────────────────────────
  static const double buttonHeight = 48;
  static const double buttonHeightLarge = 60;

  // ── Map node sizes ───────────────────────────────────────
  static const double nodeSize = 62;
  static const double nodeActiveSize = 74;

  // ── Animation durations ──────────────────────────────────
  static const Duration bobDuration = Duration(milliseconds: 3000);
  static const Duration sparkleDuration = Duration(milliseconds: 2600);
  static const Duration pulseDuration = Duration(milliseconds: 1000);
  static const Duration pressDuration = Duration(milliseconds: 80);
  static const Duration splashDelay = Duration(milliseconds: 3000);
  static const Duration pageTransition = Duration(milliseconds: 350);
}
