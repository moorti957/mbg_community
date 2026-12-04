// lib/features/app_info/what_this_app_does_screen.dart
//
// "What This App Does for You" — matches the reference design
// (299 x 603 px screenshot):
//   • Header: mint back square, serif teal title, mint bookmark square
//   • Shared MbgHeroBanner (same banner as every screen) + bookmark
//   • 2 x 3 feature cards: photo top, teal bold title, text, and a thin
//     coloured strip at the bottom (mint / light-blue, alternating)
//
// Fonts: DM Sans + DM Serif Display via google_fonts
// (pubspec.yaml:  google_fonts: ^6.2.1).
//
// Spacing: the whole screen sits inside `_Ref.screenH` / `_Ref.screenTop` /
// `_Ref.screenBottom` padding, so no box touches the phone's edges.
// All font sizes are scaled by `fontScale` (+4%).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 299` converts them to logical px.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';
import 'package:mbg_community/features/app_info/app_info_article_screen.dart';
// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 299;

  // Screen padding (gap from the phone edges) + global font scale.
  static double screenH = 14; // left & right
  static double screenTop = 10;
  static double screenBottom = 24;
  // all text +4%

  // Header
  static double headerH = 26;
  static double hPad = 0; // inner padding (screen padding is above)
  static double headerBtn = 24;
  static double headerBtnRadius = 7;
  static double headerIcon = 13;
  static double backToTitle = 7;
  static double headerFont = 14.6;
  static double headerToHero = 12;

  // Hero → shared MbgHeroBanner (height/radius/overlay wahan fixed hain)
  static double outer = 0; // extra padding (screen padding is above)

  // Grid
  static double colGap = 10;
  static double rowGap = 10;
  static double cardRadius = 8;
  static double cardPadL = 11;
  static double cardPadR = 8;
  static double imgToTitle = 8;
  static double cardTitleFont = 12;
  static double titleToText = 4;
  static double cardTextFont = 9;
  static double strip = 4;
}

// Images — put in assets/images/app_info/ (folder listed in pubspec.yaml).
class _Img {
  static const String hero = 'assets/images/app_info/hero.jpg';
  static const String clinical = 'assets/images/app_info/clinical_guidance.jpg';
  static const String scenarios =
      'assets/images/app_info/practice_scenarios.jpg';
  static const String tools = 'assets/images/app_info/practical_tools.jpg';
  static const String training = 'assets/images/app_info/training_learning.jpg';
  static const String consultant = 'assets/images/app_info/ask_consultant.jpg';
  static const String crisis = 'assets/images/app_info/crisis_updates.jpg';
}

TextStyle _sans(
    double size, {
      FontWeight w = FontWeight.w400,
      Color? c,
      double h = 1.25,
    }) => AppTypography.style(fontSize: size, fontWeight: w, color: AppColors.textPrimary, height: h);


// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

class _Feature {
  _Feature(this.image, this.title, this.text, {this.mintStrip = true});

  final String image;
  final String title;
  final String text;
  final bool mintStrip; // bottom strip: mint (true) or light blue (false)
}

class _GridRow {
  _GridRow(this.left, this.right, {required this.height, required this.imgH});

  final _Feature left;
  final _Feature right;
  final double height; // ref px — rows differ slightly, like the reference
  final double imgH;
}

