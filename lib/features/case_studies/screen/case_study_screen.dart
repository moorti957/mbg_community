// lib/features/case_study/case_study_screen.dart
//
// Case Study: Practice Situations — matches the reference design
// (316 x 597 px screenshot):
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Shared MbgHeroBanner (same banner as every screen)
//   • "Explore Case Study Categories" section title
//   • 2-column category cards (photo top, title, text, mint arrow)
//   • Full-width "Safety Concerns" card (photo left)
//
// Fonts: Inter Tight (all sans text) + Playfair Display (hero title), via
// google_fonts. Add to pubspec.yaml:   google_fonts: ^6.2.1
//
// Spacing: the whole screen sits inside `_Ref.screenH` / `_Ref.screenTop` /
// `_Ref.screenBottom` padding, so no box touches the phone's edges.
// All font sizes are scaled by `fontScale` (+4%).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 316` converts them to logical px.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/case_studies/screen/practice_situations_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 316;

  // Bottom gap (left/right/top padding comes from MbgAppHeader)
  static double screenBottom = 24;

  // Hero → shared MbgHeroBanner (height/radius/overlay wahan fixed hain)
  static double hPad = 0; // inner padding (screen padding is above)

  // Section title
  static double sectionH = 25;
  static double sectionPadL = 10;
  static double sectionFont = 13;
  static double sectionToCards = 10;

  // Grid cards
  static double gridPadL = 0;
  static double gridPadR = 0;
  static double colGap = 10;
  static double rowGap = 10;
  static double cardRadius = 9;
  static double cardPadL = 10;
  static double cardPadT = 7;
  static double cardPadR = 6;
  static double cardPadB = 7;
  // Real rendered sizes now (no FittedBox shrinking) — tweak freely.
  static double cardTitle = 12.5;
  static double titleToText = 4;
  static double cardText = 9.8;
  static double textToArrow = 10;
  static double arrowCircle = 18;
  static double arrowIcon = 12;
  static double pillFont = 9.5;

  // Full-width card
  static double wideH = 85;
  static double wideImgFraction = 0.36; // photo width, of card width
  static double wideTextLeft = 10;
}

// Images — put these files in assets/images/case_study/ and add the folder
// to pubspec.yaml. Until they exist a soft placeholder is shown.
class _Img {
  static const String hero = 'assets/images/case_study/hero.jpg';
  static const String crisis = 'assets/images/case_study/crisis_response.jpg';
  static const String substance = 'assets/images/case_study/substance_use.jpg';
  static const String housing = 'assets/images/case_study/housing.jpg';
  static const String engagement =
      'assets/images/case_study/client_engagement.jpg';
  static const String mentalHealth =
      'assets/images/case_study/mental_health.jpg';
  static const String documentation =
      'assets/images/case_study/documentation.jpg';
  static const String safety = 'assets/images/case_study/safety.jpg';
}

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

class _Category {
  _Category(this.image, this.title, this.text);

  final String image;
  final String title;
  final String text;
}

class _Row {
  _Row(this.left, this.right, {required this.imgH});

  final _Category left;
  final _Category right;
  final double imgH; // ref px; row height now grows with the text
}

// No manual "\n" in the text any more — it wraps naturally to the card width,
// so a bigger font never gets squeezed.
final List<_Row> _rows = [
  _Row(
    _Category(
      _Img.crisis,
      'Crisis Response',
      'Immediate crisis support and stabilization.',
    ),
    _Category(
      _Img.substance,
      'Substance Use',
      'Assessment, harm reduction, and recovery support.',
    ),
    imgH: 57,
  ),
  _Row(
    _Category(
      _Img.housing,
      'Housing & Homelessness',
      'Housing support, resources, and coordination.',
    ),
    _Category(
      _Img.engagement,
      'Client Engagement',
      'Building trust and encouraging engagement.',
    ),
    imgH: 49,
  ),
  _Row(
    _Category(
      _Img.mentalHealth,
      'Mental Health Symptoms',
      'Identifying needs, planning support, and referrals.',
    ),
    _Category(
      _Img.documentation,
      'Documentation Examples',
      'Clear, professional documentation from real scenarios.',
    ),
    imgH: 46,
  ),
];

final _Category _wide = _Category(
  _Img.safety,
  'Safety Concerns',
  'Risk identification, safety, and protocol compliance.',
);

// ---------------------------------------------------------------------------
// Text styles
// ---------------------------------------------------------------------------

