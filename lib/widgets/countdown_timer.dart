import 'dart:async';
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_typography.dart';

/// Animated countdown timer widget for challenges.
class CountdownTimer extends StatefulWidget {
  const CountdownTimer({
    super.key,
    required this.totalSeconds,
    required this.onFinished,
    this.color = AppColors.coral,
  });

  final int totalSeconds;
  final VoidCallback onFinished;
  final Color color;

  @override
  State<CountdownTimer> createState() => CountdownTimerState();
}

class CountdownTimerState extends State<CountdownTimer> {
  late int _remaining;
  Timer? _timer;

  int get remaining => _remaining;

  @override
  void initState() {
    super.initState();
    _remaining = widget.totalSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remaining > 0) {
        setState(() => _remaining--);
      } else {
        _timer?.cancel();
        widget.onFinished();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void stop() => _timer?.cancel();

  String get _formatted {
    final m = _remaining ~/ 60;
    final s = _remaining % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  double get _progress => _remaining / widget.totalSeconds;

  @override
  Widget build(BuildContext context) {
    final isLow = _remaining <= 10;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: (isLow ? AppColors.coral : widget.color).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: isLow ? AppColors.coral : widget.color, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.timer, color: isLow ? AppColors.coral : widget.color, size: 20),
          const SizedBox(width: 8),
          Text(
            _formatted,
            style: AppTypography.titleMedium.copyWith(
              color: isLow ? AppColors.coral : widget.color,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 60,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: _progress,
                backgroundColor: AppColors.surface,
                color: isLow ? AppColors.coral : widget.color,
                minHeight: 6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