final List<_GridRow> _rows = <_GridRow>[
  _GridRow(
    _Feature(
      _Img.clinical,
      'Clinical Guidance',
      'Evidence-informed\nstrategies you can\nuse right away.',
    ),
    _Feature(
      _Img.scenarios,
      'Practice Scenarios',
      'Realistic situations to build\nyour skills and confidence.',
      mintStrip: false,
    ),
    height: 148,
    imgH: 75,
  ),
  _GridRow(
    _Feature(
      _Img.tools,
      'Practical Tools',
      'Checklists, templates and\nresources for everyday use.',
      mintStrip: false,
    ),
    _Feature(
      _Img.training,
      'Training & Learning',
      'Short, focused content to\ngrow your knowledge and\npractice.',
    ),
    height: 142,
    imgH: 73,
  ),
  _GridRow(
    _Feature(
      _Img.consultant,
      'Ask a Consultant',
      'Get expert input and\npractical advice on\nyour questions.',
    ),
    _Feature(
      _Img.crisis,
      'Crisis Updates',
      'Timely alerts and guidance\nwhen situations change.',
      mintStrip: false,
    ),
    height: 132,
    imgH: 65,
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class WhatThisAppDoesScreen extends StatefulWidget {
  const WhatThisAppDoesScreen({super.key});

  @override
  State<WhatThisAppDoesScreen> createState() => _WhatThisAppDoesScreenState();
}

class _WhatThisAppDoesScreenState extends State<WhatThisAppDoesScreen> {
  bool _saved = false;

  // TODO: wire these to AppRouter.
  void _open(String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(name)));
  }


  void _openFeature(_Feature f) {
    final article = AppInfoArticles.byTitle(f.title);
    if (article == null) {
      _open(f.title);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AppInfoArticleScreen(article: article),
      ),
    );
  }

  // ---------- HERO (shared banner) + glass bookmark button ----------
  Widget _hero(double u) {
    return MbgHeroBanner(
      image: _Img.hero,
      title: 'What This App\nDoes for You',
      // Title pehle se 2 lines ka hai, isliye 2 lines allow.
      titleMaxLines: 2,
      description:
      'Practical tools, guidance and resources to support your daily work.',
      trailing: Tooltip(
        message: _saved ? 'Saved' : 'Save',
        child: Material(
          color: AppColors.surface.withOpacity(0.20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10 * u),
            side: BorderSide(
              color: AppColors.surface.withOpacity(0.45),
              width: 1,
            ),
          ),

        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.45).toDouble();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: ClampingScrollPhysics(),
            // One padding for everything: nothing touches the edges.
            // Same edges as the shared app bar (MbgAppHeader).
            padding: MbgAppHeader.pagePadding(
              context,
              bottom: _Ref.screenBottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ---------- APP BAR (shared, same as every screen) ----------
                // No screen name here – the hero already shows the title.
                MbgAppHeader(
                  title: '',
                  onBack: () => Navigator.of(context).maybePop(),
                  onBell: () => _open('Notifications'),
                  onProfile: () => _open('Profile'),
                ),
                SizedBox(height: _Ref.headerToHero * u),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: _Ref.outer * u),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _hero(u),
                      // Banner ke baad same gap jo baaki screens par hai.
                      SizedBox(height: 16 * MbgHeroBanner.scale(context)),
                      for (var i = 0; i < _rows.length; i++) ...[
                        if (i > 0) SizedBox(height: _Ref.rowGap * u),
                        SizedBox(
                          height: _rows[i].height * u,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: _FeatureCard(
                                  u: u,
                                  data: _rows[i].left,
                                  imgH: _rows[i].imgH,
                                  onTap: () => _openFeature(_rows[i].left),
                                ),
                              ),
                              SizedBox(width: _Ref.colGap * u),
                              Expanded(
                                child: _FeatureCard(
                                  u: u,
                                  data: _rows[i].right,
                                  imgH: _rows[i].imgH,
                                  onTap: () => _openFeature(_rows[i].right),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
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

// Hero → shared MbgHeroBanner (lib/widgets/mbg_hero_banner.dart)

// ---------------------------------------------------------------------------
// Feature card
// ---------------------------------------------------------------------------

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.u,
    required this.data,
    required this.imgH,
    required this.onTap,
  });

  final double u;
  final _Feature data;
  final double imgH;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: AppColors.white.withOpacity(0.05),
            blurRadius: 6 * u,
            offset: Offset(0, 2 * u),
          ),
        ],
      ),
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: AppColors.borderLight, width: 0.8),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: imgH * u,
                child: _Photo(asset: data.image),
              ),
              SizedBox(height: _Ref.imgToTitle * u),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: _Ref.cardPadL * u,
                    right: _Ref.cardPadR * u,
                  ),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.topLeft,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.title,
                            maxLines: 1,
                            softWrap: false,
                            style: _sans(
                              _Ref.cardTitleFont * u,
                              w: FontWeight.w700,
                              c: AppColors.textPrimary,
                              h: 1.1,
                            ).copyWith(letterSpacing: -0.2 * u),
                          ),
                          SizedBox(height: _Ref.titleToText * u),
                          Text(
                            data.text,
                            maxLines: 3,
                            softWrap: false,
                            style: _sans(
                              _Ref.cardTextFont * u,
                              w: FontWeight.w500,
                              c: AppColors.textPrimary,
                              h: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                height: _Ref.strip * u,
                color: data.mintStrip ? AppColors.primary : AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Photo with placeholder
// ---------------------------------------------------------------------------

class _Photo extends StatelessWidget {
  const _Photo({
    required this.asset,
    this.alignment = Alignment.center,
    this.placeholder = AppColors.white,
  });

  final String asset;
  final Alignment alignment;
  final Color placeholder;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      fit: BoxFit.cover,
      alignment: alignment,
      errorBuilder: (_, __, ___) => Container(
        color: placeholder,
        alignment: Alignment.center,
        child: Icon(
          Icons.image_outlined,
          color: AppColors.primary.withOpacity(0.5),
          size: 22,
        ),
      ),
    );
  }
}