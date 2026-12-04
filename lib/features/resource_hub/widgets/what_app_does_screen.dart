import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/navigation/main_navigation.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';

// ============================================================
// DATA MODEL
// ============================================================

class _FeatureData {
  final String title;
  final String description;
  final IconData icon;
  final Color bgColor;
  final Color iconBgColor;
  final Color iconColor;

  _FeatureData({
    required this.title,
    required this.description,
    required this.icon,
    required this.bgColor,
    required this.iconBgColor,
    required this.iconColor,
  });
}

// ============================================================
// MAIN SCREEN
// ============================================================

class WhatAppDoesScreen extends StatelessWidget {
  const WhatAppDoesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.surface,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    // Exact data from the screenshot
    final features = [
      _FeatureData(
        title: 'Trauma-Informed\nGuidance',
        description:
            'Access evidence-based resources and best practices quickly.',
        icon: Icons.menu_book_outlined,
        bgColor: AppColors.primary, // Light Mint
        iconBgColor: AppColors.primary,
        iconColor: AppColors.primary,
      ),
      _FeatureData(
        title: 'Real-World Case\nVignettes',
        description:
            'Learn from practical examples to strengthen your practice.',
        icon: Icons.feed_outlined,
        bgColor: AppColors.primary, // Light Peach
        iconBgColor: AppColors.primary,
        iconColor: AppColors.primary,
      ),
      _FeatureData(
        title: 'Crisis Response\nSupport',
        description:
            'Use IM-CAT-aligned tools to improve assessment, safety and response.',
        icon: Icons.verified_user_outlined,
        bgColor: AppColors.primary, // Light Purple
        iconBgColor: AppColors.primary,
        iconColor: AppColors.primary,
      ),
      _FeatureData(
        title: 'Harm Reduction\n& Motivational Interviewing',
        description: 'Apply proven strategies to support client-centered care.',
        icon: Icons.groups_outlined,
        bgColor: AppColors.primary, // Light Blue
        iconBgColor: AppColors.primary,
        iconColor: AppColors.primary,
      ),
      _FeatureData(
        title: 'Documentation\n& Compliance',
        description:
            'Enhance workflows, improve documentation and stay aligned with standards.',
        icon: Icons.description_outlined,
        bgColor: AppColors.primary, // Light Yellow
        iconBgColor: AppColors.primary,
        iconColor: AppColors.primary,
      ),
      _FeatureData(
        title: 'Staff Training &\nQuality Assurance',
        description:
            'Build consistency across your team and improve overall service quality.',
        icon: Icons.bar_chart_rounded,
        bgColor: AppColors.primary, // Light Mint
        iconBgColor: AppColors.primary,
        iconColor: AppColors.primary,
      ),
    ];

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
        title: Text(
          'What This App Does For You',
          style: AppTypography.style(size: 14),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroBanner(),
              SizedBox(height: 16),

              // Intro Info Card
              _buildIntroCard(),
              SizedBox(height: 16),

              // Features 2x3 Grid
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: features.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  // Compact height matching screenshot proportions
                  childAspectRatio: 1.09,
                ),
                itemBuilder: (context, index) {
                  return _buildFeatureCard(context, features[index]);
                },
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),

      // Main Bottom Navigation (More = index 4)
    );
  }

  // =====================================================
  // NAVIGATION LOGIC
  // =====================================================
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
    return Container(
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: 160,
            child: ShaderMask(
              shaderCallback: (rect) {
                return LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.transparent,
                    AppColors.textPrimary,
                    AppColors.textPrimary,
                  ],
                  stops: [0.0, 0.3, 1.0],
                ).createShader(rect);
              },
              blendMode: BlendMode.dstIn,
              child: Image.network(
                'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=600&q=80',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (_, __, ___) =>
                    Container(color: Colors.transparent),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 20),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What This\nApp Does For You',
                    style: AppTypography.style(
                      color: AppColors.primary,
                      fontSize: 26,
                    ).copyWith(height: 1.15, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 12),
                  Container(width: 30, height: 3, color: AppColors.primary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // INTRO CARD
  // =====================================================
  Widget _buildIntroCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(color: AppColors.primary, width: 1.5),
              ),
            ),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.eco_outlined,
                color: AppColors.primary,
                size: 24,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Grounded in MBG\'s trauma-informed and recovery-oriented approach, this app offers practical tools and resources to promote compassionate, collaborative, and equitable care across behavioral health settings.',
              style: AppTypography.bodyMedium(
                fontSize: 12,
                color: AppColors.textSecondary,
              ).copyWith(height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // FEATURE CARD (UPDATED LAYOUT)
  // =====================================================
  Widget _buildFeatureCard(BuildContext context, _FeatureData feature) {
    return Container(
      decoration: BoxDecoration(
        color: feature.bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${feature.title.replaceAll('\n', ' ')} coming soon',
                ),
                backgroundColor: AppColors.primary,
              ),
            );
          },
          child: Padding(
            padding: EdgeInsets.all(12), // Compact padding
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Top Section: Icon + Title side-by-side
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: feature.iconBgColor,
                        shape: BoxShape.circle, // Circular icon container
                      ),
                      child: Icon(
                        feature.icon,
                        color: feature.iconColor,
                        size: 18,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        feature.title,
                        style: AppTypography.style().copyWith(
                          color: AppColors.primary,
                          fontSize: 13,
                          height: 1.2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10), // Spacing
                // 2. Middle Section: Description
                Expanded(
                  child: Text(
                    feature.description,
                    style: AppTypography.bodyMedium(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ).copyWith(height: 1.4),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                SizedBox(height: 8), // Spacing
                // 3. Bottom Section: Arrow at bottom-right
                Align(
                  alignment: Alignment.bottomRight,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: feature.iconBgColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.chevron_right_rounded,
                      color: feature.iconColor,
                      size: 18,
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
