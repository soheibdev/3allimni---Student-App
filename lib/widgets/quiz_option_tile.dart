import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_typography.dart';
import '../core/theme/app_shadows.dart';

/// Multiple-choice option tile with correct/wrong visual states.
class QuizOptionTile extends StatelessWidget {
  const QuizOptionTile({
    super.key,
    required this.label,
    required this.index,
    required this.onTap,
    this.selected = false,
    this.correct,
    this.showResult = false,
  });

  final String label;
  final int index;
  final VoidCallback onTap;
  final bool selected;
  final bool? correct; // null = not answered yet
  final bool showResult;

  static const _letters = ['أ', 'ب', 'ج', 'د'];

  Color get _borderColor {
    if (!showResult) return selected ? AppColors.mango : AppColors.border;
    if (correct == true) return AppColors.mint;
    if (selected && correct == false) return AppColors.coral;
    return AppColors.border;
  }

  Color get _bgColor {
    if (!showResult) return AppColors.white;
    if (correct == true) return AppColors.mint.withValues(alpha: 0.08);
    if (selected && correct == false) return AppColors.coral.withValues(alpha: 0.08);
    return AppColors.white;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: showResult ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: BorderRadius.circular(18),
          boxShadow: AppShadows.card,
          border: Border.all(color: _borderColor, width: selected || showResult ? 2.5 : 1),
        ),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: selected ? AppColors.mango.withValues(alpha: 0.13) : AppColors.surface.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  index < _letters.length ? _letters[index] : '${index + 1}',
                  style: AppTypography.titleMedium.copyWith(
                    color: selected ? AppColors.mango : AppColors.subInk,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(label, style: AppTypography.bodyLarge.copyWith(fontSize: 15)),
            ),
            if (showResult && correct == true)
              const Icon(Icons.check_circle, color: AppColors.mint, size: 24),
            if (showResult && selected && correct == false)
              const Icon(Icons.cancel, color: AppColors.coral, size: 24),
          ],
        ),
      ),
    );
  }
}
