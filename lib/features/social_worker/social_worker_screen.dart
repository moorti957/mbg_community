// lib/features/social_worker/social_worker_screen.dart
//
// Social Worker — matches the reference design (310 x 588 px screenshot):
//   • Header: teal menu icon, centered bold title, bell + profile circles
//   • Shared MbgHeroBanner (same banner as every screen) carrying the
//     "Select a Situation" title + description
//   • 4 situation cards: mint icon box, teal divider, title, text,
//     teal gradient arrow circle
//   • Mint "Decision Support Only" notice
//
// Font: Poppins via google_fonts (pubspec.yaml:  google_fonts: ^6.2.1).
//
// Spacing: the whole screen sits inside `_Ref.screenH` / `_Ref.screenTop` /
// `_Ref.screenBottom` padding, so no box touches the phone's edges.
// All font sizes are scaled by `fontScale` (+4%).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 310` converts them to logical px.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/social_worker/immediate_safety_check_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 310;

  // Screen padding (gap from the phone edges) + global font scale.
  static double screenH = 14; // left & right
  static double screenTop = 10;
  static double screenBottom = 24;
  // all text +4%

  // Header
  static double headerH = 26;
  static double menuLeft = 0;
  static double menuIcon = 20;
  static double headerFont = 17;
  static double circle = 27;
  static double circleIcon = 15;
  static double circleGap = 10;
  static double circleRight = 0;
  static double headerToHero = 14;

  // Hero → shared MbgHeroBanner (height/radius/overlay wahan fixed hain)
  static double outer = 0; // extra padding (screen padding is above)

  // Cards
  static double cardMinH = 56;
  static double cardGap = 10;
  static double cardRadius = 10;
  static double cardPadV = 8;
  static double boxLeft = 9;
  static double box = 44;
  static double boxRadius = 8;
  static double boxIcon = 25;
  static double boxToDivider = 10;
  static double dividerH = 35;
  static double dividerToText = 10;
  static double cardTitle = 13;
  static double titleToText = 2;
  static double cardText = 8.7;
  static double arrowCircle = 21;
  static double arrowIcon = 13;
  static double arrowRight = 8;

  // Notice
  static double cardsToNotice = 18;
  static double noticeH = 56;
  static double noticeRadius = 9;
  static double noticeIconLeft = 10;
  static double noticeIcon = 22;
  static double noticeIconToDivider = 10;
  static double noticeDividerH = 38;
  static double noticeDividerToText = 10;
  static double noticeTitle = 12;
  static double noticeText = 8.2;
}

const String _heroAsset = 'assets/images/social_worker/hero.jpg';

TextStyle _font(
    double size, {
      FontWeight w = FontWeight.w400,
      Color? c,
      double h = 1.25,
    }) => AppTypography.style(fontSize: size, fontWeight: w, color: AppColors.textPrimary, height: h);

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

enum _Icon { clipboardX, bottle, warning, grid }

class _Situation {
  _Situation(this.icon, this.title, this.text);

  final _Icon icon;
  final String title;
  final String text;
}

final dynamic _situations = <_Situation>[
  _Situation(
    _Icon.clipboardX,
    'Client Refusing Services',
    'Guidance for when a client declines or is unwilling to engage in services.',
  ),
  _Situation(
    _Icon.bottle,
    'Possible Intoxication',
    'Support for when a client may be under the influence of alcohol or other substances.',
  ),
  _Situation(
    _Icon.warning,
    'Escalating Behavior',
    'Strategies for managing increasing agitation, frustration, or potentially unsafe behavior.',
  ),
  _Situation(
    _Icon.grid,
    'Other Field Challenges',
    'Guidance for other common situations (e.g., crisis, safety concerns, or complex needs).',
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class SocialWorkerScreen extends StatelessWidget {
  const SocialWorkerScreen({super.key});

  // TODO: wire these to AppRouter.
  void _open(BuildContext context, String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(name)));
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
                  onBell: () => _open(context, 'Notifications'),
                  onProfile: () => _open(context, 'Profile'),
                ),
                SizedBox(height: _Ref.headerToHero * u),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: _Ref.outer * u),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ---------- HERO (shared banner) ----------
                      MbgHeroBanner(
                        image: _heroAsset,
                        title: 'Select a Situation',
                        description:
                        'Choose the field challenge you are facing to '
                            'get structured guidance, recommended '
                            'interventions, and next steps.',
                      ),
                      // Banner ke baad same gap jo baaki screens par hai.
                      SizedBox(height: 16 * MbgHeroBanner.scale(context)),
                      for (var i = 0; i < _situations.length; i++) ...[
                        if (i > 0) SizedBox(height: _Ref.cardGap * u),
                        _SituationCard(
                          u: u,
                          data: _situations[i],
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ImmediateSafetyCheckScreen(),
                            ),
                          ),
                        ),
                      ],
                      SizedBox(height: _Ref.cardsToNotice * u),
                      _Notice(u: u),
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

// ---------------------------------------------------------------------------
// Situation card
// ---------------------------------------------------------------------------

class _SituationCard extends StatelessWidget {
  const _SituationCard({
    required this.u,
    required this.data,
    required this.onTap,
  });

