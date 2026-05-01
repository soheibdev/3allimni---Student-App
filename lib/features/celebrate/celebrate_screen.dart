import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../widgets/mascot_widget.dart';
import '../../widgets/star_row.dart';
import '../../widgets/sparkles_overlay.dart';
import '../../widgets/confetti_overlay.dart';
import '../../widgets/pop_button.dart';
import '../../widgets/chip_badge.dart';

class CelebrateScreen extends StatefulWidget {
  const CelebrateScreen({super.key});
  @override
  State<CelebrateScreen> createState() => _CelebrateScreenState();
}

class _CelebrateScreenState extends State<CelebrateScreen> with TickerProviderStateMixin {
  late final AnimationController _starCtrl;
  late final Animation<double> _starScale;

  @override
  void initState() {
    super.initState();
    _starCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _starScale = CurvedAnimation(parent: _starCtrl, curve: Curves.elasticOut);
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) _starCtrl.forward();
    });
  }

  @override
  void dispose() { _starCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Radial gradient
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.4),
                radius: 1.2,
                colors: [AppColors.sunny, AppColors.mango, AppColors.coral],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
          // Sparkles (dense)
          const SparklesOverlay(count: 20),
          // Confetti
          const ConfettiOverlay(count: 18),
          // Content
          SafeArea(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'مُمتاز!',
                    style: AppTypography.displayLarge.copyWith(
                      fontSize: 56,
                      shadows: [
                        Shadow(color: AppColors.ink.withValues(alpha: 0.25), offset: const Offset(0, 6)),
                        Shadow(color: AppColors.ink.withValues(alpha: 0.3), offset: const Offset(0, 12), blurRadius: 30),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Animated stars
                  ScaleTransition(
                    scale: _starScale,
                    child: const StarRow(filled: 3, total: 3, size: 52),
                  ),
                  const SizedBox(height: 30),
                  const MascotWidget(size: 140, animate: true, mood: MascotMood.excited),
                  const SizedBox(height: 24),
                  // XP earned card
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      children: [
                        Text('+50 نقطة', style: AppTypography.titleLarge.copyWith(color: AppColors.white, fontSize: 28)),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ChipBadge(
                              icon: Container(
                                width: 18, height: 18,
                                decoration: const BoxDecoration(color: AppColors.sunny, shape: BoxShape.circle),
                                child: const Icon(Icons.star, color: AppColors.white, size: 12),
                              ),
                              value: '+10',
                              iconBackground: AppColors.sunny,
                            ),
                            const SizedBox(width: 12),
                            ChipBadge(
                              icon: const Icon(Icons.local_fire_department, color: AppColors.white, size: 16),
                              value: '8 أيام',
                              iconBackground: AppColors.coral,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: PopButton(
                      label: 'مُتابَعَة',
                      color: AppColors.white,
                      textColor: AppColors.ink,
                      onTap: () => Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (_) => false),
                      large: true, fullWidth: true,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text('إِعادَة الدَّرس', style: AppTypography.bodyMedium.copyWith(color: AppColors.white.withValues(alpha: 0.8))),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
