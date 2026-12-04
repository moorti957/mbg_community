import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/navigation/main_navigation.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/features/resource_hub/widgets/what_app_does_screen.dart';
import 'package:mbg_community/features/resource_hub/widgets/what_this_app_does_screen.dart';
import 'package:mbg_community/features/videos/screens/videos_screen.dart';
import 'widgets/resource_widgets.dart';

// ============================================================
// RESOURCE CATEGORY MODEL  (add new categories to the list below)
// ============================================================

class ResourceCategory {
  final String id;
  final String eyebrow;
  final String title;
  final String description;
  final IconData icon;
  final Color accent;
  final WidgetBuilder screenBuilder;

  ResourceCategory({
    required this.id,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.icon,
    required this.accent,
    required this.screenBuilder,
  });
}

class ResourceHubScreen extends StatelessWidget {
  const ResourceHubScreen({super.key});

  /// To add a category later: append one entry here + create its screen.
  static final List<ResourceCategory> categories = [
    ResourceCategory(
      id: 'video_library',
      eyebrow: 'Watch & Learn',
      title: 'Video Library',
      description: 'Watch helpful videos and explore educational content.',
      icon: Icons.play_circle_outline_rounded,
      accent: RH.accentTeal,
      screenBuilder: (_) => VideosScreen(),
    ),
    ResourceCategory(
      id: 'what_app_does',
      eyebrow: 'About the App',
      title: 'What This App Does for You?',
      description:
          'Discover how MBG Community supports your professional journey.',
      icon: Icons.lightbulb_outline_rounded,
      accent: RH.accentAmber,
      screenBuilder: (_) => WhatAppDoesScreen(),
    ),
    ResourceCategory(
      id: 'what_app_helps',
      eyebrow: 'Features',
      title: 'What This App Helps You Do?',
      description:
          'Explore the tools, features, and opportunities available in the app.',
      icon: Icons.explore_outlined,
      accent: RH.accentPurple,
      screenBuilder: (_) =>
          WhatThisAppDoesScreen(), // ✅ Ise bhi same screen use karo
    ),
  ];

  void _open(BuildContext context, ResourceCategory c) {
    Navigator.of(context).push(MaterialPageRoute(builder: c.screenBuilder));
  }

  void _onBottomNavTap(BuildContext context, int index) {
    if (index == 4) {
      Navigator.of(context).popUntil((route) => route.isFirst);
      return;
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => MainNavigation(initialIndex: index)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leadingWidth: 48,
        leading: IconButton(
          padding: EdgeInsets.zero,
          icon: Icon(Icons.arrow_back, size: 20, color: AppColors.textPrimary),
          onPressed: () => AppRouter.goBack(context),
        ),
        titleSpacing: 0,
        title: Text('Resource Hub', style: AppTypography.style(size: 14)),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 24.0 + bottomInset),
        children: [
          // Hero Card
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.mint,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MBG RESOURCES',
                  style: AppTypography.style(
                    size: 14,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Learn, grow and stay supported',
                  style: AppTypography.style(
                    color: AppColors.textPrimary,
                    fontSize: 22,
                  ).copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Curated videos and guides to help you make the most of the MBG Community.',
                  style: AppTypography.bodyMedium(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ).copyWith(height: 1.5),
                ),
              ],
            ),
          ),
          SizedBox(height: 22.0),
          Padding(
            padding: EdgeInsets.only(left: 2.0, bottom: 10.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Browse Categories',
                    style: AppTypography.style(
                      fontSize: 18,
                      color: AppColors.textPrimary,
                    ).copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(
                  '${categories.length} categories',
                  style: AppTypography.bodyMedium(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          for (var i = 0; i < categories.length; i++) ...[
            if (i > 0) SizedBox(height: 12.0),
            _ResourceCategoryCard(
              category: categories[i],
              onTap: () => _open(context, categories[i]),
            ),
          ],
        ],
      ),

      // ✅ Bottom Navigation Added (More = index 4)
    );
  }
}

class _ResourceCategoryCard extends StatelessWidget {
  final ResourceCategory category;
  final VoidCallback onTap;

  const _ResourceCategoryCard({required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.loginInputBorder, width: 1),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowSoft02,
                blurRadius: 6,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Icon Tile
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: category.accent.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(category.icon, color: category.accent, size: 26),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.eyebrow.toUpperCase(),
                      style: AppTypography.style(
                        color: category.accent,
                      ).copyWith(letterSpacing: 0.8),
                    ),
                    SizedBox(height: 6),
                    Text(
                      category.title,
                      style: AppTypography.style().copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      category.description,
                      style: AppTypography.bodyMedium(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ).copyWith(height: 1.4),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: category.accent.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: category.accent,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
