import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/data/mock_lessons.dart';
import '../../core/data/mock_data.dart';

class LessonsListScreen extends StatelessWidget {
  const LessonsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lessons = MockLessons.all;
    // Group by level
    final levels = <int, List<LessonData>>{};
    for (final l in lessons) {
      levels.putIfAbsent(l.level, () => []).add(l);
    }

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.white, shape: BoxShape.circle, boxShadow: AppShadows.chip), child: const Icon(Icons.chevron_right, color: AppColors.ink, size: 20)),
                  ),
                  const SizedBox(width: 12),
                  Text('الدروس 📖', style: AppTypography.titleLarge),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text('تعلم خطوة بخطوة مع دروس ممتعة!', style: AppTypography.bodyMedium),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: levels.entries.map((entry) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Level header
                      Container(
                        margin: const EdgeInsets.only(bottom: 10, top: 6),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.ink.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text('المستوى ${entry.key}', style: AppTypography.sectionHeader.copyWith(color: AppColors.ink)),
                      ),
                      ...entry.value.map((lesson) => _LessonCard(lesson: lesson)),
                      const SizedBox(height: 8),
                    ],
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  const _LessonCard({required this.lesson});
  final LessonData lesson;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: lesson.unlocked ? () => Navigator.pushNamed(context, '/lesson-detail', arguments: lesson) : null,
      child: Opacity(
        opacity: lesson.unlocked ? 1.0 : 0.5,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: lesson.unlocked ? AppShadows.card : [],
            border: Border.all(
              color: lesson.completed ? AppColors.mint.withValues(alpha: 0.4)
                   : lesson.unlocked ? lesson.color.withValues(alpha: 0.2)
                   : AppColors.border,
              width: 2,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  color: lesson.color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(child: Text(lesson.emoji, style: const TextStyle(fontSize: 26))),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text(lesson.title, style: AppTypography.titleMedium)),
                        if (lesson.completed)
                          Container(
                            width: 24, height: 24,
                            decoration: const BoxDecoration(color: AppColors.mint, shape: BoxShape.circle),
                            child: const Icon(Icons.check, color: AppColors.white, size: 16),
                          ),
                        if (!lesson.unlocked)
                          const Icon(Icons.lock, color: AppColors.muted, size: 20),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(lesson.description, style: AppTypography.bodySmall.copyWith(fontSize: 12)),
                    const SizedBox(height: 4),
                    Text('+${lesson.xpReward} نقطة  •  ${lesson.steps.length} خطوات', style: AppTypography.caption.copyWith(color: lesson.color, fontWeight: FontWeight.w700, fontSize: 10)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
