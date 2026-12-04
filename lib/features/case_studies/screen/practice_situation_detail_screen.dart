// lib/features/case_study/practice_situation_detail_screen.dart
//
// Practice Situation detail — matches the reference design (320 x 609 px):
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Shared MbgHeroBanner (same banner as every screen) + bookmark
//     (save) button top-right
//   • Section cards (light mint): Client Profile, Challenge,
//     Response options (radio list), Action, Documentation Example
//   • Teal "Key Learning Points" banner with bullet list
//
// Fonts: DM Sans (all sans text) + DM Serif Display (titles), via
// google_fonts. pubspec.yaml:   google_fonts: ^6.2.1
//
// Spacing: the whole screen sits inside `_Ref.screenH` / `_Ref.screenTop` /
// `_Ref.screenBottom` padding, so no box touches the phone's edges.
// All font sizes are scaled by `fontScale` (+4%).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 320` converts them to logical px.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';
// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 320;

  // Bottom gap (left/right/top padding comes from MbgAppHeader)
  static double screenBottom = 24;

  // Extra padding for hero + cards (screen padding is above)
  static double outer = 0;

  // Hero → shared MbgHeroBanner (height/radius/overlay wahan fixed hain)

  // Section cards
  static double gap = 10;
  static double cardRadius = 10;
  static double cardPadH = 8;
  static double cardPadV = 7;
  static double pillHPad = 7;
  static double pillVPad = 2;
  static double pillRadius = 7;
  static double headingFont = 11;
  static double headingToText = 4;
  static double bodyFont = 9.1;
  static double bodyLine = 1.35;
  static double textPadL = 7; // body text indent under a pill

  // Profile card
  static double profileImgW = 84;
  static double profileImgH = 51;
  static double profileImgRadius = 6;
  static double profileDividerH = 40;
  static double profileHeading = 9.8;

  // Response options
  static double optionH = 22;
  static double optionGap = 3;
  static double optionRadius = 6;
  static double radio = 12;
  static double radioLeft = 10;
  static double radioToText = 10;
  static double optionFont = 9;

  // Left accent bar (Action / Documentation)
  static double barW = 3;
  static double barLeft = 7;
  static double barToText = 9;
  static double docFont = 8.6;

  // Key learning points
  static double keyH = 70;
  static double keyRadius = 11;
  static double keyPadL = 13;
  static double keyTitleW = 72;
  static double keyTitle = 12.6;
  static double keyDividerH = 46;
  static double keyDividerToList = 14;
  static double dot = 5;
  static double dotToText = 8;
  static double keyFont = 8.6;
  static double keyRowGap = 7;
}

// Images — put in assets/images/practice/ (folder listed in pubspec.yaml).
class _Img {
  static const String hero = 'assets/images/practice/john_hero.jpg';

  static const String profile = 'assets/images/practice/john_profile.jpg';
}

TextStyle _sans(
    double size, {
      FontWeight w = FontWeight.w400,
      Color? c,
      double h = 1.25,
      FontStyle s = FontStyle.normal,
    }) => AppTypography.style(
  fontSize: size,
  fontWeight: w,
  color: c,
  height: h,
  fontStyle: s,
);

// ---------------------------------------------------------------------------
// Content
// ---------------------------------------------------------------------------

final List<String> _options = [
  'Understand what role alcohol plays in John’s daily life.',
  'Explore the effects of drinking without judgment.',
  'Discuss safer choices and practical support.',
];

final List<String> _keyPoints = [
  'Approach substance use without judgment.',
  'Understand the underlying reasons for drinking.',
  'Focus on realistic, person-centered harm reduction.',
];
// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class PracticeSituationDetailScreen extends StatefulWidget {
  final String title;

  const PracticeSituationDetailScreen({super.key, required this.title});

  @override
  State<PracticeSituationDetailScreen> createState() =>
      _PracticeSituationDetailScreenState();
}

