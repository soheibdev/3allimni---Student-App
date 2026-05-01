import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/data/mock_data.dart';
import '../../widgets/pop_button.dart';
import '../../widgets/xp_bar.dart';
import '../../widgets/countdown_timer.dart';
import '../../widgets/quiz_option_tile.dart';
import '../../widgets/star_row.dart';
import '../../widgets/mascot_widget.dart';
import '../../widgets/confetti_overlay.dart';
import '../../widgets/sparkles_overlay.dart';

class ChallengeQuizScreen extends StatefulWidget {
  const ChallengeQuizScreen({super.key, required this.challenge});
  final ChallengeData challenge;

  @override
  State<ChallengeQuizScreen> createState() => _ChallengeQuizScreenState();
}

class _ChallengeQuizScreenState extends State<ChallengeQuizScreen> {
  int _currentQuestion = 0;
  int _score = 0;
  int? _selectedOption;
  bool _showResult = false;
  bool _quizFinished = false;
  final _timerKey = GlobalKey<CountdownTimerState>();

  List<QuizQuestion> get _questions => widget.challenge.questions;
  QuizQuestion get _current => _questions[_currentQuestion];
  double get _progress => (_currentQuestion + 1) / _questions.length;

  void _selectOption(int index) {
    if (_showResult) return;
    setState(() {
      _selectedOption = index;
    });
  }

  void _checkAnswer() {
    if (_selectedOption == null) return;
    final correct = _selectedOption == _current.correctIndex;
    if (correct) _score++;
    setState(() => _showResult = true);

    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      if (_currentQuestion < _questions.length - 1) {
        setState(() {
          _currentQuestion++;
          _selectedOption = null;
          _showResult = false;
        });
      } else {
        _timerKey.currentState?.stop();
        setState(() => _quizFinished = true);
      }
    });
  }

  void _onTimeUp() {
    if (!_quizFinished) {
      setState(() => _quizFinished = true);
    }
  }

  int get _starsEarned {
    final pct = _score / _questions.length;
    if (pct >= 0.9) return 3;
    if (pct >= 0.6) return 2;
    if (pct >= 0.3) return 1;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    if (_quizFinished) return _buildResults();
    return _buildQuiz();
  }

  Widget _buildQuiz() {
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
                                Text('${_currentQuestion + 1}/${_questions.length}', style: AppTypography.caption.copyWith(fontWeight: FontWeight.w800, fontSize: 12)),
                                const SizedBox(width: 8),
                                Expanded(child: XPBar(progress: _progress, height: 10, color: widget.challenge.color)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Timer
                  CountdownTimer(
                    key: _timerKey,
                    totalSeconds: widget.challenge.timeLimitSeconds,
                    onFinished: _onTimeUp,
                    color: widget.challenge.color,
                  ),
                  const SizedBox(height: 8),

                  // Score
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.sunny.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, color: AppColors.sunny, size: 16),
                        const SizedBox(width: 4),
                        Text('النقاط: $_score', style: AppTypography.bodySmall.copyWith(color: AppColors.sunnyDark, fontWeight: FontWeight.w800, fontSize: 13)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Question
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: AppShadows.card,
                        border: Border.all(color: widget.challenge.color.withValues(alpha: 0.2), width: 2),
                      ),
                      child: Column(
                        children: [
                          Text(widget.challenge.emoji, style: const TextStyle(fontSize: 36)),
                          const SizedBox(height: 12),
                          Text(
                            _current.question,
                            style: AppTypography.titleMedium.copyWith(fontSize: 18),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Options
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: List.generate(_current.options.length, (i) {
                        return QuizOptionTile(
                          label: _current.options[i],
                          index: i,
                          selected: _selectedOption == i,
                          showResult: _showResult,
                          correct: _showResult ? (i == _current.correctIndex) : null,
                          onTap: () => _selectOption(i),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            // Check button
            Positioned(
              bottom: 20, left: 20, right: 20,
              child: PopButton(
                label: 'تحقق',
                color: widget.challenge.color,
                onTap: _checkAnswer,
                large: true, fullWidth: true,
                enabled: _selectedOption != null && !_showResult,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResults() {
    final pct = (_score / _questions.length * 100).toInt();
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0, -0.4), radius: 1.2,
                colors: [AppColors.sunny, widget.challenge.color, AppColors.cream],
                stops: const [0.0, 0.5, 1.0],
              ),
            ),
          ),
          if (_starsEarned >= 2) const SparklesOverlay(count: 16),
          if (_starsEarned >= 3) const ConfettiOverlay(count: 14),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _starsEarned >= 2 ? 'ممتاز!' : 'أحسنت!',
                      style: AppTypography.displayLarge.copyWith(fontSize: 48, shadows: [
                        Shadow(color: AppColors.ink.withValues(alpha: 0.25), offset: const Offset(0, 6)),
                      ]),
                    ),
                    const SizedBox(height: 16),
                    StarRow(filled: _starsEarned, total: 3, size: 48),
                    const SizedBox(height: 20),
                    const MascotWidget(size: 120, animate: true, mood: MascotMood.excited),
                    const SizedBox(height: 20),
                    // Results card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: Column(
                        children: [
                          Text('$_score / ${_questions.length} إجابة صحيحة', style: AppTypography.titleLarge.copyWith(color: AppColors.white, fontSize: 24)),
                          const SizedBox(height: 8),
                          Text('$pct%', style: AppTypography.displayMedium.copyWith(color: AppColors.white, fontSize: 40)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.sunny.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text('+${widget.challenge.xpReward} نقطة', style: AppTypography.titleMedium.copyWith(color: AppColors.white)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    PopButton(
                      label: 'العودة',
                      color: AppColors.white,
                      textColor: AppColors.ink,
                      onTap: () => Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (_) => false),
                      large: true, fullWidth: true,
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _currentQuestion = 0;
                          _score = 0;
                          _selectedOption = null;
                          _showResult = false;
                          _quizFinished = false;
                        });
                      },
                      child: Text('إعادة التحدي', style: AppTypography.bodyMedium.copyWith(color: AppColors.white.withValues(alpha: 0.8))),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
