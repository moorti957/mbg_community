import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../theme/color_themes.dart';
import '../theme/typography.dart';

/// Reusable primary button component
/// Used across the entire application
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isFullWidth;
  final double? width;
  final double height;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;
  final bool isLoading;
  final bool isEnabled;

  // Optional icon
  final IconData? icon;
  final double iconSize;
  final bool iconAtEnd;

  const PrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isFullWidth = true,
    this.width,
    this.height = 50.0,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.isLoading = false,
    this.isEnabled = true,
    this.icon,
    this.iconSize = 20.0,
    this.iconAtEnd = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveWidth = isFullWidth ? double.infinity : (width ?? 200.0);

    final effectiveBackgroundColor =
        backgroundColor ?? AppColors.onboardingButtonBackground;

    final effectiveTextColor = textColor ?? AppColors.onboardingButtonText;

    final effectiveBorderRadius = borderRadius ?? 30.0;

    Widget buttonContent;

    if (isLoading) {
      buttonContent = SizedBox(
        height: 22,
        width: 22,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(effectiveTextColor),
        ),
      );
    } else {
      final label = Text(
        text,
        style: AppTypography.buttonLarge(color: effectiveTextColor),
        textAlign: TextAlign.center,
      );

      final buttonIcon = icon == null
          ? null
          : Icon(icon, size: iconSize, color: effectiveTextColor);

      if (buttonIcon == null) {
        buttonContent = label;
      } else {
        buttonContent = Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: iconAtEnd
              ? [label, SizedBox(width: 10), buttonIcon]
              : [buttonIcon, SizedBox(width: 10), label],
        );
      }
    }

    return SizedBox(
      width: effectiveWidth,
      height: height,
      child: ElevatedButton(
        onPressed: (isEnabled && !isLoading) ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: effectiveBackgroundColor,
          foregroundColor: effectiveTextColor,
          disabledBackgroundColor: effectiveBackgroundColor,
          disabledForegroundColor: effectiveTextColor,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(effectiveBorderRadius),
          ),
          padding: EdgeInsets.symmetric(horizontal: 24.0),
        ),
        child: buttonContent,
      ),
    );
  }
}
