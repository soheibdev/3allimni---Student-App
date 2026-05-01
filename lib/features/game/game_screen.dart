import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../widgets/pop_button.dart';
import '../../widgets/xp_bar.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // The word is جمل (camel). Slots: ج _ ل. Pool: ب م س
  final List<String?> _slots = ['ج', null, 'ل'];
  final List<String> _pool = ['ب', 'م', 'س'];
  String? _dragging;

  void _showFeedback(BuildContext context) {
    final overlay = Overlay.of(context);
    final entry = OverlayEntry(
      builder: (_) => Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 400),
          builder: (_, value, child) => Opacity(
            opacity: value > 0.7 ? (1.0 - value) * 3.33 : value,
            child: Transform.scale(scale: 0.5 + value * 0.5, child: child),
          ),
          child: const Text('👏', style: TextStyle(fontSize: 64, decoration: TextDecoration.none)),
        ),
      ),
    );
    overlay.insert(entry);
    Future.delayed(const Duration(milliseconds: 500), entry.remove);
  }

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
                        _CircleBtn(icon: Icons.chevron_right, onTap: () => Navigator.pop(context)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(999), boxShadow: AppShadows.chip),
                            child: Row(
                              children: [
                                const Icon(Icons.favorite, color: AppColors.coralDark, size: 18),
                                const SizedBox(width: 6),
                                Text('٥', style: AppTypography.titleSmall.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink, fontSize: 14)),
                                const SizedBox(width: 8),
                                const Expanded(child: XPBar(progress: 0.6, height: 10)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('سُؤَالُ ٦ / ١٠', style: AppTypography.titleSmall.copyWith(color: AppColors.subInk)),
                  const SizedBox(height: 8),
                  Text('رَتِّبِ الحُروفَ\nلِتُكَوِّنَ كَلِمَة', style: AppTypography.displaySmall.copyWith(fontSize: 28), textAlign: TextAlign.center),
                  const SizedBox(height: 18),
                  // Illustration
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 22),
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      gradient: const LinearGradient(colors: [Color(0xFFFFD9A0), AppColors.sunnyDark]),
                      boxShadow: AppShadows.card,
                    ),
                    child: Stack(
                      children: [
                        CustomPaint(size: const Size(double.infinity, 160), painter: _CamelPainter()),
                        Positioned(
                          bottom: 10, right: 10,
                          child: Container(
                            width: 48, height: 48,
                            decoration: BoxDecoration(color: AppColors.white, shape: BoxShape.circle, boxShadow: AppShadows.chip),
                            child: const Icon(Icons.volume_up, color: AppColors.mango, size: 22),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  // Answer slots (RTL direction)
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (i) {
                        final letter = _slots[i];
                        final isEmpty = letter == null;
                        return DragTarget<String>(
                          onAcceptWithDetails: (details) {
                            setState(() {
                              _slots[i] = details.data;
                              _pool.remove(details.data);
                            });
                            // Trigger a brief scale animation feedback
                            _showFeedback(context);
                          },
                          builder: (_, candidateData, __) {
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 6),
                              width: 72, height: 84,
                              decoration: BoxDecoration(
                                color: isEmpty ? Colors.transparent : AppColors.mango,
                                borderRadius: BorderRadius.circular(22),
                                border: isEmpty
                                    ? Border.all(color: AppColors.muted.withValues(alpha: 0.33), width: 3, strokeAlign: BorderSide.strokeAlignInside)
                                    : Border.all(color: AppColors.mangoDark, width: 3),
                                boxShadow: isEmpty ? [] : AppShadows.gameTile(AppColors.mango),
                              ),
                              child: Center(
                                child: Text(
                                  letter ?? '؟',
                                  style: AppTypography.gameLetter.copyWith(color: isEmpty ? AppColors.muted : AppColors.white),
                                ),
                              ),
                            );
                          },
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 28),
                  // Drag pool
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppShadows.card,
                      border: Border.all(color: AppColors.ink.withValues(alpha: 0.1), width: 2, strokeAlign: BorderSide.strokeAlignInside),
                    ),
                    child: Column(
                      children: [
                        Text('اِسحَبِ الحَرفَ المَفقود', style: AppTypography.bodySmall.copyWith(color: AppColors.subInk, fontWeight: FontWeight.w700, fontSize: 12)),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: _pool.map((letter) {
                            final isDragging = _dragging == letter;
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 6),
                              child: Draggable<String>(
                                data: letter,
                                onDragStarted: () => setState(() => _dragging = letter),
                                onDragEnd: (_) => setState(() => _dragging = null),
                                feedback: Material(
                                  color: Colors.transparent,
                                  child: _PoolTile(letter: letter, elevated: true),
                                ),
                                childWhenDragging: Opacity(opacity: 0.3, child: _PoolTile(letter: letter)),
                                child: _PoolTile(letter: letter, elevated: isDragging),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Mascot hint
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppShadows.card,
                      border: Border.all(color: AppColors.mint.withValues(alpha: 0.19), width: 2),
                    ),
                    child: Row(
                      children: [
                        // Mini mascot
                        CustomPaint(size: const Size(40, 40), painter: _MiniMascotPainter()),
                        const SizedBox(width: 12),
                        Expanded(child: Text('أَحسَنت! تَبَقَّى حَرفٌ واحِد 👏', style: AppTypography.bodySmall.copyWith(color: AppColors.ink, fontWeight: FontWeight.w600, fontSize: 14))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // CTA
            Positioned(
              bottom: 20, left: 20, right: 20,
              child: PopButton(
                label: 'تَحَقَّق',
                color: AppColors.mint,
                onTap: () => Navigator.pushNamed(context, '/celebrate'),
                large: true, fullWidth: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PoolTile extends StatelessWidget {
  const _PoolTile({required this.letter, this.elevated = false});
  final String letter;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: elevated ? const Offset(0, -4) : Offset.zero,
      child: Transform.rotate(
        angle: elevated ? -0.07 : 0,
        child: Container(
          width: 68, height: 78,
          decoration: BoxDecoration(
            color: elevated ? AppColors.mango : const Color(0xFFF6F0E0),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: elevated ? AppColors.mangoDark : AppColors.ink.withValues(alpha: 0.1), width: elevated ? 3 : 2),
            boxShadow: elevated ? AppShadows.gameTile(AppColors.mango) : AppShadows.card,
          ),
          child: Center(
            child: Text(letter, style: AppTypography.gameLetter.copyWith(color: elevated ? AppColors.white : AppColors.ink, fontSize: 42)),
          ),
        ),
      ),
    );
  }
}

class _CircleBtn extends StatelessWidget {
  const _CircleBtn({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.white, shape: BoxShape.circle, boxShadow: AppShadows.chip), child: Icon(icon, color: AppColors.ink, size: 20)),
    );
  }
}

class _CamelPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width; final h = size.height;
    // Desert ground
    final ground = Path()..moveTo(0, h * 0.81)..quadraticBezierTo(w * 0.27, h * 0.69, w * 0.53, h * 0.78)..quadraticBezierTo(w * 0.8, h * 0.88, w, h * 0.72)..lineTo(w, h)..lineTo(0, h)..close();
    canvas.drawPath(ground, Paint()..color = const Color(0xFFD69B2E));
    // Camel body
    canvas.drawOval(Rect.fromCenter(center: Offset(w * 0.5, h * 0.63), width: 120, height: 44), Paint()..color = const Color(0xFFC7956D));
    // Humps
    final hump1 = Path()..moveTo(w * 0.43, h * 0.56)..quadraticBezierTo(w * 0.46, h * 0.38, w * 0.49, h * 0.56)..close();
    canvas.drawPath(hump1, Paint()..color = const Color(0xFFB37F5C));
    final hump2 = Path()..moveTo(w * 0.53, h * 0.55)..quadraticBezierTo(w * 0.57, h * 0.34, w * 0.6, h * 0.55)..close();
    canvas.drawPath(hump2, Paint()..color = const Color(0xFFB37F5C));
    // Head
    canvas.drawCircle(Offset(w * 0.33, h * 0.53), 14, Paint()..color = const Color(0xFFC7956D));
    // Legs
    for (final lx in [w * 0.43, w * 0.48, w * 0.57, w * 0.62]) {
      canvas.drawRect(Rect.fromLTWH(lx, h * 0.7, 4, 22), Paint()..color = const Color(0xFFA07752));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MiniMascotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 60;
    canvas.drawOval(Rect.fromCenter(center: Offset(30 * s, 34 * s), width: 40 * s, height: 36 * s), Paint()..color = AppColors.mango);
    // Ears
    canvas.drawPath(Path()..moveTo(16 * s, 20 * s)..lineTo(13 * s, 6 * s)..lineTo(24 * s, 16 * s)..close(), Paint()..color = AppColors.mango);
    canvas.drawPath(Path()..moveTo(44 * s, 20 * s)..lineTo(47 * s, 6 * s)..lineTo(36 * s, 16 * s)..close(), Paint()..color = AppColors.mango);
    // Cheeks
    canvas.drawPath(Path()..moveTo(16 * s, 34 * s)..quadraticBezierTo(20 * s, 46 * s, 30 * s, 46 * s)..lineTo(30 * s, 36 * s)..close(), Paint()..color = AppColors.cream);
    canvas.drawPath(Path()..moveTo(44 * s, 34 * s)..quadraticBezierTo(40 * s, 46 * s, 30 * s, 46 * s)..lineTo(30 * s, 36 * s)..close(), Paint()..color = AppColors.cream);
    // Eyes
    canvas.drawOval(Rect.fromCenter(center: Offset(24 * s, 32 * s), width: 4 * s, height: 5 * s), Paint()..color = AppColors.ink);
    canvas.drawOval(Rect.fromCenter(center: Offset(36 * s, 32 * s), width: 4 * s, height: 5 * s), Paint()..color = AppColors.ink);
    // Nose
    canvas.drawOval(Rect.fromCenter(center: Offset(30 * s, 38 * s), width: 4 * s, height: 2.8 * s), Paint()..color = AppColors.ink);
    // Smile
    canvas.drawPath(Path()..moveTo(27 * s, 40 * s)..quadraticBezierTo(30 * s, 43 * s, 33 * s, 40 * s), Paint()..color = AppColors.ink..style = PaintingStyle.stroke..strokeWidth = 1.4 * s..strokeCap = StrokeCap.round);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
