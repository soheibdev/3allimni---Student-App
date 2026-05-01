import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/data/mock_data.dart';
import '../../widgets/chip_badge.dart';
import '../../widgets/mascot_widget.dart';
import '../../widgets/mascot_speech_bubble.dart';
import '../../widgets/section_card.dart';
import '../../widgets/xp_bar.dart';
import '../../widgets/bottom_nav_bar.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final student = MockData.defaultStudent;
    final message = MockData.motivationalMessages[
        Random().nextInt(MockData.motivationalMessages.length)];

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter, end: Alignment.bottomCenter,
                colors: [Color(0xFFFFF8EE), AppColors.cream],
                stops: [0.0, 0.5],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                children: [
                  // ── Header ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        Container(
                          width: 46, height: 46,
                          decoration: BoxDecoration(
                            color: student.avatarColor, shape: BoxShape.circle,
                            border: Border.all(color: AppColors.white, width: 3),
                            boxShadow: AppShadows.chip,
                          ),
                          child: Center(child: Text(student.avatarLetter, style: const TextStyle(color: AppColors.white, fontWeight: FontWeight.w900, fontSize: 20))),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('مرحبا', style: AppTypography.caption.copyWith(color: AppColors.subInk)),
                              Text('${student.name} 👋', style: AppTypography.titleMedium.copyWith(fontSize: 16)),
                            ],
                          ),
                        ),
                        ChipBadge(
                          icon: const Icon(Icons.local_fire_department, color: AppColors.white, size: 16),
                          value: '${student.streak}',
                          iconBackground: AppColors.coral,
                        ),
                        const SizedBox(width: 8),
                        ChipBadge(
                          icon: Container(
                            width: 18, height: 18,
                            decoration: const BoxDecoration(color: AppColors.sunny, shape: BoxShape.circle),
                            child: const Icon(Icons.star, color: AppColors.white, size: 12),
                          ),
                          value: '${student.xp}',
                          iconBackground: AppColors.sunny,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),

                  // ── Progress Card ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: AppShadows.card,
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.mango.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text('المستوى ${student.level} — ${student.levelTitle}', style: AppTypography.bodySmall.copyWith(color: AppColors.mango, fontWeight: FontWeight.w800, fontSize: 12)),
                              ),
                              const Spacer(),
                              Text('${student.completedLessons} درس مكتمل', style: AppTypography.caption),
                            ],
                          ),
                          const SizedBox(height: 10),
                          XPBar(progress: student.levelProgress, color: AppColors.mango),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${(student.levelProgress * 100).toInt()}% للمستوى التالي', style: AppTypography.caption.copyWith(fontSize: 10)),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.star_rounded, color: AppColors.sunny, size: 14),
                                  const SizedBox(width: 2),
                                  Text('${student.stars} نجمة', style: AppTypography.caption.copyWith(fontSize: 10)),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Quick Access Grid ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ماذا تريد أن تتعلم اليوم؟', style: AppTypography.titleLarge.copyWith(fontSize: 18)),
                        const SizedBox(height: 12),
                        GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1.05,
                          children: [
                            SectionCard(
                              emoji: '📚', title: 'القصص', subtitle: '5 قصص ممتعة',
                              color: AppColors.mint,
                              onTap: () => Navigator.pushNamed(context, '/stories'),
                            ),
                            SectionCard(
                              emoji: '📖', title: 'الدروس', subtitle: '6 دروس متنوعة',
                              color: AppColors.grape,
                              onTap: () => Navigator.pushNamed(context, '/lessons-list'),
                            ),
                            SectionCard(
                              emoji: '🏆', title: 'التحديات', subtitle: 'تحدي يومي وأسبوعي',
                              color: AppColors.coral,
                              onTap: () => Navigator.pushNamed(context, '/challenges'),
                            ),
                            SectionCard(
                              emoji: '🔤', title: 'الحروف', subtitle: 'جزيرة الأبجدية',
                              color: AppColors.mango,
                              onTap: () => Navigator.pushNamed(context, '/home'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ── Mascot Message ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const MascotWidget(size: 80, animate: true, mood: MascotMood.excited),
                        const SizedBox(width: 8),
                        Expanded(
                          child: MascotSpeechBubble(
                            speakerName: 'نجمة',
                            text: message,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Recent Activity ──
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: AppShadows.card,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('نشاطك الأخير', style: AppTypography.titleSmall.copyWith(fontWeight: FontWeight.w800)),
                          const SizedBox(height: 10),
                          _ActivityRow(emoji: '✅', text: 'أكملت درس الحروف الهجائية', time: 'اليوم'),
                          _ActivityRow(emoji: '⭐', text: 'حصلت على 3 نجوم في حرف ت', time: 'أمس'),
                          _ActivityRow(emoji: '📖', text: 'قرأت قصة الأرنب والسلحفاة', time: 'أمس'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bottom nav
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: BottomNavBar(
              currentIndex: 0,
              onTap: (i) => _handleNavTap(context, i),
            ),
          ),
        ],
      ),
    );
  }

  void _handleNavTap(BuildContext context, int index) {
    switch (index) {
      case 0: break; // Already on dashboard
      case 1: Navigator.pushNamed(context, '/lessons-list'); break;
      case 2: Navigator.pushNamed(context, '/rewards'); break;
      case 3: Navigator.pushNamed(context, '/stories'); break;
      case 4: Navigator.pushNamed(context, '/rewards'); break;
    }
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.emoji, required this.text, required this.time});
  final String emoji, text, time;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: AppTypography.bodySmall.copyWith(color: AppColors.ink, fontSize: 13))),
          Text(time, style: AppTypography.caption.copyWith(fontSize: 10)),
        ],
      ),
    );
  }
}
