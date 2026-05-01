import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/data/mock_challenges.dart';
import '../../core/data/mock_data.dart';
import '../../widgets/mascot_widget.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final challenges = MockChallenges.all;
    final daily = challenges.where((c) => c.type == 'daily').toList();
    final weekly = challenges.where((c) => c.type == 'weekly').toList();

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                    Text('التحديات 🏆', style: AppTypography.titleLarge),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text('اختبر نفسك واكسب نقاط إضافية!', style: AppTypography.bodyMedium),
              ),
              const SizedBox(height: 20),

              // Mascot encouragement
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [AppColors.mango.withValues(alpha: 0.1), AppColors.sunny.withValues(alpha: 0.1)]),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppColors.mango.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    children: [
                      const MascotWidget(size: 60, animate: true, mood: MascotMood.excited),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('هيا نلعب!', style: AppTypography.titleMedium.copyWith(color: AppColors.mango)),
                            Text('أكمل التحديات لتكسب نجوما وشارات جديدة', style: AppTypography.bodySmall.copyWith(fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Daily challenges
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text('تحديات يومية ⚡', style: AppTypography.titleMedium),
              ),
              const SizedBox(height: 10),
              ...daily.map((c) => _ChallengeCard(challenge: c)),

              const SizedBox(height: 24),

              // Weekly challenges
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text('تحديات أسبوعية 🏆', style: AppTypography.titleMedium),
              ),
              const SizedBox(height: 10),
              ...weekly.map((c) => _ChallengeCard(challenge: c)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChallengeCard extends StatelessWidget {
  const _ChallengeCard({required this.challenge});
  final ChallengeData challenge;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/challenge-quiz', arguments: challenge),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: AppShadows.card,
          border: Border.all(color: challenge.color.withValues(alpha: 0.2), width: 2),
        ),
        child: Row(
          children: [
            Container(
              width: 56, height: 56,
              decoration: BoxDecoration(
                color: challenge.color.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Center(child: Text(challenge.emoji, style: const TextStyle(fontSize: 28))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(challenge.title, style: AppTypography.titleMedium),
                  const SizedBox(height: 2),
                  Text(challenge.description, style: AppTypography.bodySmall.copyWith(fontSize: 12)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      _InfoChip(icon: Icons.timer, text: '${challenge.timeLimitSeconds ~/ 60} دقيقة', color: challenge.color),
                      const SizedBox(width: 8),
                      _InfoChip(icon: Icons.star, text: '+${challenge.xpReward} نقطة', color: AppColors.sunny),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.play_circle_fill, color: challenge.color, size: 36),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.text, required this.color});
  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 12),
          const SizedBox(width: 4),
          Text(text, style: AppTypography.caption.copyWith(color: color, fontWeight: FontWeight.w800, fontSize: 10)),
        ],
      ),
    );
  }
}
