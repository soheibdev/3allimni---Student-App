import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/data/mock_stories.dart';
import '../../core/data/mock_data.dart';

class StoriesListScreen extends StatelessWidget {
  const StoriesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stories = MockStories.all;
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
                    child: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(color: AppColors.white, shape: BoxShape.circle, boxShadow: AppShadows.chip),
                      child: const Icon(Icons.chevron_right, color: AppColors.ink, size: 20),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('القصص 📚', style: AppTypography.titleLarge),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text('اختر قصة واستمتع بالقراءة!', style: AppTypography.bodyMedium),
            ),
            const SizedBox(height: 14),
            // Stories list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: stories.length,
                itemBuilder: (context, index) {
                  final story = stories[index];
                  return _StoryCard(story: story, index: index);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.story, required this.index});
  final StoryData story;
  final int index;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/story-read', arguments: story),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: AppShadows.card,
          border: Border.all(color: story.coverColor.withValues(alpha: 0.2), width: 2),
        ),
        child: Row(
          children: [
            // Cover
            Container(
              width: 100, height: 110,
              decoration: BoxDecoration(
                color: story.coverColor.withValues(alpha: 0.15),
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
              ),
              child: Center(child: Text(story.coverEmoji, style: const TextStyle(fontSize: 48))),
            ),
            const SizedBox(width: 14),
            // Info
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(story.title, style: AppTypography.titleMedium),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: story.coverColor.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(story.difficulty, style: AppTypography.caption.copyWith(color: story.coverColor, fontWeight: FontWeight.w800, fontSize: 10)),
                        ),
                        const SizedBox(width: 8),
                        Text('${story.pages.length} صفحات', style: AppTypography.caption.copyWith(fontSize: 10)),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text('+${story.xpReward} نقطة', style: AppTypography.bodySmall.copyWith(color: AppColors.mango, fontWeight: FontWeight.w700, fontSize: 12)),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Icon(Icons.chevron_left, color: story.coverColor, size: 24),
            ),
          ],
        ),
      ),
    );
  }
}
