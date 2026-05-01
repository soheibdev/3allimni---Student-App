import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../widgets/mascot_widget.dart';
import '../../widgets/mascot_speech_bubble.dart';
import '../../widgets/pop_button.dart';
import '../../widgets/xp_bar.dart';
import '../../widgets/sparkles_overlay.dart';

class LessonScreen extends StatelessWidget {
  const LessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                children: [
                  // Top bar
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                    child: Row(
                      children: [
                        _CircleButton(icon: Icons.chevron_right, onTap: () => Navigator.pop(context)),
                        const SizedBox(width: 10),
                        // Hearts + progress
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(999),
                              boxShadow: AppShadows.chip,
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.favorite, color: AppColors.coralDark, size: 18),
                                const SizedBox(width: 10),
                                const Expanded(child: XPBar(progress: 0.3, height: 10)),
                                const SizedBox(width: 10),
                                Text('٣/١٠', style: AppTypography.caption.copyWith(color: AppColors.subInk, fontWeight: FontWeight.w800, fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        _CircleButton(icon: Icons.close, onTap: () => Navigator.pop(context)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Story illustration
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      height: 360,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: const LinearGradient(
                          begin: Alignment.topCenter, end: Alignment.bottomCenter,
                          colors: [Color(0xFF87CEEB), Color(0xFFFFD9A0)],
                        ),
                        boxShadow: AppShadows.card,
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          // Scene: sun, desert, camel
                          CustomPaint(size: const Size(350, 360), painter: _ScenePainter()),
                          // Sparkles
                          const SparklesOverlay(count: 6),
                          // Mascot
                          Positioned(
                            bottom: 10, right: 20,
                            child: MascotWidget(size: 100, animate: true),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  // Speech bubble
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: MascotSpeechBubble(
                      speakerName: 'نَجمَة تَقول',
                      text: '',
                      richText: TextSpan(
                        children: [
                          TextSpan(text: 'أَهلًا يا صَديقي! اليَومَ سَنَتَعَلَّمُ حَرفَ ', style: AppTypography.bodyLarge),
                          TextSpan(text: '«ج»', style: AppTypography.displayMedium.copyWith(fontSize: 28, color: AppColors.mango)),
                          TextSpan(text: ' مَعَ الجَمَلِ في الصَّحراء. هَل أَنتَ مُستَعِدّ؟', style: AppTypography.bodyLarge),
                        ],
                      ),
                      onAudioTap: () {},
                    ),
                  ),
                ],
              ),
            ),
            // CTA
            Positioned(
              bottom: 20, left: 20, right: 20,
              child: PopButton(
                label: 'تابِع',
                onTap: () => Navigator.pushNamed(context, '/game'),
                large: true, fullWidth: true,
                icon: const Icon(Icons.chevron_left, color: AppColors.white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(
          color: AppColors.white, shape: BoxShape.circle,
          boxShadow: AppShadows.chip,
        ),
        child: Icon(icon, color: AppColors.ink, size: 20),
      ),
    );
  }
}

class _ScenePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Sun
    canvas.drawCircle(Offset(w * 0.17, h * 0.17), 28, Paint()..color = AppColors.sunny);
    canvas.drawCircle(Offset(w * 0.17, h * 0.17), 22, Paint()..color = const Color(0xFFFFE394));

    // Desert hills
    final hill1 = Path()
      ..moveTo(0, h * 0.61)..quadraticBezierTo(w * 0.24, h * 0.5, w * 0.5, h * 0.58)
      ..quadraticBezierTo(w * 0.75, h * 0.67, w, h * 0.56)
      ..lineTo(w, h)..lineTo(0, h)..close();
    canvas.drawPath(hill1, Paint()..color = AppColors.sunnyDark);

    final hill2 = Path()
      ..moveTo(0, h * 0.7)..quadraticBezierTo(w * 0.3, h * 0.58, w * 0.58, h * 0.67)
      ..quadraticBezierTo(w * 0.85, h * 0.75, w, h * 0.64)
      ..lineTo(w, h)..lineTo(0, h)..close();
    canvas.drawPath(hill2, Paint()..color = const Color(0xFFD69B2E));

    // Tent
    final tent = Path()
      ..moveTo(w * 0.63, h * 0.67)..lineTo(w * 0.77, h * 0.44)..lineTo(w * 0.91, h * 0.67)..close();
    canvas.drawPath(tent, Paint()..color = const Color(0xFFC44A3E));
    final tentDoor = Path()
      ..moveTo(w * 0.71, h * 0.67)..lineTo(w * 0.77, h * 0.56)..lineTo(w * 0.83, h * 0.67)..close();
    canvas.drawPath(tentDoor, Paint()..color = AppColors.ink);

    // Camel (simplified)
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.37, h * 0.7), width: 60, height: 28), Paint()..color = const Color(0xFFC7956D));
    canvas.drawCircle(Offset(w * 0.3, h * 0.66), 10, Paint()..color = const Color(0xFFC7956D));
    // Camel legs
    canvas.drawRect(Rect.fromLTWH(w * 0.33, h * 0.73, 3, 14), Paint()..color = const Color(0xFFA07752));
    canvas.drawRect(Rect.fromLTWH(w * 0.39, h * 0.73, 3, 14), Paint()..color = const Color(0xFFA07752));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
