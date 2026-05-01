import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_shadows.dart';
import '../core/theme/app_typography.dart';

/// Small pill badge showing an icon + number (streak, coins, hearts).
class ChipBadge extends StatelessWidget {
  const ChipBadge({
    super.key,
    required this.icon,
    required this.value,
    this.iconColor = AppColors.coral,
    this.iconBackground = AppColors.coral,
  });

  final Widget icon;
  final String value;
  final Color iconColor;
  final Color iconBackground;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      padding: const EdgeInsets.only(left: 10, right: 4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(999),
        boxShadow: AppShadows.chip,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: iconBackground,
              shape: BoxShape.circle,
            ),
            child: Center(child: icon),
          ),
          const SizedBox(width: 6),
          Text(value, style: AppTypography.chipText),
        ],
      ),
    );
  }
}
