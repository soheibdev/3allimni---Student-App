import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/theme/app_shadows.dart';
import '../../widgets/pop_button.dart';
import '../../widgets/xp_bar.dart';

class MatchPictureScreen extends StatefulWidget {
  const MatchPictureScreen({super.key});
  @override
  State<MatchPictureScreen> createState() => _MatchPictureScreenState();
}

class _MatchPictureScreenState extends State<MatchPictureScreen> {
  int? _selected;

  static const _options = [
    _Option(emoji: '🐪', label: 'جَمَل'),
    _Option(emoji: '🐱', label: 'قِطّة'),
    _Option(emoji: '🐘', label: 'فيل'),
    _Option(emoji: '🦁', label: 'أَسَد'),
  ];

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
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.white, shape: BoxShape.circle, boxShadow: AppShadows.chip), child: const Icon(Icons.chevron_right, color: AppColors.ink, size: 20)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(999), boxShadow: AppShadows.chip),
                            child: Row(
                              children: [
                                const Icon(Icons.favorite, color: AppColors.coralDark, size: 18),
                                const SizedBox(width: 10),
                                const Expanded(child: XPBar(progress: 0.5, height: 10)),
                                const SizedBox(width: 10),
                                Text('٥/١٠', style: AppTypography.caption.copyWith(color: AppColors.subInk, fontWeight: FontWeight.w800, fontSize: 12)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text('طابِقِ الكَلِمَة مَعَ الصُّورَة', style: AppTypography.displaySmall.copyWith(fontSize: 28), textAlign: TextAlign.center),
                  const SizedBox(height: 20),
                  // Target word
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppShadows.card,
                      border: Border.all(color: AppColors.mango.withValues(alpha: 0.3), width: 2),
                    ),
                    child: Text('جَمَل', style: AppTypography.displayMedium.copyWith(color: AppColors.mango, fontSize: 40)),
                  ),
                  const SizedBox(height: 24),
                  // 2x2 grid
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 14, crossAxisSpacing: 14),
                      itemCount: _options.length,
                      itemBuilder: (_, i) {
                        final o = _options[i];
                        final sel = _selected == i;
                        final correct = i == 0;
                        return GestureDetector(
                          onTap: () => setState(() => _selected = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(22),
                              boxShadow: AppShadows.card,
                              border: Border.all(
                                color: sel ? (correct ? AppColors.mint : AppColors.coral) : AppColors.border,
                                width: sel ? 3 : 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(o.emoji, style: const TextStyle(fontSize: 56)),
                                const SizedBox(height: 8),
                                Text(o.label, style: AppTypography.titleMedium),
                                if (sel && correct)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Icon(Icons.check_circle, color: AppColors.mint, size: 24),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 20, left: 20, right: 20,
              child: PopButton(
                label: 'تَحَقَّق',
                color: AppColors.mint,
                onTap: () => Navigator.pop(context),
                large: true, fullWidth: true,
                enabled: _selected != null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Option {
  const _Option({required this.emoji, required this.label});
  final String emoji, label;
}
