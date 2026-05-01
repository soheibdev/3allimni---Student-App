import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_shadows.dart';
import '../core/constants/app_constants.dart';

/// Standard rounded card matching the design system.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.selected = false,
    this.selectedColor = AppColors.mango,
  });

  final Widget child;
  final EdgeInsets padding;
  final bool selected;
  final Color selectedColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusCard),
        boxShadow: AppShadows.card,
        border: Border.all(
          color: selected ? selectedColor : AppColors.border,
          width: selected ? 2 : 1,
        ),
      ),
      child: child,
    );
  }
}
