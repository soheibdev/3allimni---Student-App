import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/data/mock_data.dart';
import '../../widgets/pop_button.dart';
import '../../widgets/xp_bar.dart';
import '../../widgets/mascot_widget.dart';

class LessonDetailScreen extends StatefulWidget {
  const LessonDetailScreen({super.key, required this.lesson});
  final LessonData lesson;

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen>
    with SingleTickerProviderStateMixin {
  int _currentStep = 0;
  late final AnimationController _fadeCtrl;
  late final Animation<double> _fadeAnim;

  bool get _isLastStep => _currentStep >= widget.lesson.steps.length - 1;
  double get _progress => (_currentStep + 1) / widget.lesson.steps.length;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeIn);
    _fadeCtrl.forward();
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_isLastStep) {
      Navigator.pushNamedAndRemoveUntil(
        context, '/celebrate',
        (route) => route.settings.name == '/dashboard' || route.settings.name == '/lessons-list',
      );
    } else {
      _fadeCtrl.reset();
      setState(() => _currentStep++);
      _fadeCtrl.forward();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      _fadeCtrl.reset();
      setState(() => _currentStep--);
      _fadeCtrl.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = widget.lesson.steps[_currentStep];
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
                        child: Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.white, shape: BoxShape.circle, boxShadow: AppShadows.chip), child: const Icon(Icons.close, color: AppColors.ink, size: 20)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(999), boxShadow: AppShadows.chip),
                          child: Row(
                            children: [
                              Text(widget.lesson.emoji, style: const TextStyle(fontSize: 18)),
                              const SizedBox(width: 8),
                              Expanded(child: XPBar(progress: _progress, height: 10, color: widget.lesson.color)),
                              const SizedBox(width: 8),
                              Text('${_currentStep + 1}/${widget.lesson.steps.length}', style: AppTypography.caption.copyWith(fontWeight: FontWeight.w800, fontSize: 12)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Lesson title
                Text(widget.lesson.title, style: AppTypography.titleLarge.copyWith(color: widget.lesson.color)),
                const SizedBox(height: 20),

                // Content
                Expanded(
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          // Step emoji
                          if (step.emoji != null)
                            Text(step.emoji!, style: const TextStyle(fontSize: 56)),
                          const SizedBox(height: 16),

                          // Step title
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            decoration: BoxDecoration(
                              color: widget.lesson.color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(step.title, style: AppTypography.titleMedium.copyWith(color: widget.lesson.color)),
                          ),
                          const SizedBox(height: 20),

                          // Step content
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(22),
                              boxShadow: AppShadows.card,
                            ),
                            child: Text(
                              step.content,
                              style: AppTypography.bodyLarge.copyWith(fontSize: 18, height: 2.0),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Mascot
                          if (_currentStep == 0)
                            Row(
                              children: [
                                const MascotWidget(size: 60, animate: true),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(16),
                                      boxShadow: AppShadows.chip,
                                    ),
                                    child: Text('هيا نتعلم معا! 🌟', style: AppTypography.bodySmall.copyWith(fontWeight: FontWeight.w700, color: AppColors.mango)),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Bottom navigation
            Positioned(
              bottom: 20, left: 20, right: 20,
              child: Row(
                children: [
                  if (_currentStep > 0)
                    Expanded(
                      child: PopButton(
                        label: 'السابق',
                        color: AppColors.surface,
                        textColor: AppColors.ink,
                        onTap: _prevStep,
                        large: true,
                        fullWidth: true,
                      ),
                    ),
                  if (_currentStep > 0) const SizedBox(width: 12),
                  Expanded(
                    child: PopButton(
                      label: _isLastStep ? 'إنهاء الدرس' : 'التالي',
                      color: widget.lesson.color,
                      onTap: _nextStep,
                      large: true,
                      fullWidth: true,
                      icon: _isLastStep ? const Icon(Icons.check, color: AppColors.white, size: 20) : const Icon(Icons.chevron_left, color: AppColors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
