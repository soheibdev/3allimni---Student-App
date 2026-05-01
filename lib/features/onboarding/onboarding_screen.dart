import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../widgets/mascot_widget.dart';
import '../../widgets/pop_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F4FF), AppColors.cream],
            stops: [0.0, 0.7],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Decorative clouds
              Positioned(top: 30, right: 30, child: _Cloud(width: 80, height: 34, opacity: 0.9)),
              Positioned(top: 70, left: 40, child: _Cloud(width: 60, height: 26, opacity: 0.85)),
              // Main content
              Column(
                children: [
                  const SizedBox(height: 60),
                  // Mascot with glow + floating letters
                  SizedBox(
                    height: 280,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Glow circle
                        Container(
                          width: 240, height: 240,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [AppColors.sunny, AppColors.mango.withValues(alpha: 0.25)],
                            ),
                            boxShadow: [BoxShadow(color: Colors.white.withValues(alpha: 0.4), blurRadius: 60)],
                          ),
                        ),
                        const MascotWidget(size: 200, animate: true, mood: MascotMood.excited),
                        // Floating Arabic letters
                        Positioned(top: 20, right: 10, child: _FloatingLetter(letter: 'أ', color: AppColors.mint, duration: 2400)),
                        Positioned(top: 50, left: 0, child: _FloatingLetter(letter: 'ب', color: AppColors.grape, duration: 2700, delay: 200)),
                        Positioned(bottom: 40, right: 0, child: _FloatingLetter(letter: 'ج', color: AppColors.coral, duration: 3000, delay: 400)),
                        Positioned(bottom: 20, left: 30, child: _FloatingLetter(letter: 'م', color: AppColors.sky, duration: 3300, delay: 600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text('تَعَلَّمْ العَرَبِيَّةَ\nبِاللَّعِبِ وَالمَرَح!', style: AppTypography.displaySmall.copyWith(fontSize: 42), textAlign: TextAlign.center),
                  const SizedBox(height: 14),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text('اِنطَلِقْ في مُغامَراتٍ شَيِّقَة\nوَاكتَشِفْ كُنوزَ الحُروفِ وَالكَلِمات', style: AppTypography.bodyMedium, textAlign: TextAlign.center),
                  ),
                  const Spacer(),
                  // Page indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 28, height: 8, decoration: BoxDecoration(color: AppColors.mango, borderRadius: BorderRadius.circular(4))),
                      const SizedBox(width: 8),
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: AppColors.muted.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(4))),
                      const SizedBox(width: 8),
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: AppColors.muted.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(4))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: PopButton(label: 'هَيَّا نَبدَأ!', onTap: () => Navigator.pushReplacementNamed(context, '/auth'), large: true, fullWidth: true),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Cloud extends StatelessWidget {
  const _Cloud({required this.width, required this.height, required this.opacity});
  final double width, height, opacity;
  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: Container(width: width, height: height, decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(height / 2))),
    );
  }
}

class _FloatingLetter extends StatefulWidget {
  const _FloatingLetter({required this.letter, required this.color, required this.duration, this.delay = 0});
  final String letter;
  final Color color;
  final int duration, delay;
  @override
  State<_FloatingLetter> createState() => _FloatingLetterState();
}

class _FloatingLetterState extends State<_FloatingLetter> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _offset;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: Duration(milliseconds: widget.duration));
    _offset = Tween<double>(begin: 0, end: -10).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _offset,
      builder: (_, child) => Transform.translate(offset: Offset(0, _offset.value), child: child),
      child: Text(widget.letter, style: AppTypography.displayMedium.copyWith(color: widget.color, shadows: [Shadow(color: AppColors.ink.withValues(alpha: 0.15), offset: const Offset(0, 3))])),
    );
  }
}
