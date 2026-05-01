import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

/// Animated progress bar with inset shadow effect.
class XPBar extends StatelessWidget {
  const XPBar({
    super.key,
    required this.progress,
    this.color = AppColors.mint,
    this.height = 14,
    this.backgroundColor = AppColors.surface,
  });

  final double progress; // 0.0 – 1.0
  final Color color;
  final double height;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      clipBehavior: Clip.antiAlias,
      child: AnimatedFractionallySizedBox(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        alignment: Alignment.centerRight, // RTL: fill from right
        widthFactor: progress.clamp(0.0, 1.0),
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(999),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                offset: const Offset(0, -3),
                blurRadius: 0,
              ),
              BoxShadow(
                color: Colors.white.withValues(alpha: 0.4),
                offset: const Offset(0, 2),
                blurRadius: 0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
