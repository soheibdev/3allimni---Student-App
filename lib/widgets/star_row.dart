import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

/// Renders a row of stars (filled = gold, empty = grey).
class StarRow extends StatelessWidget {
  const StarRow({
    super.key,
    this.filled = 0,
    this.total = 3,
    this.size = 22,
  });

  final int filled;
  final int total;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(total, (i) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1.5),
          child: CustomPaint(
            size: Size(size, size),
            painter: _StarPainter(
              filled: i < filled,
            ),
          ),
        );
      }),
    );
  }
}

class _StarPainter extends CustomPainter {
  _StarPainter({required this.filled});
  final bool filled;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = filled ? AppColors.sunny : AppColors.surface;

    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeJoin = StrokeJoin.round
      ..color = filled ? AppColors.sunnyDark : Colors.transparent;

    final path = _starPath(size);
    canvas.drawPath(path, paint);
    canvas.drawPath(path, strokePaint);
  }

  Path _starPath(Size size) {
    final w = size.width;
    final h = size.height;
    // 5-point star matching the SVG path from design
    return Path()
      ..moveTo(w * 0.5, h * 0.083)
      ..lineTo(w * 0.617, h * 0.375)
      ..lineTo(w * 0.917, h * 0.4)
      ..lineTo(w * 0.692, h * 0.596)
      ..lineTo(w * 0.763, h * 0.888)
      ..lineTo(w * 0.5, h * 0.733)
      ..lineTo(w * 0.237, h * 0.888)
      ..lineTo(w * 0.308, h * 0.596)
      ..lineTo(w * 0.083, h * 0.4)
      ..lineTo(w * 0.383, h * 0.375)
      ..close();
  }

  @override
  bool shouldRepaint(covariant _StarPainter old) => old.filled != filled;
}
