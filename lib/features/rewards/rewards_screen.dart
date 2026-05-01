import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../widgets/xp_bar.dart';
import '../../widgets/star_row.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  static const _badges = [
    _Badge(emoji: '🌟', name: 'نَجمَة أولى', earned: true, color: AppColors.sunny),
    _Badge(emoji: '🔥', name: 'مُثابِر', earned: true, color: AppColors.coral),
    _Badge(emoji: '📖', name: 'قارِئ', earned: true, color: AppColors.sky),
    _Badge(emoji: '🏆', name: 'بَطَل', earned: false, color: AppColors.sunny),
    _Badge(emoji: '💎', name: 'ماسَة', earned: false, color: AppColors.grape),
    _Badge(emoji: '🎯', name: 'دَقيق', earned: false, color: AppColors.mint),
    _Badge(emoji: '⚡', name: 'سَريع', earned: false, color: AppColors.mango),
    _Badge(emoji: '🎨', name: 'مُبدِع', earned: false, color: AppColors.coral),
    _Badge(emoji: '🌈', name: 'مُتَنَوِّع', earned: false, color: AppColors.sky),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Profile header
              Container(
                padding: const EdgeInsets.all(20),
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
                          width: 60, height: 60,
                          decoration: BoxDecoration(
                            color: AppColors.mango, shape: BoxShape.circle,
                            border: Border.all(color: AppColors.white, width: 3),
                            boxShadow: AppShadows.chip,
                          ),
                          child: const Center(child: Text('س', style: TextStyle(color: AppColors.white, fontSize: 28, fontWeight: FontWeight.w900))),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('سَلمى', style: AppTypography.titleMedium),
                              Text('المُستَوى ٥ — مُستَكشِف', style: AppTypography.bodySmall.copyWith(color: AppColors.muted)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: AppColors.sunny.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(999)),
                          child: Text('240 XP', style: AppTypography.chipText.copyWith(color: AppColors.sunnyDark)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Text('المُستَوى ٥', style: AppTypography.caption),
                        const Spacer(),
                        Text('المُستَوى ٦', style: AppTypography.caption),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const XPBar(progress: 0.64, color: AppColors.mango),
                    const SizedBox(height: 4),
                    Text('٦٤٪ لِلمُستَوى التَّالي', style: AppTypography.caption.copyWith(fontSize: 10)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Stats row
              Row(
                children: [
                  Expanded(child: _StatCard(value: '٨٤', label: 'نُجوم', icon: Icons.star_rounded, color: AppColors.sunny)),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(value: '٧', label: 'أيام مُتَوالِيَة', icon: Icons.local_fire_department, color: AppColors.coral)),
                  const SizedBox(width: 12),
                  Expanded(child: _StatCard(value: '١٢', label: 'دَرس', icon: Icons.menu_book, color: AppColors.mint)),
                ],
              ),
              const SizedBox(height: 24),
              // Badges section
              Align(
                alignment: Alignment.centerRight,
                child: Text('الشَّارات', style: AppTypography.sectionHeader),
              ),
              const SizedBox(height: 12),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 0.85,
                ),
                itemCount: _badges.length,
                itemBuilder: (_, i) {
                  final b = _badges[i];
                  return Container(
                    decoration: BoxDecoration(
                      color: b.earned ? AppColors.white : AppColors.surface.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: b.earned ? AppShadows.card : [],
                      border: Border.all(color: b.earned ? b.color.withValues(alpha: 0.3) : AppColors.border),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(b.emoji, style: TextStyle(fontSize: 36, color: b.earned ? null : AppColors.muted)),
                        const SizedBox(height: 6),
                        Text(b.name, style: AppTypography.caption.copyWith(
                          color: b.earned ? AppColors.ink : AppColors.muted,
                          fontWeight: FontWeight.w700,
                        )),
                        if (b.earned) ...[
                          const SizedBox(height: 4),
                          const StarRow(filled: 1, total: 1, size: 14),
                        ],
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
              // Back button
              TextButton.icon(
                onPressed: () {
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else {
                    Navigator.pushReplacementNamed(context, '/dashboard');
                  }
                },
                icon: const Icon(Icons.arrow_forward, color: AppColors.mango),
                label: Text('العَودَة', style: AppTypography.bodyMedium.copyWith(color: AppColors.mango, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.value, required this.label, required this.icon, required this.color});
  final String value, label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(22), boxShadow: AppShadows.card),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(value, style: AppTypography.titleLarge.copyWith(fontSize: 22)),
          Text(label, style: AppTypography.caption.copyWith(fontSize: 10)),
        ],
      ),
    );
  }
}

class _Badge {
  const _Badge({required this.emoji, required this.name, required this.earned, required this.color});
  final String emoji, name;
  final bool earned;
  final Color color;
}
