import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../widgets/chip_badge.dart';
import '../../widgets/lesson_node.dart';
import '../../widgets/mascot_widget.dart';
import '../../widgets/bottom_nav_bar.dart';

class HomeMapScreen extends StatefulWidget {
  const HomeMapScreen({super.key});
  @override
  State<HomeMapScreen> createState() => _HomeMapScreenState();
}

class _HomeMapScreenState extends State<HomeMapScreen> {
  final int _navIndex = 0;

  static const _nodes = [
    _NodeData(letter: 'أ', state: NodeState.completed, stars: 3, x: 249, y: 89),
    _NodeData(letter: 'ب', state: NodeState.completed, stars: 2, x: 109, y: 159),
    _NodeData(letter: 'ت', state: NodeState.completed, stars: 3, x: 229, y: 249),
    _NodeData(letter: 'ث', state: NodeState.active, stars: 0, x: 73, y: 323),
    _NodeData(letter: null, state: NodeState.locked, stars: 0, x: 209, y: 419),
    _NodeData(letter: null, state: NodeState.locked, stars: 0, x: 69, y: 509),
    _NodeData(letter: null, state: NodeState.locked, stars: 0, x: 189, y: 599),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Sky-to-green-to-cream gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter, end: Alignment.bottomCenter,
                colors: [Color(0xFF7FC4FF), Color(0xFFC8E9A6), AppColors.cream],
                stops: [0.0, 0.6, 1.0],
              ),
            ),
          ),
          // Top header
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  // Avatar
                  Container(
                    width: 42, height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.mango, shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 3),
                      boxShadow: AppShadows.chip,
                    ),
                    child: const Center(child: Text('س', style: TextStyle(color: AppColors.white, fontWeight: FontWeight.w900, fontSize: 18))),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('مَرحَبًا', style: AppTypography.caption.copyWith(color: AppColors.subInk, fontWeight: FontWeight.w600)),
                      Text('سَلمى 👋', style: AppTypography.titleSmall.copyWith(fontWeight: FontWeight.w800, color: AppColors.ink, fontSize: 14)),
                    ],
                  ),
                  const Spacer(),
                  ChipBadge(
                    icon: const Icon(Icons.local_fire_department, color: AppColors.white, size: 16),
                    value: '7',
                    iconBackground: AppColors.coral,
                  ),
                  const SizedBox(width: 8),
                  ChipBadge(
                    icon: Container(
                      width: 18, height: 18,
                      decoration: const BoxDecoration(color: AppColors.sunny, shape: BoxShape.circle),
                      child: Center(child: Text('د', style: AppTypography.caption.copyWith(color: AppColors.sunnyDark, fontWeight: FontWeight.w900, fontSize: 11))),
                    ),
                    value: '240',
                    iconBackground: AppColors.sunny,
                  ),
                ],
              ),
            ),
          ),
          // World info banner
          Positioned(
            top: MediaQuery.of(context).padding.top + 60, left: 16, right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.ink.withValues(alpha: 0.82),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('العَالَم ١ — الحُروف', style: AppTypography.caption.copyWith(color: AppColors.white.withValues(alpha: 0.7))),
                      Text('جَزيرَةُ الأَبجَدِيَّة', style: AppTypography.titleMedium.copyWith(color: AppColors.white)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('التَّقَدُّم', style: AppTypography.caption.copyWith(color: AppColors.white.withValues(alpha: 0.7))),
                      Text('٣ / ٧', style: AppTypography.titleMedium.copyWith(color: AppColors.white)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Scrollable map
          Positioned(
            top: MediaQuery.of(context).padding.top + 130, left: 0, right: 0, bottom: 80,
            child: SingleChildScrollView(
              child: SizedBox(
                height: 740,
                child: Stack(
                  children: [
                    // Dotted path
                    CustomPaint(size: const Size(390, 740), painter: _PathPainter()),
                    // Lesson nodes
                    ..._nodes.map((n) => Positioned(
                      left: n.x.toDouble(),
                      top: n.y.toDouble(),
                      child: GestureDetector(
                        onTap: n.state != NodeState.locked ? () => Navigator.pushNamed(context, '/lesson') : null,
                        child: LessonNode(
                          state: n.state,
                          letter: n.letter,
                          stars: n.stars,
                          label: n.state == NodeState.active ? 'اِبدَأ الآن!' : null,
                        ),
                      ),
                    )),
                    // Mascot near active node
                    Positioned(
                      left: 20, top: 300,
                      child: MascotWidget(size: 72, animate: true, mood: MascotMood.excited),
                    ),
                    // Locked world banner
                    Positioned(
                      bottom: 20, left: 0, right: 0,
                      child: Center(
                        child: Container(
                          width: 200,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColors.ink.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Column(
                            children: [
                              Text('العَالَم ٢ — التَّشكيل', style: AppTypography.bodySmall.copyWith(color: AppColors.white, fontWeight: FontWeight.w700, fontSize: 12)),
                              Text('اِفتَحْ بِإِكمالِ هَذا العَالَم', style: AppTypography.caption.copyWith(color: AppColors.white.withValues(alpha: 0.7), fontSize: 10)),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Bottom nav
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: BottomNavBar(currentIndex: _navIndex, onTap: (i) {
              if (i == 0) {
                Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (_) => false);
              } else if (i == 1) {
                Navigator.pushNamed(context, '/lessons-list');
              } else if (i == 2) {
                Navigator.pushNamed(context, '/rewards');
              } else if (i == 3) {
                Navigator.pushNamed(context, '/stories');
              } else if (i == 4) {
                Navigator.pushNamed(context, '/rewards');
              }
            }),
          ),
        ],
      ),
    );
  }
}

class _NodeData {
  const _NodeData({required this.letter, required this.state, required this.stars, required this.x, required this.y});
  final String? letter;
  final NodeState state;
  final int stars, x, y;
}

class _PathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.9)
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Create dashed effect
    const dashWidth = 2.0;
    const dashSpace = 18.0;

    final path = Path()
      ..moveTo(280, 120)
      ..quadraticBezierTo(200, 150, 140, 190)
      ..quadraticBezierTo(200, 240, 260, 280)
      ..quadraticBezierTo(180, 320, 110, 360)
      ..quadraticBezierTo(170, 410, 240, 450)
      ..quadraticBezierTo(160, 490, 100, 540)
      ..quadraticBezierTo(150, 585, 220, 630);

    // Draw dashed path
    final metrics = path.computeMetrics();
    for (final metric in metrics) {
      double distance = 0;
      while (distance < metric.length) {
        final extractPath = metric.extractPath(distance, distance + dashWidth);
        canvas.drawPath(extractPath, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
