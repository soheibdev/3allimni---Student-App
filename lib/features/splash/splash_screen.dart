import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../widgets/mascot_widget.dart';
import '../../widgets/sparkles_overlay.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 3000), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Radial gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.6),
                radius: 1.2,
                colors: [AppColors.sunny, AppColors.mango, AppColors.coral],
                stops: [0.0, 0.45, 1.0],
              ),
            ),
          ),
          // Decorative circles
          Positioned(
            top: 60, left: -40,
            child: Container(
              width: 180, height: 180,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.25)),
            ),
          ),
          Positioned(
            top: 90, left: -10,
            child: Container(
              width: 120, height: 120,
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.35)),
            ),
          ),
          // Bottom waves
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: CustomPaint(size: Size(MediaQuery.of(context).size.width, 220), painter: _WavePainter()),
          ),
          // Sparkles
          const SparklesOverlay(count: 14),
          // Center content
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const MascotWidget(size: 160, animate: true),
                  const SizedBox(height: 20),
                  Text(
                    'عَلِّمْني',
                    style: AppTypography.displayLarge.copyWith(
                      shadows: [
                        Shadow(color: AppColors.ink.withValues(alpha: 0.25), offset: const Offset(0, 6), blurRadius: 0),
                        Shadow(color: AppColors.ink.withValues(alpha: 0.3), offset: const Offset(0, 12), blurRadius: 30),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text('رِحلَتُكَ مَعَ اللُّغَةِ العَرَبِيَّة', style: AppTypography.bodyLarge.copyWith(color: AppColors.white, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 40),
                  // Pulsing dots
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(3, (i) => _PulsingDot(delay: i * 150)),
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

class _PulsingDot extends StatefulWidget {
  const _PulsingDot({required this.delay});
  final int delay;
  @override
  State<_PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<_PulsingDot> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _scale = Tween<double>(begin: 1.0, end: 0.6).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.repeat(reverse: true);
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, __) => Transform.scale(
          scale: _scale.value,
          child: Container(width: 10, height: 10, decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle)),
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Wave 1 (sunny, semi-transparent)
    final p1 = Path()
      ..moveTo(0, h * 0.73)
      ..quadraticBezierTo(w * 0.25, h * 0.45, w * 0.5, h * 0.64)
      ..quadraticBezierTo(w * 0.75, h * 0.82, w, h * 0.55)
      ..lineTo(w, h)..lineTo(0, h)..close();
    canvas.drawPath(p1, Paint()..color = AppColors.sunny.withValues(alpha: 0.85));

    // Wave 2 (sunnyDark)
    final p2 = Path()
      ..moveTo(0, h * 0.82)
      ..quadraticBezierTo(w * 0.36, h * 0.64, w * 0.67, h * 0.77)
      ..quadraticBezierTo(w * 0.85, h * 0.86, w, h * 0.73)
      ..lineTo(w, h)..lineTo(0, h)..close();
    canvas.drawPath(p2, Paint()..color = AppColors.sunnyDark);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
