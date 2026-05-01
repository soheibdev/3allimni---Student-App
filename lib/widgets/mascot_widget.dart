import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

/// Najma mascot rendered via CustomPaint (from design SVG paths).
/// Supports an optional bobbing animation wrapper.
class MascotWidget extends StatelessWidget {
  const MascotWidget({
    super.key,
    this.size = 160,
    this.animate = true,
    this.mood = MascotMood.happy,
  });

  final double size;
  final bool animate;
  final MascotMood mood;

  @override
  Widget build(BuildContext context) {
    final mascot = CustomPaint(
      size: Size(size, size),
      painter: _MascotPainter(mood: mood),
    );

    if (!animate) return mascot;

    return _BobAnimation(child: mascot);
  }
}

enum MascotMood { happy, excited }

/// Wraps a child in a gentle bobbing animation (translateY oscillation).
class _BobAnimation extends StatefulWidget {
  const _BobAnimation({required this.child});
  final Widget child;

  @override
  State<_BobAnimation> createState() => _BobAnimationState();
}

class _BobAnimationState extends State<_BobAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _offset;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat(reverse: true);
    _offset = Tween<double>(begin: 0, end: -10).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _offset,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, _offset.value),
        child: child,
      ),
      child: widget.child,
    );
  }
}

class _MascotPainter extends CustomPainter {
  _MascotPainter({required this.mood});
  final MascotMood mood;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 120; // scale factor (original viewBox = 120x120)

    // ── Shadow ──
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(60 * s, 112 * s),
        width: 64 * s,
        height: 8 * s,
      ),
      Paint()..color = AppColors.ink.withValues(alpha: 0.12),
    );

    // ── Body ──
    canvas.drawOval(
      Rect.fromCenter(center: Offset(60 * s, 86 * s), width: 56 * s, height: 44 * s),
      Paint()..color = AppColors.mango,
    );
    // Belly
    canvas.drawOval(
      Rect.fromCenter(center: Offset(60 * s, 88 * s), width: 36 * s, height: 28 * s),
      Paint()..color = AppColors.cream,
    );

    // ── Tail ──
    final tailPath = Path()
      ..moveTo(88 * s, 90 * s)
      ..quadraticBezierTo(106 * s, 78 * s, 100 * s, 60 * s)
      ..quadraticBezierTo(96 * s, 68 * s, 92 * s, 76 * s)
      ..quadraticBezierTo(88 * s, 82 * s, 84 * s, 84 * s)
      ..close();
    canvas.drawPath(tailPath, Paint()..color = AppColors.mango);

    final tailTip = Path()
      ..moveTo(100 * s, 60 * s)
      ..quadraticBezierTo(103 * s, 56 * s, 102 * s, 50 * s)
      ..quadraticBezierTo(96 * s, 54 * s, 94 * s, 60 * s)
      ..close();
    canvas.drawPath(tailTip, Paint()..color = AppColors.cream);

    // ── Feet ──
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(46 * s, 102 * s, 9 * s, 10 * s),
        Radius.circular(4 * s),
      ),
      Paint()..color = const Color(0xFFE86A1A),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(65 * s, 102 * s, 9 * s, 10 * s),
        Radius.circular(4 * s),
      ),
      Paint()..color = const Color(0xFFE86A1A),
    );

    // ── Head ──
    canvas.drawOval(
      Rect.fromCenter(center: Offset(60 * s, 52 * s), width: 52 * s, height: 48 * s),
      Paint()..color = AppColors.mango,
    );

    // ── Ears ──
    final leftEar = Path()
      ..moveTo(40 * s, 36 * s)
      ..lineTo(36 * s, 16 * s)
      ..lineTo(52 * s, 30 * s)
      ..close();
    canvas.drawPath(leftEar, Paint()..color = AppColors.mango);

    final rightEar = Path()
      ..moveTo(80 * s, 36 * s)
      ..lineTo(84 * s, 16 * s)
      ..lineTo(68 * s, 30 * s)
      ..close();
    canvas.drawPath(rightEar, Paint()..color = AppColors.mango);

    // Inner ears
    final leftInner = Path()
      ..moveTo(42 * s, 32 * s)
      ..lineTo(40 * s, 22 * s)
      ..lineTo(48 * s, 29 * s)
      ..close();
    canvas.drawPath(leftInner, Paint()..color = AppColors.ink.withValues(alpha: 0.35));

    final rightInner = Path()
      ..moveTo(78 * s, 32 * s)
      ..lineTo(80 * s, 22 * s)
      ..lineTo(72 * s, 29 * s)
      ..close();
    canvas.drawPath(rightInner, Paint()..color = AppColors.ink.withValues(alpha: 0.35));

    // ── Cheek patches ──
    final leftCheek = Path()
      ..moveTo(40 * s, 52 * s)
      ..quadraticBezierTo(44 * s, 66 * s, 54 * s, 68 * s)
      ..lineTo(54 * s, 56 * s)
      ..quadraticBezierTo(50 * s, 54 * s, 44 * s, 52 * s)
      ..close();
    canvas.drawPath(leftCheek, Paint()..color = AppColors.cream);

    final rightCheek = Path()
      ..moveTo(80 * s, 52 * s)
      ..quadraticBezierTo(76 * s, 66 * s, 66 * s, 68 * s)
      ..lineTo(66 * s, 56 * s)
      ..quadraticBezierTo(70 * s, 54 * s, 76 * s, 52 * s)
      ..close();
    canvas.drawPath(rightCheek, Paint()..color = AppColors.cream);

    // ── Blush ──
    canvas.drawOval(
      Rect.fromCenter(center: Offset(46 * s, 60 * s), width: 8 * s, height: 4.4 * s),
      Paint()..color = AppColors.blush.withValues(alpha: 0.7),
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(74 * s, 60 * s), width: 8 * s, height: 4.4 * s),
      Paint()..color = AppColors.blush.withValues(alpha: 0.7),
    );

    // ── Eyes ──
    canvas.drawOval(
      Rect.fromCenter(center: Offset(51 * s, 50 * s), width: 6.8 * s, height: 8 * s),
      Paint()..color = AppColors.ink,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(69 * s, 50 * s), width: 6.8 * s, height: 8 * s),
      Paint()..color = AppColors.ink,
    );

    // Eye highlights
    canvas.drawCircle(
      Offset(52.2 * s, 48.6 * s), 1.2 * s,
      Paint()..color = AppColors.white,
    );
    canvas.drawCircle(
      Offset(70.2 * s, 48.6 * s), 1.2 * s,
      Paint()..color = AppColors.white,
    );

    // ── Nose ──
    canvas.drawOval(
      Rect.fromCenter(center: Offset(60 * s, 58 * s), width: 6 * s, height: 4.4 * s),
      Paint()..color = AppColors.ink,
    );

    // ── Mouth ──
    if (mood == MascotMood.excited) {
      // open mouth
      final mouth = Path()
        ..moveTo(54 * s, 62 * s)
        ..quadraticBezierTo(60 * s, 70 * s, 66 * s, 62 * s)
        ..quadraticBezierTo(60 * s, 66 * s, 54 * s, 62 * s)
        ..close();
      canvas.drawPath(mouth, Paint()..color = AppColors.ink);
    } else {
      // smile
      final mouth = Path()
        ..moveTo(55 * s, 62 * s)
        ..quadraticBezierTo(60 * s, 67 * s, 65 * s, 62 * s);
      canvas.drawPath(
        mouth,
        Paint()
          ..color = AppColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2 * s
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _MascotPainter old) => old.mood != mood;
}
