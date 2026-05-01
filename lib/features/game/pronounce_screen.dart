import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../widgets/pop_button.dart';
import '../../widgets/xp_bar.dart';

class PronounceScreen extends StatefulWidget {
  const PronounceScreen({super.key});
  @override
  State<PronounceScreen> createState() => _PronounceScreenState();
}

class _PronounceScreenState extends State<PronounceScreen> with SingleTickerProviderStateMixin {
  bool _recording = false;
  late final AnimationController _pulseCtrl;
  late final Animation<double> _pulseScale;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _pulseScale = Tween<double>(begin: 1.0, end: 1.15).animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() { _pulseCtrl.dispose(); super.dispose(); }

  void _toggleRecording() {
    setState(() => _recording = !_recording);
    if (_recording) {
      _pulseCtrl.repeat(reverse: true);
    } else {
      _pulseCtrl.stop();
      _pulseCtrl.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Top bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.white, shape: BoxShape.circle, boxShadow: AppShadows.chip), child: const Icon(Icons.chevron_right, color: AppColors.ink, size: 20)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(999), boxShadow: AppShadows.chip),
                          child: const Row(
                            children: [
                              Icon(Icons.favorite, color: AppColors.coralDark, size: 18),
                              SizedBox(width: 10),
                              Expanded(child: XPBar(progress: 0.7, height: 10)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Text('اِنطِقْ الكَلِمَة', style: AppTypography.displaySmall.copyWith(fontSize: 28)),
                const SizedBox(height: 8),
                Text('اِضغَطْ عَلى المايكروفون وَتَكَلَّم', style: AppTypography.bodyMedium),
                const SizedBox(height: 40),
                // Target word
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: AppShadows.card,
                  ),
                  child: Column(
                    children: [
                      Text('جَمَل', style: AppTypography.displayMedium.copyWith(color: AppColors.mango, fontSize: 56)),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.volume_up, color: AppColors.mango, size: 20),
                          const SizedBox(width: 6),
                          Text('اِستَمِع', style: AppTypography.bodySmall.copyWith(color: AppColors.mango, fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                // Mic button
                GestureDetector(
                  onTap: _toggleRecording,
                  child: AnimatedBuilder(
                    animation: _pulseScale,
                    builder: (_, child) => Transform.scale(
                      scale: _recording ? _pulseScale.value : 1.0,
                      child: child,
                    ),
                    child: Container(
                      width: 100, height: 100,
                      decoration: BoxDecoration(
                        color: _recording ? AppColors.coral : AppColors.mango,
                        shape: BoxShape.circle,
                        boxShadow: AppShadows.popButton(_recording ? AppColors.coral : AppColors.mango),
                      ),
                      child: Icon(_recording ? Icons.stop : Icons.mic, color: AppColors.white, size: 44),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(_recording ? 'جارٍ التسجيل...' : 'اِضغَطْ لِلبَدء', style: AppTypography.bodySmall.copyWith(color: AppColors.muted)),
                const SizedBox(height: 30),
                // Waveform visualization
                if (_recording)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: CustomPaint(size: const Size(double.infinity, 60), painter: _WaveformPainter()),
                  ),
              ],
            ),
            Positioned(
              bottom: 20, left: 20, right: 20,
              child: PopButton(
                label: 'تَحَقَّق',
                color: AppColors.mint,
                onTap: () => Navigator.pop(context),
                large: true, fullWidth: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  final _rng = Random(42);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.mango
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final barCount = 30;
    final barSpacing = size.width / barCount;
    for (int i = 0; i < barCount; i++) {
      final x = i * barSpacing + barSpacing / 2;
      final h = 8 + _rng.nextDouble() * (size.height - 16);
      final y1 = (size.height - h) / 2;
      canvas.drawLine(Offset(x, y1), Offset(x, y1 + h), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
