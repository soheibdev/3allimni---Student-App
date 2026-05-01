import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_shadows.dart';
import '../core/theme/app_typography.dart';
import 'star_row.dart';

enum NodeState { completed, active, locked }

class LessonNode extends StatelessWidget {
  const LessonNode({
    super.key,
    required this.state,
    this.letter,
    this.stars = 0,
    this.label,
  });

  final NodeState state;
  final String? letter;
  final int stars;
  final String? label;

  double get _size => state == NodeState.active ? 74 : 62;

  Color get _bg {
    switch (state) {
      case NodeState.completed: return AppColors.mint;
      case NodeState.active: return AppColors.mango;
      case NodeState.locked: return AppColors.surface;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null)
          Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(999),
              boxShadow: AppShadows.chip,
            ),
            child: Text(label!, style: AppTypography.caption.copyWith(color: AppColors.mango, fontWeight: FontWeight.w800)),
          ),
        if (state == NodeState.completed)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: StarRow(filled: stars, total: 3, size: 14),
          ),
        Container(
          width: _size,
          height: _size,
          decoration: BoxDecoration(
            color: _bg,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.white, width: 5),
            boxShadow: AppShadows.mapNode(_bg),
          ),
          child: Center(
            child: state == NodeState.locked
                ? Opacity(opacity: 0.7, child: Icon(Icons.lock, color: AppColors.white, size: 18))
                : Text(letter ?? '', style: AppTypography.mapLetter.copyWith(fontSize: state == NodeState.active ? 36 : 30)),
          ),
        ),
      ],
    );
  }
}
