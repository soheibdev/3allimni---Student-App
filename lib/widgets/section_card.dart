import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_typography.dart';
import '../core/theme/app_shadows.dart';

/// Dashboard quick-access card with emoji, title, subtitle, and accent color.
class SectionCard extends StatefulWidget {
  const SectionCard({
    super.key,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  State<SectionCard> createState() => _SectionCardState();
}

class _SectionCardState extends State<SectionCard> with SingleTickerProviderStateMixin {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: Matrix4.translationValues(0, _pressed ? 2 : 0, 0),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: _pressed ? AppShadows.popButtonPressed(widget.color) : AppShadows.card,
          border: Border.all(color: widget.color.withValues(alpha: 0.2), width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(
                color: widget.color.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(child: Text(widget.emoji, style: const TextStyle(fontSize: 28))),
            ),
            const SizedBox(height: 10),
            Text(widget.title, style: AppTypography.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: 2),
            Text(widget.subtitle, style: AppTypography.caption.copyWith(fontSize: 10), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
