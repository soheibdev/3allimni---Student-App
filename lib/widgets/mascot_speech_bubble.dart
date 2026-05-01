import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_shadows.dart';
import '../core/theme/app_typography.dart';

/// Speech bubble card with a triangular pointer (for mascot dialogue).
class MascotSpeechBubble extends StatelessWidget {
  const MascotSpeechBubble({
    super.key,
    required this.speakerName,
    required this.text,
    this.richText,
    this.onAudioTap,
  });

  final String speakerName;
  final String text;
  final InlineSpan? richText;
  final VoidCallback? onAudioTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Triangle pointer
        Positioned(
          top: -10,
          right: 30,
          child: Transform.rotate(
            angle: 0.785, // 45 degrees
            child: Container(
              width: 18,
              height: 18,
              color: AppColors.white,
            ),
          ),
        ),
        // Bubble body
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: AppShadows.card,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$speakerName:',
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.mango,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              richText != null
                  ? RichText(text: TextSpan(style: AppTypography.bodyLarge, children: [richText!]))
                  : Text(text, style: AppTypography.bodyLarge),
              if (onAudioTap != null) ...[
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: onAudioTap,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.volume_up_rounded, color: AppColors.mango, size: 22),
                      const SizedBox(width: 6),
                      Text(
                        'اِستَمِع مَرَّةً أُخرى',
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.mango,
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
