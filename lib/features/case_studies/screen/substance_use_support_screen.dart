// lib/features/case_studies/screens/substance_use_support_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/navigation/main_navigation.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/widgets/app_bottom_navigation.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/features/case_studies/screen/data/case_studies_mock_data.dart';
import 'package:mbg_community/features/case_studies/screen/models/case_study_model.dart';
import 'package:mbg_community/features/case_studies/screen/case_study_details_screen.dart';

class SubstanceUseSupportScreen extends StatelessWidget {
  const SubstanceUseSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.background,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 20, color: AppColors.textPrimary),
          onPressed: () => AppRouter.goBack(context),
        ),
        title: Text(
          'Substance Use Support',
          style: AppTypography.style(size: 14),
        ),
        centerTitle: false,
        titleSpacing: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.search, size: 20, color: AppColors.textPrimary),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Search — coming soon'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          // Bottom padding reduced from 100 → 16 because the bottom nav
          // now reserves its own space via Scaffold.bottomNavigationBar.
          padding: EdgeInsets.fromLTRB(8, 4, 8, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeroBanner(),
              SizedBox(height: 8),
              _buildGrid(context),
            ],
          ),
        ),
      ),
      // ── Main bottom navigation — More (index 4) stays highlighted ──
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 4,
        onTap: (index) => _onBottomNavTap(context, index),
      ),
    );
  }

  /// Reuses the existing `MainNavigation(initialIndex: ...)` pattern
  /// (same one used by `AppRouter.home`). More (4) pops back to the
  /// shell; other tabs replace the route with the shell at that index.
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

  // =====================================================
  // HERO BANNER
  // =====================================================
  Widget _buildHeroBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        height: 108,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(color: AppColors.mint),
            Positioned(
              right: 0,
              top: 0,
              bottom: 0,
              width: 165,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(80),
                  bottomLeft: Radius.circular(80),
                ),
                child: Image.network(
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600&q=80',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(color: AppColors.paleMint),
                ),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.fromLTRB(14, 12, 14, 12),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.paleMint,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.psychology_outlined,
                        size: 22,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'CASE STUDIES',
                            style: AppTypography.style(
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Substance Use\nSupport',
                            style: AppTypography.style(
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // GRID
  // =====================================================
  Widget _buildGrid(BuildContext context) {
    final items = CaseStudiesMockData.items;

    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, i) {
        final item = items[i];
        return _buildCaseStudyCard(context, item);
      },
    );
  }

  Widget _buildCaseStudyCard(BuildContext context, CaseStudyModel item) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CaseStudyDetailsScreen(
              title: item.title,
              imageUrl: item.imageUrl,
            ),
          ),
        );
      },
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.loginInputBorder, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.9,
              child: Image.network(
                item.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => ColoredBox(
                  color: AppColors.imageFallbackBg,
                  child: Icon(
                    Icons.image_outlined,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(8, 7, 8, 7),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Color(item.theme.pillBg),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        item.category,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(
                          color: Color(item.theme.pillFg),
                        ),
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.style(size: 14),
                    ),
                    SizedBox(height: 3),
                    Expanded(
                      child: Text(
                        item.description,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(size: 14),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Color(item.theme.arrowBg),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.chevron_right,
                          size: 14,
                          color: Color(item.theme.pillFg),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