class _PracticeSituationDetailScreenState
    extends State<PracticeSituationDetailScreen> {
  int _selected = 0;
  bool _saved = false;

  // TODO: wire these to AppRouter.
  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  // ---------- HERO (shared banner) + bookmark (save) button ----------
  // Pehle tag pill + title tha. Standard banner mein title + description
  // hote hain, isliye tag ka text ab description wali line mein hai.
  Widget _hero(double u) {
    return MbgHeroBanner(
      image: _Img.hero,
      title: 'Managing Anxiety in Clinical Practice',
      // Title pehle se 2 lines ka hai, isliye 2 lines allow.
      titleMaxLines: 2,
      description: 'SUBSTANCE USE SUPPORT',
      trailing: Tooltip(
        message: _saved ? 'Remove from saved' : 'Save',
        child: Material(
          color: AppColors.surface.withValues(alpha: 0.22),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10 * u),
            side: BorderSide(
              color: AppColors.surface.withValues(alpha: 0.5),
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
    final gap = SizedBox(height: _Ref.gap * u);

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
                  onBell: () => _snack('Notifications'),
                  onProfile: () => _snack('Profile'),
                ),
                SizedBox(height: 14 * MbgAppHeader.scale(context)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: _Ref.outer * u),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _hero(u),
                      // Banner ke baad same gap jo baaki screens par hai.
                      SizedBox(height: 16 * MbgHeroBanner.scale(context)),
                      _ProfileCard(u: u),
                      gap,
                      _SectionCard(
                        u: u,
                        children: [
                          _HeadingPill(
                            u: u,
                            text: 'Challenge: What’s happening now',
                          ),
                          SizedBox(height: _Ref.headingToText * u),
                          Text(
                            'John drinks almost every day and uses alcohol to '
                                'cope with the stress of his circumstances. He '
                                'recognizes that drinking may be affecting his '
                                'well-being.',
                            style: _sans(
                              _Ref.bodyFont * u,
                              w: FontWeight.w500,
                              c: AppColors.textPrimary,
                              h: _Ref.bodyLine,
                            ),
                          ),
                        ],
                      ),
                      gap,
                      _SectionCard(
                        u: u,
                        children: [
                          _HeadingPill(
                            u: u,
                            text: 'What do you do: Response options',
                          ),
                          SizedBox(height: 5 * u),
                          for (var i = 0; i < _options.length; i++) ...[
                            if (i > 0) SizedBox(height: _Ref.optionGap * u),
                            _OptionRow(
                              u: u,
                              text: _options[i],
                              selected: i == _selected,
                              onTap: () => setState(() => _selected = i),
                            ),
                          ],
                          SizedBox(height: 2 * u),
                        ],
                      ),
                      gap,
                      _SectionCard(
                        u: u,
                        children: [
                          _HeadingPill(
                            u: u,
                            text: 'Action: Evidence-Based Example',
                          ),
                          SizedBox(height: 5 * u),
                          _BarText(
                            u: u,
                            child: Text(
                              'Use a harm-reduction and Motivational '
                                  'Interviewing approach. Acknowledge John’s '
                                  'experience, ask open-ended questions, and '
                                  'explore realistic steps toward safer drinking.',
                              style: _sans(
                                _Ref.bodyFont * u,
                                w: FontWeight.w500,
                                c: AppColors.textPrimary,
                                h: _Ref.bodyLine,
                              ),
                            ),
                          ),
                          SizedBox(height: 3 * u),
                        ],
                      ),
                      gap,
                      _SectionCard(
                        u: u,
                        children: [
                          _HeadingPill(u: u, text: 'Documentation Example'),
                          SizedBox(height: 6 * u),
                          _BarText(
                            u: u,
                            child: Text(
                              '“Met with John (45) to discuss his alcohol use, '
                                  'reasons for drinking, concerns about its impact, '
                                  'and harm-reduction options. Provided education '
                                  'on safer use and shared housing and veteran '
                                  'support resources. Plan for follow-up was '
                                  'agreed upon.”',
                              style: _sans(
                                _Ref.docFont * u,
                                w: FontWeight.w500,
                                c: AppColors.textPrimary,
                                h: 1.38,
                                s: FontStyle.italic,
                              ),
                            ),
                          ),
                          SizedBox(height: 4 * u),
                        ],
                      ),
                      gap,
                      _KeyLearning(u: u),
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
// Section building blocks
// ---------------------------------------------------------------------------
BoxDecoration _cardDecoration(double u) => BoxDecoration(
  borderRadius: BorderRadius.circular(_Ref.cardRadius * u),
  gradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.white,
      AppColors.white,
    ],
  ),
  border: Border.all(
    color: AppColors.borderLight,
    width: 1 * u,
  ),
);

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.u, required this.children});

  final double u;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _cardDecoration(u),
      padding: EdgeInsets.symmetric(
        horizontal: _Ref.cardPadH * u,
        vertical: _Ref.cardPadV * u,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Body text sits a little inside the pill's text start.
          for (final child in children)
            child is _HeadingPill || child is SizedBox || child is _OptionRow
                ? child
                : Padding(
              padding: EdgeInsets.only(left: _textIndent(child) * u),
              child: child,
            ),
        ],
      ),
    );
  }

  double _textIndent(Widget child) => child is _BarText ? 0 : _Ref.textPadL - 2;
}

class _HeadingPill extends StatelessWidget {
  const _HeadingPill({required this.u, required this.text, this.font});