TextStyle _sans(
    double size, {
      FontWeight w = FontWeight.w400,
      Color? c,
      double h = 1.25,
    }) => AppTypography.style(fontSize: size, fontWeight: w, color: c, height: h);

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class CaseStudyScreen extends StatelessWidget {
  const CaseStudyScreen({super.key});

  // TODO: wire these to AppRouter.
  void _open(BuildContext context, String name) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PracticeSituationsScreen(categoryTitle: name.replaceAll('\n', ' ')),
      ),
    );
  }

  // TODO: wire these to AppRouter.
  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.18).toDouble();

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
            // Same page padding as every other screen, so the shared
            // header sits in exactly the same place.
            padding: MbgAppHeader.pagePadding(
              context,
              bottom: _Ref.screenBottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MbgAppHeader(
                  title: '',
                  onBell: () => _snack(context, 'Notifications'),
                  onProfile: () => _snack(context, 'Profile'),
                ),
                SizedBox(height: 14 * MbgAppHeader.scale(context)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: _Ref.hPad * u),
                  // ---------- HERO (shared banner) ----------
                  child: MbgHeroBanner(
                    image: _Img.hero,
                    title: 'Practice Situations',
                    description:
                    'Real-world case studies to build skills, apply best '
                        'practices, and improve client outcomes.',
                  ),
                ),
                // Banner ke baad same gap jo baaki screens par hai.
                SizedBox(height: 13 * MbgHeroBanner.scale(context)),

                SizedBox(height: _Ref.sectionToCards * u),
                Padding(
                  padding: EdgeInsets.only(
                    left: _Ref.gridPadL * u,
                    right: _Ref.gridPadR * u,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final row in _rows) ...[
                        // Both cards in a row take the taller card's height.
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: _GridCard(
                                  u: u,
                                  data: row.left,
                                  imgH: row.imgH,
                                  onTap: () => _open(context, row.left.title),
                                ),
                              ),
                              SizedBox(width: _Ref.colGap * u),
                              Expanded(
                                child: _GridCard(
                                  u: u,
                                  data: row.right,
                                  imgH: row.imgH,
                                  onTap: () => _open(context, row.right.title),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: _Ref.rowGap * u),
                      ],
                      _WideCard(
                        u: u,
                        data: _wide,
                        onTap: () => _open(context, _wide.title),
                      ),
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
// Cards
// ---------------------------------------------------------------------------

BoxDecoration _cardDecoration(double u) => BoxDecoration(
  borderRadius: BorderRadius.circular(_Ref.cardRadius * u),
  border: Border.all(color: AppColors.borderLight, width: 0.9),
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.white, AppColors.white],
  ),
  boxShadow: [
    BoxShadow(
      color: AppColors.primary.withValues(alpha: 0.06),
      blurRadius: 6 * u,
      offset: Offset(0, 2 * u),
    ),
  ],
);

/// "Learn More" pill – arrow first, then text (same as Home / Field Notes).
class _LearnMorePill extends StatelessWidget {
  const _LearnMorePill({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(3 * u, 3 * u, 10 * u, 3 * u),
      decoration: BoxDecoration(
        color: AppColors.chipBackground,
        borderRadius: BorderRadius.circular(30 * u),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: _Ref.arrowCircle * u,
            height: _Ref.arrowCircle * u,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              color: AppColors.surface,
              size: _Ref.arrowIcon * u,
            ),
          ),
          SizedBox(width: 6 * u),
          Text(
            'Learn More',
            style: AppTypography.style(
              fontSize: _Ref.pillFont * u,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _CardText extends StatelessWidget {
  const _CardText({required this.u, required this.data});

  final double u;
  final _Category data;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          data.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: _sans(
            _Ref.cardTitle * u,
            w: FontWeight.w700,
            c: AppColors.textPrimary,
            h: 1.2,
          ),
        ),
        SizedBox(height: _Ref.titleToText * u),
        Text(
          data.text,
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
          style: _sans(
            _Ref.cardText * u,
            c: AppColors.textBody,
            h: 1.4,
          ),
        ),
      ],
    );
  }
}

class _GridCard extends StatelessWidget {
  const _GridCard({
    required this.u,
    required this.data,
    required this.imgH,
    required this.onTap,
  });

  final double u;
  final _Category data;
  final double imgH;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    return DecoratedBox(
      decoration: _cardDecoration(u),
      child: ClipRRect(
        borderRadius: radius,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: imgH * u,
                  child: _Photo(asset: data.image),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      _Ref.cardPadL * u,
                      _Ref.cardPadT * u,
                      _Ref.cardPadR * u,
                      _Ref.cardPadB * u,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Text uses the full card width and wraps.
                        _CardText(u: u, data: data),
                        SizedBox(height: _Ref.textToArrow * u),
                        Spacer(),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: _LearnMorePill(u: u),
                        ),
                      ],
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

class _WideCard extends StatelessWidget {
  const _WideCard({required this.u, required this.data, required this.onTap});

  final double u;
  final _Category data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    return DecoratedBox(
      decoration: _cardDecoration(u),
      child: ClipRRect(
        borderRadius: radius,
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            child: LayoutBuilder(
              builder: (context, c) {
                // Photo takes a fixed share of the width, so the text
                // column always has enough room (no letter-by-letter wrap).
                final imgW = c.maxWidth * _Ref.wideImgFraction;
                return ConstrainedBox(
                  constraints: BoxConstraints(minHeight: _Ref.wideH * u),
                  child: Stack(
                    children: [
                      // Photo fills the left side at whatever height the
                      // text needs.
                      Positioned(
                        left: 0,
                        top: 0,
                        bottom: 0,
                        width: imgW,
                        child: _Photo(
                          asset: data.image,
                          alignment: Alignment(0, -0.2),
                        ),
                      ),
                      // Text on top, Learn More below it (bottom left).
                      Padding(
                        padding: EdgeInsets.fromLTRB(
                          imgW + _Ref.wideTextLeft * u,
                          _Ref.cardPadT * u + 2 * u,
                          _Ref.cardPadR * u + 4 * u,
                          _Ref.cardPadB * u + 2 * u,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _CardText(u: u, data: data),
                            SizedBox(height: _Ref.textToArrow * u),
                            _LearnMorePill(u: u),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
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
    this.placeholder = AppColors.primary,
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
          color: AppColors.primary.withValues(alpha: 0.35),
          size: 22,
        ),
      ),
    );
  }
}