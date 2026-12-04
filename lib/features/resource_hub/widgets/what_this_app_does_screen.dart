import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/navigation/main_navigation.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';

class WhatThisAppDoesScreen extends StatelessWidget {
  const WhatThisAppDoesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.surface,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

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
          'What This App Helps You Do',
          style: AppTypography.style(size: 14), // Reusing existing appbar style
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.bookmark_border_rounded,
              size: 22,
              color: AppColors.textPrimary,
            ),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Bookmark feature coming soon'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
          ),
          SizedBox(width: 8),
        ],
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
              Text(
                'The MBG App gives clinicians, supervisors, and program leaders immediate access to practical tools grounded in best practice frameworks. With the app, your team can:',
                style: AppTypography.bodyMedium(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ).copyWith(height: 1.5),
              ),
              SizedBox(height: 16),

              // Guidance Cards
              _GuidanceCard(
                text:
                    'Strengthen day-to-day decision-making with trauma-informed, person-centered guidance',
              ),
              _GuidanceCard(
                text:
                    'Apply evidence-based strategies such as Harm Reduction, Motivational Interviewing, and IM-CAT crisis response',
              ),
              _GuidanceCard(
                text:
                    'Improve documentation, workflows, and interdisciplinary communication',
              ),
              _GuidanceCard(
                text:
                    'Support clinical consistency across staff—even in mobile, crisis, or high-pressure environments',
              ),
              _GuidanceCard(
                text: 'Enhance quality assurance and regulatory compliance',
              ),

              SizedBox(height: 24),

              // Core Features Header
              Text(
                'Core Features',
                style: AppTypography.style(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                ).copyWith(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Container(
                width: 40,
                height: 3,
                color: AppColors.primary, // Turquoise accent
              ),
              SizedBox(height: 16),

              // Core Features Grid
              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.25,
                children: [
                  _FeatureCard(
                    title: 'Program Development Tools',
                    description:
                        'Guidance for building or refining protocols and workflows rooted in evidence-based care.',
                    bgColor: AppColors.mint,
                    onTap: () {},
                  ),
                  _FeatureCard(
                    title: 'Clinical Oversight Support',
                    description:
                        'Tools that reinforce ethical, person-centered, and compliant clinical practice.',
                    bgColor: AppColors.surfacePurple,
                    onTap: () {},
                  ),
                  _FeatureCard(
                    title: 'Staff Training Modules',
                    description:
                        'Short, focused learning tools to strengthen staff skill and confidence.',
                    bgColor: AppColors.surfaceBlue,
                    onTap: () {},
                  ),
                  _FeatureCard(
                    title: 'Quality Assurance & Compliance Tools',
                    description:
                        'Support for meeting and exceeding regulatory, funder, and accreditation standards.',
                    bgColor: AppColors.surfacePeach,
                    onTap: () {},
                  ),
                ],
              ),
              SizedBox(height: 24), // Bottom padding for scroll
            ],
          ),
        ),
      ),

      // Reusing the Main Bottom Navigation (More = index 4)
    );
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

  Widget _buildHeroBanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        height: 140,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background Image
            Image.network(
              'https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&w=800&q=80',
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
            ),
            // Dark Gradient Overlay for text readability
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.textPrimaryOverlayStrong,
                    AppColors.textPrimaryOverlayMedium,
                    Colors.transparent,
                  ],
                  stops: [0.0, 0.6, 1.0],
                ),
              ),
            ),
            // Text Content
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'What This App\nHelps You Do',
                      style: AppTypography.style(
                        color: AppColors.surface,
                        fontSize: 22,
                      ).copyWith(height: 1.1),
                    ),
                    SizedBox(height: 8),
                    Container(
                      width: 30,
                      height: 2.5,
                      color: AppColors.primary, // Turquoise accent line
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

// =====================================================
// REUSABLE GUIDANCE CARD WIDGET
// =====================================================
class _GuidanceCard extends StatelessWidget {
  final String text;

  const _GuidanceCard({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.primary, // Very light blue background
        borderRadius: BorderRadius.circular(8),
        border: Border(
          left: BorderSide(
            color: AppColors.primary, // Turquoise accent border
            width: 3.0,
          ),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            // Action for guidance card
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    text,
                    style: AppTypography.bodyMedium(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ).copyWith(height: 1.4),
                  ),
                ),
                SizedBox(width: 8),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================
// REUSABLE FEATURE CARD WIDGET
// =====================================================
class _FeatureCard extends StatelessWidget {
  final String title;
  final String description;
  final Color bgColor;
  final VoidCallback onTap;

  const _FeatureCard({
    required this.title,
    required this.description,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(10),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: AppTypography.style().copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 13,
                        height: 1.2,
                      ),
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.primary,
                  ),
                ],
              ),
              SizedBox(height: 6),
              Expanded(
                child: Text(
                  description,
                  style: AppTypography.bodyMedium(
                    fontSize: 10,
                    color: AppColors.textSecondary,
                  ).copyWith(height: 1.4),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
