import 'dart:math';
import 'package:flutter/material.dart';

/// Animated sparkle overlay — renders small 4-point star shapes
/// that scale in/out at staggered intervals.
class SparklesOverlay extends StatefulWidget {
  const SparklesOverlay({
    super.key,
    this.count = 14,
    this.color = Colors.white,
  });

  final int count;
  final Color color;

  @override
  State<SparklesOverlay> createState() => _SparklesOverlayState();
}

class _SparklesOverlayState extends State<SparklesOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final List<_Sparkle> _sparkles;
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();
    _sparkles = List.generate(widget.count, (_) {
      return _Sparkle(
        top: _rng.nextDouble(),
        left: _rng.nextDouble(),
        size: 4 + _rng.nextDouble() * 8,
        delay: _rng.nextDouble() * 2,
      );
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return Stack(
            children: _sparkles.map((s) {
              // phase = 0..1, shifted by delay
              final phase = ((_ctrl.value + s.delay) % 1.0);
              // scale: 0 → 1 → 0 over cycle
              final scale = sin(phase * pi);
              final opacity = scale.clamp(0.0, 1.0);

              return Positioned(
                top: s.top * MediaQuery.of(context).size.height,
                left: s.left * MediaQuery.of(context).size.width,
                child: Opacity(
                  opacity: opacity,
                  child: Transform.scale(
                    scale: scale,
                    child: CustomPaint(
                      size: Size(s.size, s.size),
                      painter: _SparklePainter(color: widget.color),
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}

class _Sparkle {
  final double top, left, size, delay;
  const _Sparkle({
    required this.top,
    required this.left,
    required this.size,
    required this.delay,
  });
}

class _SparklePainter extends CustomPainter {
  _SparklePainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final paint = Paint()..color = color;

    // 4-point star shape matching the SVG sparkle path
    final path = Path()
      ..moveTo(cx, 0) // top
      ..lineTo(cx * 1.125, cy * 0.875)
      ..lineTo(size.width, cy) // right
      ..lineTo(cx * 1.125, cy * 1.125)
      ..lineTo(cx, size.height) // bottom
      ..lineTo(cx * 0.875, cy * 1.125)
      ..lineTo(0, cy) // left
      ..lineTo(cx * 0.875, cy * 0.875)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SparklePainter old) => old.color != color;
}
