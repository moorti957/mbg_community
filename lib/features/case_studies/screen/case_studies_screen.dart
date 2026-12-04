// lib/features/case_studies/screens/case_studies_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/main_navigation.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/widgets/app_bottom_navigation.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/features/case_studies/screen/substance_use_support_screen.dart';

class CaseStudiesScreen extends StatelessWidget {
  const CaseStudiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.background,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.background,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    final items = <_CaseStudyItem>[
      _CaseStudyItem(
        icon: Icons.psychology_outlined,
        title: 'Substance Use Support',
        description:
            'Using harm-reduction strategies to build trust and progress.',
        bgColor: AppColors.mint,
        iconBg: AppColors.paleMint,
        fg: AppColors.primary,
      ),
      _CaseStudyItem(
        icon: Icons.groups_outlined,
        title: 'Crisis Intervention',
        description: 'Applying IM-CAT principles in a high-stress situation.',
        bgColor: AppColors.surfacePurple,
        iconBg: AppColors.palePurple,
        fg: AppColors.accentPurple,
      ),
      _CaseStudyItem(
        icon: Icons.fact_check_outlined,
        title: 'Engagement & Retention',
        description: 'Strengthening engagement through trauma-informed care.',
        bgColor: AppColors.surfacePeach,
        iconBg: AppColors.palePeach,
        fg: AppColors.accentOrange,
      ),
      _CaseStudyItem(
        icon: Icons.volunteer_activism_outlined,
        title: 'Co-Occurring Conditions',
        description: 'A collaborative approach to dual diagnosis support.',
        bgColor: AppColors.surfaceBlue,
        iconBg: AppColors.paleBlue,
        fg: AppColors.accentBlue,
      ),
      _CaseStudyItem(
        icon: Icons.bar_chart_rounded,
        title: 'Staff Training Impact',
        description: 'How the app improved team consistency and documentation.',
        bgColor: AppColors.mint,
        iconBg: AppColors.paleMint,
        fg: AppColors.primary,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        toolbarHeight: 56,
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        leadingWidth: 48,

        titleSpacing: 4,
        title: Text('Case Studies', style: AppTypography.style(size: 14)),
        actions: [
          IconButton(
            tooltip: 'Search',
            icon: Icon(Icons.search, size: 20),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Search coming soon'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeroBanner()),
            SliverToBoxAdapter(child: SizedBox(height: 9)),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 4),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final item = items[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 7),
                    child: _buildCategoryCard(context, item),
                  );
                }, childCount: items.length),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 16)),
          ],
        ),
      ),
      // ── Main bottom navigation — More (index 4) stays highlighted ──
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 4, // More tab remains selected
        onTap: (index) => _onBottomNavTap(context, index),
      ),
    );
  }

  /// Reuses the existing navigation architecture (MainNavigation with
  /// initialIndex). More (index 4) simply pops back to the shell that
  /// already has More selected. Other tabs replace with a fresh shell.
  void _onBottomNavTap(BuildContext context, int index) {
    if (index == 4) {
      // Already logically on "More" — return to the shell hosting the tabs.
      Navigator.of(context).popUntil((route) => route.isFirst);
      return;
    }

    // Other tabs: rebuild the shell with that tab selected.
    // Mirrors AppRouter.home's pattern: MainNavigation(initialIndex: ...)
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => MainNavigation(initialIndex: index)),
      (route) => false,
    );
  }

  Widget _buildHeroBanner() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(14),
          bottomRight: Radius.circular(14),
        ),
        child: SizedBox(
          height: 132,
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?auto=format&fit=crop&w=1200&h=500&q=90',
                width: double.infinity,
                height: 132,
                fit: BoxFit.cover,
                alignment: Alignment(0.0, -0.25),
                filterQuality: FilterQuality.high,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: AppColors.mintLoading,
                    alignment: Alignment.center,
                    child: SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.mintLoading,
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: 32,
                      color: AppColors.primary,
                    ),
                  );
                },
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      AppColors.textPrimaryOverlayStrong,
                      AppColors.textPrimaryOverlayMedium,
                      Colors.transparent,
                    ],
                    stops: [0.0, 0.52, 1.0],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Case\nStudies',
                        style: AppTypography.style(size: 14),
                      ),
                      SizedBox(height: 7),
                      SizedBox(
                        width: 27,
                        child: Divider(
                          color: AppColors.mintAccentLine,
                          thickness: 2.5,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, _CaseStudyItem item) {
    return Material(
      color: item.bgColor,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          if (item.title == 'Substance Use Support') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SubstanceUseSupportScreen()),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Opening: ${item.title}'),
                backgroundColor: AppColors.primary,
              ),
            );
          }
        },
        child: SizedBox(
          height: 76,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 9),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: item.iconBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(item.icon, size: 21, color: item.fg),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(size: 14),
                      ),
                      SizedBox(height: 5),
                      Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(size: 14),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 6),
                Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                    color: item.iconBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    size: 17,
                    color: item.fg,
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

class _CaseStudyItem {
  final IconData icon;
  final String title;
  final String description;
  final Color bgColor;
  final Color iconBg;
  final Color fg;

  _CaseStudyItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.bgColor,
    required this.iconBg,
    required this.fg,
  });
}
