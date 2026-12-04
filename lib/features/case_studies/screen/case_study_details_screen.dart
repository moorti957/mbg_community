// lib/features/case_studies/screens/case_study_details_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';

class CaseStudyDetailsScreen extends StatefulWidget {
  final String title;
  final String imageUrl;

  const CaseStudyDetailsScreen({
    super.key,
    this.title = 'Meeting John Where He Is',
    this.imageUrl =
        'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=800&q=80',
  });

  @override
  State<CaseStudyDetailsScreen> createState() => _CaseStudyDetailsScreenState();
}

class _CaseStudyDetailsScreenState extends State<CaseStudyDetailsScreen> {
  bool _isBookmarked = false;

  void _toggleBookmark() {
    setState(() => _isBookmarked = !_isBookmarked);
  }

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
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 20, color: AppColors.navy),
          onPressed: () => AppRouter.goBack(context),
        ),
        title: Text(
          'Case Study',
          style: AppTypography.style(
            color: AppColors.navy,
          ).copyWith(fontSize: 15),
        ),
        centerTitle: false,
        titleSpacing: 0,
        actions: [
          IconButton(
            icon: Icon(
              _isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              size: 20,
              color: _isBookmarked ? AppColors.teal : AppColors.navy,
            ),
            onPressed: _toggleBookmark,
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 80),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeroBanner(),
              SizedBox(height: 8),
              _buildClientSummary(),
              SizedBox(height: 8),
              _buildIntroCard(),
              SizedBox(height: 6),
              _buildConversation(
                label: 'SOCIAL WORKER',
                bgColor: AppColors.surfacePurple,
                labelColor: AppColors.accentPurple,
                message:
                    "“Hi John, I'm really glad you're here today. I appreciate you taking the time to talk with me. It sounds like you've been dealing with a lot lately. Can you tell me more about your daily drinking habits and how they've been affecting you?”",
              ),
              SizedBox(height: 6),
              _buildConversation(
                label: 'JOHN',
                bgColor: AppColors.surfaceMint,
                labelColor: AppColors.teal,
                message:
                    "“Well, I drink a lot. It's pretty much every day. I know it's not good for me, but it helps me cope with everything that's going on.”",
              ),
              SizedBox(height: 6),
              _buildConversation(
                label: 'SOCIAL WORKER',
                bgColor: AppColors.surfacePurple,
                labelColor: AppColors.accentPurple,
                message:
                    "“It sounds like alcohol has been a way for you to manage the stress you're facing. What are some of the effects you've noticed from drinking every day?”",
              ),
              SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // HERO BANNER
  // =====================================================
  Widget _buildHeroBanner() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
        child: SizedBox(
          height: 124,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                widget.imageUrl,
                width: double.infinity,
                fit: BoxFit.cover,
                alignment: Alignment(0, -0.35),
                errorBuilder: (context, error, stackTrace) {
                  return Container(color: AppColors.mintLoading);
                },
              ),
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
              Padding(
                padding: EdgeInsets.fromLTRB(15, 14, 15, 14),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.paleMint,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'SUBSTANCE USE SUPPORT',
                          style: AppTypography.style(color: AppColors.teal),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        widget.title.replaceFirst(' Where ', '\nWhere '),
                        style: AppTypography.style(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                        ).copyWith(height: 1.1),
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

  // =====================================================
  // CLIENT SUMMARY
  // =====================================================
  Widget _buildClientSummary() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.clientSummaryBg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: _summaryColumn('Client', ['John, 45', 'Veteran']),
            ),
            SizedBox(width: 8),
            Expanded(
              flex: 4,
              child: _summaryColumn('Situation', [
                'Experiencing',
                'homelessness',
              ]),
            ),
            SizedBox(width: 8),
            Expanded(
              flex: 4,
              child: _summaryColumn('Focus', ['Daily alcohol use']),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryColumn(String label, List<String> values) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppTypography.style().copyWith(fontSize: 14)),
        SizedBox(height: 3),
        ...values.map(
          (v) => Padding(
            padding: EdgeInsets.only(bottom: 1),
            child: Text(v, style: AppTypography.style().copyWith(fontSize: 12)),
          ),
        ),
      ],
    );
  }

  // =====================================================
  // INTRO CARD
  // =====================================================
  Widget _buildIntroCard() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.loginInputBorder, width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColors.textPrimaryOverlayFaint,
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Text(
          'In a quiet, comfortable room, John—a 45-year-old homeless veteran—sits across from a social worker. The air is gentle, and the conversation is open. Today, the topic is John’s daily drinking, but the approach is different: it’s not about judgment or ultimatums, but about understanding and harm reduction.',
          style: AppTypography.style().copyWith(fontSize: 13, height: 1.55),
        ),
      ),
    );
  }

  // =====================================================
  // CONVERSATION CARD
  // =====================================================
  Widget _buildConversation({
    required String label,
    required Color bgColor,
    required Color labelColor,
    required String message,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTypography.style(
                color: labelColor,
              ).copyWith(fontSize: 13),
            ),
            SizedBox(height: 5),
            Text(
              message,
              style: AppTypography.style(
                color: AppColors.navy,
              ).copyWith(fontSize: 12, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
