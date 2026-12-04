// lib/core/widgets/app_bottom_navigation.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';

/// Pure UI widget. Selected tab ka single source of truth
/// MainNavigation hai — yaha koi local copy nahi rakhi jaati.
/// Har tap (same tab bhi) parent ko jaata hai, taaki same tab
/// dobara tap karne par us tab ka stack root par reset ho sake.
class AppBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int)? onTap;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  static const double _refWidth = 691;

  static final Color _darkTeal = AppColors.navSelected;
  static final Color _iconTeal = AppColors.navIconInactive;
  static final Color _inactive = AppColors.navLabelInactive;
  static final Color _divider = AppColors.divider;
  static final Color _shadow = AppColors.primary;

  void _onItemTapped(int index) {
    onTap?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final double u = MediaQuery.of(context).size.width / _refWidth;

    final double barHeight = 98 * u;

    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.fromLTRB(
        22 * u,
        6 * u,
        22 * u,
        8 * u,
      ),
      child: SafeArea(
        top: false,
        child: Container(
          height: barHeight,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(barHeight / 2),
            boxShadow: [
              BoxShadow(
                color: _shadow.withOpacity(0.12),
                blurRadius: 22 * u,
                spreadRadius: 1 * u,
                offset: Offset(0, 5 * u),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Row(
                children: [
                  _buildNavItem(
                    u: u,
                    icon: Icons.home_outlined,
                    selectedIcon: Icons.home_rounded,
                    label: 'Home',
                    index: 0,
                  ),

                  _buildDivider(u),

                  _buildNavItem(
                    u: u,
                    icon: Icons.menu_book_outlined,
                    selectedIcon: Icons.menu_book_rounded,
                    label: 'Resources',
                    index: 3,
                  ),

                  _buildDivider(u),

                  _buildNavItem(
                    u: u,
                    icon: Icons.calendar_month_outlined,
                    selectedIcon: Icons.calendar_month_rounded,
                    label: 'Consult',
                    index: 2,
                  ),

                  _buildDivider(u),

                  _buildNavItem(
                    u: u,
                    icon: Icons.school_outlined,
                    selectedIcon: Icons.school_rounded,
                    label: 'Training',
                    index: 1,
                  ),

                  _buildDivider(u),

                  _buildNavItem(
                    u: u,
                    icon: Icons.menu_rounded,
                    selectedIcon: Icons.menu_rounded,
                    label: 'More',
                    index: 4,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDivider(double u) {
    return Container(
      width: 1.2 * u,
      height: 58 * u,
      color: _divider,
    );
  }

  Widget _buildNavItem({
    required double u,
    required IconData icon,
    required IconData selectedIcon,
    required String label,
    required int index,
  }) {
    final bool isSelected = currentIndex == index;

    return Expanded(
      flex: 100,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _onItemTapped(index),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 3 * u,
            vertical: 6 * u,
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOutCubic,
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: 2 * u,
              vertical: 6 * u,
            ),
            decoration: BoxDecoration(
              color: isSelected ? _darkTeal : Colors.transparent,
              borderRadius: BorderRadius.circular(20 * u),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isSelected ? selectedIcon : icon,
                  color: isSelected ? AppColors.surface : _iconTeal,
                  size: 32 * u,
                ),

                SizedBox(height: 4 * u),

                SizedBox(
                  width: double.infinity,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      maxLines: 1,
                      softWrap: false,
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyMedium(
                        fontSize: 16 * u,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? AppColors.surface : _inactive,
                      ).copyWith(height: 1.2),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}