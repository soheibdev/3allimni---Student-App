import 'dart:math';
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

/// Confetti + drifting rectangles for celebration screen.
class ConfettiOverlay extends StatefulWidget {
  const ConfettiOverlay({super.key, this.count = 18});
  final int count;

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final List<_Piece> _pieces;
  final _rng = Random();

  static const _colors = [
    AppColors.mint,
    AppColors.grape,
    AppColors.sunny,
    AppColors.white,
    AppColors.sky,
    AppColors.coral,
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat();
    _pieces = List.generate(widget.count, (i) {
      return _Piece(
        x: _rng.nextDouble(),
        y: _rng.nextDouble() * 0.6,
        rotation: _rng.nextDouble() * 360,
        color: _colors[i % _colors.length],
        speed: 2 + _rng.nextDouble() * 1.5,
        delay: _rng.nextDouble(),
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
    final size = MediaQuery.of(context).size;

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return Stack(
            children: _pieces.map((p) {
              final phase = ((_ctrl.value + p.delay) % 1.0);
              final yOffset = phase * size.height * 0.6;
              final rotation = p.rotation + phase * 360;

              return Positioned(
                left: p.x * size.width,
                top: p.y * size.height + yOffset,
                child: Transform.rotate(
                  angle: rotation * pi / 180,
                  child: Container(
                    width: 8,
                    height: 14,
                    decoration: BoxDecoration(
                      color: p.color,
                      borderRadius: BorderRadius.circular(2),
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

class _Piece {
  final double x, y, rotation, speed, delay;
  final Color color;
  const _Piece({
    required this.x,
    required this.y,
    required this.rotation,
    required this.color,
    required this.speed,
    required this.delay,
  });
}