  final double u;
  final _Situation data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.06),
            blurRadius: 7 * u,
            offset: Offset(0, 2 * u),
          ),
        ],
      ),
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: AppColors.borderLight, width: 0.9),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: _Ref.cardMinH * u),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: _Ref.cardPadV * u),
              child: Row(
                children: [
                  SizedBox(width: _Ref.boxLeft * u),
                  Container(
                    width: _Ref.box * u,
                    height: _Ref.box * u,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(_Ref.boxRadius * u),
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.primary, AppColors.primary],
                      ),
                    ),
                    child: _SituationIcon(
                      icon: data.icon,
                      size: _Ref.boxIcon * u,
                    ),
                  ),
                  SizedBox(width: _Ref.boxToDivider * u),
                  Container(
                    width: 1.3 * u,
                    height: _Ref.dividerH * u,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: _Ref.dividerToText * u),
                  // Same fixed text size on every card — long text wraps
                  // to the next line instead of shrinking.
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: _font(
                            _Ref.cardTitle * u,
                            w: FontWeight.w700,
                            c: AppColors.primary,
                            h: 1.15,
                          ).copyWith(letterSpacing: -0.3 * u),
                        ),
                        SizedBox(height: _Ref.titleToText * u),
                        Text(
                          data.text,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: _font(
                            _Ref.cardText * u,
                            w: FontWeight.w500,
                            c: AppColors.primary,
                            h: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 6 * u),
                  Container(
                    width: _Ref.arrowCircle * u,
                    height: _Ref.arrowCircle * u,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [AppColors.primary, AppColors.primary],
                      ),
                    ),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: AppColors.surface,
                      size: _Ref.arrowIcon * u,
                    ),
                  ),
                  SizedBox(width: _Ref.arrowRight * u),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Notice
// ---------------------------------------------------------------------------

class _Notice extends StatelessWidget {
  const _Notice({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: _Ref.noticeH * u),
      padding: EdgeInsets.symmetric(vertical: 6 * u),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(_Ref.noticeRadius * u),
      ),
      child: Row(
        children: [
          SizedBox(width: _Ref.noticeIconLeft * u),
          Icon(
            Icons.info_outline_rounded,
            color: AppColors.white,
            size: _Ref.noticeIcon * u,
          ),
          SizedBox(width: _Ref.noticeIconToDivider * u),
          Container(
            width: 1.2 * u,
            height: _Ref.noticeDividerH * u,
            color: AppColors.white.withOpacity(0.7),
          ),
          SizedBox(width: _Ref.noticeDividerToText * u),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Decision Support Only',
                  style: TextStyle(
                    fontSize:  _Ref.noticeTitle * u,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                    height: 1.15,
                  ).copyWith(letterSpacing: -0.2 * u),
                ),
                SizedBox(height: 2 * u),
                Text(
                  'This guidance is a decision support tool. It does not '
                      'replace clinical judgment, supervision, agency policy, '
                      'emergency procedures, or mandated reporting requirements.',
                  style: TextStyle(
                    fontSize:  _Ref.noticeText * u,
                    fontWeight: FontWeight.w500,
                    color: AppColors.white,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10 * u),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Icons (custom-painted where Material has no exact match)
// ---------------------------------------------------------------------------

class _SituationIcon extends StatelessWidget {
  const _SituationIcon({required this.icon, required this.size});

  final _Icon icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (icon == _Icon.warning) {
      return Icon(
        Icons.warning_amber_rounded,
        color: AppColors.white,
        size: size * 1.1,
      );
    }
    return CustomPaint(size: Size.square(size), painter: _IconPainter(icon));
  }
}

class _IconPainter extends CustomPainter {
  _IconPainter(this.icon);

  final _Icon icon;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final p = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.075
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    switch (icon) {
      case _Icon.clipboardX:
      // Board
        canvas.drawRRect(
          RRect.fromLTRBR(
            s * 0.16,
            s * 0.14,
            s * 0.84,
            s * 0.96,
            Radius.circular(s * 0.08),
          ),
          p,
        );
        // Clip on top
        canvas.drawRRect(
          RRect.fromLTRBR(
            s * 0.34,
            s * 0.04,
            s * 0.66,
            s * 0.22,
            Radius.circular(s * 0.05),
          ),
          p,
        );
        // X
        canvas.drawLine(
          Offset(s * 0.38, s * 0.46),
          Offset(s * 0.62, s * 0.70),
          p,
        );
        canvas.drawLine(
          Offset(s * 0.62, s * 0.46),
          Offset(s * 0.38, s * 0.70),
          p,
        );
        break;
      case _Icon.bottle:
        final path = Path()
          ..moveTo(s * 0.42, s * 0.04)
          ..lineTo(s * 0.58, s * 0.04)
          ..lineTo(s * 0.58, s * 0.30)
          ..quadraticBezierTo(s * 0.74, s * 0.40, s * 0.74, s * 0.56)
          ..lineTo(s * 0.74, s * 0.90)
          ..quadraticBezierTo(s * 0.74, s * 0.96, s * 0.68, s * 0.96)
          ..lineTo(s * 0.32, s * 0.96)
          ..quadraticBezierTo(s * 0.26, s * 0.96, s * 0.26, s * 0.90)
          ..lineTo(s * 0.26, s * 0.56)
          ..quadraticBezierTo(s * 0.26, s * 0.40, s * 0.42, s * 0.30)
          ..close();
        canvas.drawPath(path, p);
        // Label
        canvas.drawRect(
          Rect.fromLTRB(s * 0.48, s * 0.60, s * 0.74, s * 0.80),
          p,
        );
        break;
      case _Icon.grid:
        final r = Radius.circular(s * 0.08);
        for (final o in [
          Offset(s * 0.08, s * 0.08),
          Offset(s * 0.56, s * 0.08),
          Offset(s * 0.08, s * 0.56),
          Offset(s * 0.56, s * 0.56),
        ]) {
          canvas.drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromLTWH(o.dx, o.dy, s * 0.36, s * 0.36),
              r,
            ),
            p,
          );
        }
        break;
      case _Icon.warning:
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _IconPainter old) => old.icon != icon;
}