import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Shared shadow definitions matching the design system.
class AppShadows {
  AppShadows._();

  /// 3D "pop" button shadow: colored bottom edge + ambient shadow.
  static List<BoxShadow> popButton(Color base) => [
        BoxShadow(
          color: AppColors.darkerOf(base),
          offset: const Offset(0, 4),
          blurRadius: 0,
        ),
        BoxShadow(
          color: AppColors.ink.withValues(alpha: 0.18),
          offset: const Offset(0, 6),
          blurRadius: 14,
        ),
      ];

  /// Pressed state shadow (reduced).
  static List<BoxShadow> popButtonPressed(Color base) => [
        BoxShadow(
          color: AppColors.darkerOf(base),
          offset: const Offset(0, 2),
          blurRadius: 0,
        ),
        BoxShadow(
          color: AppColors.ink.withValues(alpha: 0.12),
          offset: const Offset(0, 3),
          blurRadius: 6,
        ),
      ];

  /// Standard card shadow.
  static List<BoxShadow> card = [
        BoxShadow(
          color: AppColors.ink.withValues(alpha: 0.08),
          offset: const Offset(0, 1),
          blurRadius: 2,
        ),
        BoxShadow(
          color: AppColors.ink.withValues(alpha: 0.06),
          offset: const Offset(0, 2),
          blurRadius: 6,
        ),
      ];

  /// Chip / badge shadow (same as card).
  static List<BoxShadow> chip = card;

  /// Map node shadow: colored bottom + ambient.
  static List<BoxShadow> mapNode(Color base) => [
        BoxShadow(
          color: AppColors.darkerOf(base),
          offset: const Offset(0, 5),
          blurRadius: 0,
        ),
        BoxShadow(
          color: AppColors.ink.withValues(alpha: 0.2),
          offset: const Offset(0, 8),
          blurRadius: 20,
        ),
      ];

  /// Game tile shadow.
  static List<BoxShadow> gameTile(Color base) => [
        BoxShadow(
          color: AppColors.darkerOf(base),
          offset: const Offset(0, 4),
          blurRadius: 0,
        ),
        BoxShadow(
          color: AppColors.ink.withValues(alpha: 0.15),
          offset: const Offset(0, 8),
          blurRadius: 20,
        ),
      ];
}
