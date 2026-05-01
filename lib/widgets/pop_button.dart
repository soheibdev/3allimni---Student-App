import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_shadows.dart';
import '../core/theme/app_typography.dart';
import '../core/constants/app_constants.dart';

/// A 3D "chunky" button with a colored bottom edge that presses down on tap.
class PopButton extends StatefulWidget {
  const PopButton({
    super.key,
    required this.label,
    required this.onTap,
    this.color = AppColors.mango,
    this.textColor = AppColors.white,
    this.icon,
    this.large = false,
    this.fullWidth = false,
    this.enabled = true,
  });

  final String label;
  final VoidCallback onTap;
  final Color color;
  final Color textColor;
  final Widget? icon;
  final bool large;
  final bool fullWidth;
  final bool enabled;

  @override
  State<PopButton> createState() => _PopButtonState();
}

class _PopButtonState extends State<PopButton> {
  bool _pressed = false;

  void _onDown(TapDownDetails _) => setState(() => _pressed = true);
  void _onUp(TapUpDetails _) {
    setState(() => _pressed = false);
    widget.onTap();
  }
  void _onCancel() => setState(() => _pressed = false);

  @override
  Widget build(BuildContext context) {
    final h = widget.large ? AppConstants.buttonHeightLarge : AppConstants.buttonHeight;
    final style = widget.large ? AppTypography.buttonLarge : AppTypography.buttonMedium;

    return GestureDetector(
      onTapDown: widget.enabled ? _onDown : null,
      onTapUp: widget.enabled ? _onUp : null,
      onTapCancel: widget.enabled ? _onCancel : null,
      child: AnimatedContainer(
        duration: AppConstants.pressDuration,
        height: h,
        width: widget.fullWidth ? double.infinity : null,
        padding: EdgeInsets.symmetric(horizontal: widget.large ? 28 : 22),
        transform: Matrix4.translationValues(0, _pressed ? 2 : 0, 0),
        decoration: BoxDecoration(
          color: widget.enabled ? widget.color : AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.radiusButton),
          boxShadow: _pressed
              ? AppShadows.popButtonPressed(widget.color)
              : AppShadows.popButton(widget.color),
        ),
        child: Row(
          mainAxisSize: widget.fullWidth ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[
              widget.icon!,
              const SizedBox(width: 8),
            ],
            Text(
              widget.label,
              style: style.copyWith(color: widget.textColor),
            ),
          ],
        ),
      ),
    );
  }
}
