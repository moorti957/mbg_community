// lib/core/widgets/pagination_dots.dart
// EXISTING OR NEW - Creating reusable component

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../theme/color_themes.dart';

/// Reusable pagination dots component
/// Can be used across onboarding, carousels, etc.
class PaginationDots extends StatelessWidget {
  final int totalPages;
  final int currentPage;
  final double dotSize;
  final double activeDotSize;
  final Color? activeColor;
  final Color? inactiveColor;
  final double spacing;

  const PaginationDots({
    super.key,
    required this.totalPages,
    required this.currentPage,
    this.dotSize = 8.0,
    this.activeDotSize = 24.0,
    this.activeColor,
    this.inactiveColor,
    this.spacing = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalPages,
        (index) => AnimatedContainer(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: EdgeInsets.symmetric(horizontal: spacing / 2),
          width: index == currentPage ? activeDotSize : dotSize,
          height: dotSize,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(dotSize / 2),
            color: index == currentPage
                ? (activeColor ?? AppColors.onboardingActiveDot)
                : (inactiveColor ?? AppColors.onboardingInactiveDot),
          ),
        ),
      ),
    );
  }
}
