import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/data/mock_data.dart';
import '../../widgets/pop_button.dart';
import '../../widgets/xp_bar.dart';
import '../../widgets/quiz_option_tile.dart';

class StoryReadScreen extends StatefulWidget {
  const StoryReadScreen({super.key, required this.story});
  final StoryData story;

  @override
  State<StoryReadScreen> createState() => _StoryReadScreenState();
}

class _StoryReadScreenState extends State<StoryReadScreen> {
  int _currentPage = 0;
  bool _showReflection = false;
  int? _selectedOption;
  bool _submitted = false;
  final _textController = TextEditingController();
  bool _isPlaying = false;

  bool get _isLastPage => _currentPage >= widget.story.pages.length - 1;
  double get _progress => (_currentPage + 1) / widget.story.pages.length;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_isLastPage) {
      setState(() => _showReflection = true);
    } else {
      setState(() => _currentPage++);
    }
  }

  void _prevPage() {
    if (_currentPage > 0) setState(() => _currentPage--);
  }

  void _submitReflection() {
    setState(() => _submitted = true);
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) {
        Navigator.pushNamedAndRemoveUntil(context, '/celebrate', (route) => route.settings.name == '/dashboard' || route.settings.name == '/stories');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showReflection) return _buildReflection();
    return _buildReader();
  }

  Widget _buildReader() {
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
                              Icon(Icons.auto_stories, color: widget.story.coverColor, size: 18),
                              const SizedBox(width: 8),
                              Expanded(child: XPBar(progress: _progress, height: 10, color: widget.story.coverColor)),
                              const SizedBox(width: 8),
                              Text('${_currentPage + 1}/${widget.story.pages.length}', style: AppTypography.caption.copyWith(fontWeight: FontWeight.w800, fontSize: 12)),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Story title
                Text(widget.story.title, style: AppTypography.titleLarge.copyWith(color: widget.story.coverColor)),
                const SizedBox(height: 4),
                Text(widget.story.coverEmoji, style: const TextStyle(fontSize: 48)),
                const SizedBox(height: 16),

                // Story text
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: AppShadows.card,
                      ),
                      child: SingleChildScrollView(
                        child: Text(
                          widget.story.pages[_currentPage],
                          style: AppTypography.bodyLarge.copyWith(fontSize: 19, height: 2.0),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Audio play button
                GestureDetector(
                  onTap: () => setState(() => _isPlaying = !_isPlaying),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: _isPlaying ? widget.story.coverColor.withValues(alpha: 0.12) : AppColors.white,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: AppShadows.chip,
                      border: Border.all(color: widget.story.coverColor.withValues(alpha: 0.3)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(_isPlaying ? Icons.pause : Icons.volume_up, color: widget.story.coverColor, size: 20),
                        const SizedBox(width: 8),
                        Text(_isPlaying ? 'إيقاف' : 'استمع للقصة', style: AppTypography.bodySmall.copyWith(color: widget.story.coverColor, fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Navigation buttons
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Row(
                    children: [
                      if (_currentPage > 0)
                        Expanded(
                          child: PopButton(
                            label: 'السابق',
                            color: AppColors.surface,
                            textColor: AppColors.ink,
                            onTap: _prevPage,
                            large: true,
                            fullWidth: true,
                          ),
                        ),
                      if (_currentPage > 0) const SizedBox(width: 12),
                      Expanded(
                        child: PopButton(
                          label: _isLastPage ? 'أسئلة التأمل' : 'التالي',
                          color: widget.story.coverColor,
                          onTap: _nextPage,
                          large: true,
                          fullWidth: true,
                          icon: Icon(_isLastPage ? Icons.quiz : Icons.chevron_left, color: AppColors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReflection() {
    final correct = _selectedOption == widget.story.correctOption;
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
          child: Column(
            children: [
              // Header
              Row(
                children: [
                  GestureDetector(
                    onTap: () => setState(() => _showReflection = false),
                    child: Container(
                      width: 44, height: 44,
                      decoration: BoxDecoration(color: AppColors.white, shape: BoxShape.circle, boxShadow: AppShadows.chip),
                      child: const Icon(Icons.chevron_right, color: AppColors.ink, size: 24),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Text('أسئلة التأمل 🤔', style: AppTypography.titleLarge),
                ],
              ),
              const SizedBox(height: 24),

              // Emoji header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: widget.story.coverColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Text(widget.story.coverEmoji, style: const TextStyle(fontSize: 64)),
              ),
              const SizedBox(height: 24),

              // Question
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: AppShadows.card,
                  border: Border.all(color: widget.story.coverColor.withValues(alpha: 0.2), width: 2),
                ),
                child: Column(
                  children: [
                    Text(
                      widget.story.question,
                      style: AppTypography.titleMedium.copyWith(fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    ...List.generate(widget.story.options.length, (i) {
                      return QuizOptionTile(
                        label: widget.story.options[i],
                        index: i,
                        selected: _selectedOption == i,
                        showResult: _submitted,
                        correct: _submitted ? (i == widget.story.correctOption) : null,
                        onTap: () => setState(() => _selectedOption = i),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Free text input
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: AppShadows.card,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'ماذا فهمت من القصة؟',
                      style: AppTypography.titleMedium.copyWith(fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _textController,
                      maxLines: 4,
                      textInputAction: TextInputAction.done,
                      textAlign: TextAlign.right,
                      style: AppTypography.bodyLarge.copyWith(color: AppColors.ink, fontSize: 16),
                      decoration: InputDecoration(
                        hintText: 'اكتب رأيك هنا يا بطل...',
                        hintStyle: AppTypography.bodyMedium.copyWith(color: AppColors.muted),
                        filled: true,
                        fillColor: AppColors.cream,
                        contentPadding: const EdgeInsets.all(16),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide(color: widget.story.coverColor.withValues(alpha: 0.5), width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              if (_submitted && correct)
                Container(
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                    color: AppColors.mint.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.mint.withValues(alpha: 0.4), width: 2),
                  ),
                  child: Row(
                    children: [
                      const Text('🎉', style: TextStyle(fontSize: 32)),
                      const SizedBox(width: 16),
                      Expanded(child: Text('إجابة صحيحة! أحسنت!', style: AppTypography.titleMedium.copyWith(color: AppColors.mintDark))),
                    ],
                  ),
                ),

              if (_submitted && !correct)
                Container(
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                    color: AppColors.coral.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppColors.coral.withValues(alpha: 0.4), width: 2),
                  ),
                  child: Row(
                    children: [
                      const Text('💪', style: TextStyle(fontSize: 32)),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          'حاول مرة أخرى!\nالإجابة الصحيحة:\n${widget.story.options[widget.story.correctOption]}',
                          style: AppTypography.bodyMedium.copyWith(color: AppColors.coralDark, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ),
                ),

              PopButton(
                label: _submitted ? 'مُتابَعَة' : 'إِرسَال',
                color: widget.story.coverColor,
                onTap: () {
                  if (_submitted) {
                    Navigator.pushNamedAndRemoveUntil(context, '/celebrate', (route) => route.settings.name == '/dashboard' || route.settings.name == '/stories');
                  } else {
                    _submitReflection();
                  }
                },
                large: true,
                fullWidth: true,
                enabled: _selectedOption != null || _textController.text.trim().isNotEmpty,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