  final double u;
  final String text;
  final double? font;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: _Ref.pillHPad * u,
          vertical: _Ref.pillVPad * u,
        ),
        decoration: BoxDecoration(
          color: AppColors.pill,
          borderRadius: BorderRadius.circular(_Ref.pillRadius * u),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            text,
            maxLines: 1,
            style: _sans(
              (font ?? _Ref.headingFont) * u,
              w: FontWeight.w700,
              c: AppColors.primary,
              h: 1.25,
            ).copyWith(letterSpacing: -0.2 * u),
          ),
        ),
      ),
    );
  }
}

class _BarText extends StatelessWidget {
  const _BarText({required this.u, required this.child});

  final double u;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(width: _Ref.barLeft * u),
          Container(
            width: _Ref.barW * u,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(_Ref.barW * u),
            ),
          ),
          SizedBox(width: _Ref.barToText * u),
          Expanded(child: child),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Profile card
// ---------------------------------------------------------------------------

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: _cardDecoration(u),
      padding: EdgeInsets.all(_Ref.cardPadH * u * 0.75),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(_Ref.profileImgRadius * u),
            child: SizedBox(
              width: _Ref.profileImgW * u,
              height: _Ref.profileImgH * u,
              child: _Photo(asset: _Img.profile, alignment: Alignment(0, -0.3)),
            ),
          ),
          SizedBox(width: 7 * u),
          Container(
            width: 1.2 * u,
            height: _Ref.profileDividerH * u,
            color: AppColors.primary.withOpacity(0.55),
          ),
          SizedBox(width: 5 * u),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeadingPill(
                  u: u,
                  text: 'Situation: Client Profile',
                  font: _Ref.profileHeading,
                ),
                SizedBox(height: 4 * u),
                Padding(
                  padding: EdgeInsets.only(left: _Ref.pillHPad * u),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'John, 45, homeless veteran, experiencing\n'
                          'homelessness with daily alcohol use.',
                      softWrap: false,
                      style: _sans(
                        _Ref.bodyFont * u,
                        w: FontWeight.w500,
                        c: AppColors.textPrimary,
                        h: _Ref.bodyLine,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Response option row
// ---------------------------------------------------------------------------

class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.u,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  final double u;
  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.optionRadius * u);
    final r = _Ref.radio * u;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: _Ref.optionH * u,
          decoration: BoxDecoration(
            borderRadius: radius,
            color: selected
                ? AppColors.surface
                : AppColors.white,
            border: Border.all(
              color: selected
                  ? AppColors.primary
                  : AppColors.borderLight,
              width: selected ? 1.3 * u : 1.0 * u,
            ),
          ),
          child: Row(
            children: [
              SizedBox(width: _Ref.radioLeft * u),

              Container(
                width: r,
                height: r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.white,
                  border: Border.all(
                    color: selected
                        ? AppColors.primary
                        : AppColors.borderLight,
                    width: 1.3 * u,
                  ),
                ),
                alignment: Alignment.center,
                child: selected
                    ? Container(
                  width: r * 0.55,
                  height: r * 0.55,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                )
                    : null,
              ),

              SizedBox(width: _Ref.radioToText * u),

              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    text,
                    maxLines: 1,
                    style: _sans(
                      _Ref.optionFont * u,
                      w: FontWeight.w500,
                      c: AppColors.primary,
                      h: 1.0,
                    ),
                  ),
                ),
              ),

              SizedBox(width: 8 * u),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Key Learning Points
// ---------------------------------------------------------------------------

class _KeyLearning extends StatelessWidget {
  const _KeyLearning({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _Ref.keyH * u,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(
          _Ref.keyRadius * u,
        ),
      ),
      child: Row(
        children: [
          SizedBox(width: _Ref.keyPadL * u),

          SizedBox(
            width: _Ref.keyTitleW * u,
            child: Text(
              'Key\nLearning\nPoints',
              style: _sans(
                _Ref.keyTitle * u,
                w: FontWeight.w700,
                c: AppColors.surface,
                h: 1.12,
              ).copyWith(
                letterSpacing: -0.2 * u,
              ),
            ),
          ),

          Container(
            width: 1,
            height: _Ref.keyDividerH * u,
            color: AppColors.surface.withValues(alpha: 0.55),
          ),

          SizedBox(width: _Ref.keyDividerToList * u),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < _keyPoints.length; i++) ...[
                  if (i > 0)
                    SizedBox(height: _Ref.keyRowGap * u),

                  Row(
                    children: [
                      Container(
                        width: _Ref.dot * u,
                        height: _Ref.dot * u,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          shape: BoxShape.circle,
                        ),
                      ),

                      SizedBox(width: _Ref.dotToText * u),

                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            _keyPoints[i],
                            maxLines: 1,
                            style: _sans(
                              _Ref.keyFont * u,
                              w: FontWeight.w500,
                              c: AppColors.surface,
                              h: 1.0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          SizedBox(width: 6 * u),
        ],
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
          color: AppColors.primary.withOpacity(0.5),
          size: 22,
        ),
      ),
    );
  }
}