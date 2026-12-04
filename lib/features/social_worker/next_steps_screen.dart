// lib/features/social_worker/next_steps_screen.dart
//
// Next Steps (step 5 of 6) — matches the reference design
// (305 x 606 px screenshot):
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Description
//   • 6-step stepper (steps 1–4 done, step 5 current)
//   • Mint "SITUATION" card with clipboard-checklist icon
//   • 4 next-step cards: mint icon box, teal divider, title, text
//   • Mint "Reminder" notice with info icon
//   • Teal "Open Documentation Assistance →" button
//
// Font: Poppins via google_fonts (pubspec.yaml:  google_fonts: ^6.2.1).
//
// Spacing: the whole screen sits inside `_Ref.screenH` / `_Ref.screenTop` /
// `_Ref.screenBottom` padding, so no box touches the phone's edges.
// All font sizes are scaled by `fontScale` (+4%).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 305` converts them to logical px.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/social_worker/documentation_assistance_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens (same palette as the Immediate Safety Check screen)
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 305;

  // Bottom gap (left/right/top padding comes from MbgAppHeader)
  static double screenBottom = 24;

  // Page title (app bar ke neeche)
  static double headerToTitle = 13;
  static double pageTitleFont = 16;
  static double titleToDesc = 5;
  // Description (title lives in the shared header)
  static double descFont = 8.8;

  // Stepper
  static double descToStepper = 14;
  static double stepCircle = 20;
  static double stepFont = 9.5;
  static double stepLineH = 1.4;
  static double stepLabelGap = 3;
  static double stepLabelFont = 7;
  static double stepperToCard = 16;

  // Situation card
  static double outer = 0; // extra padding (screen padding is above)
  static double situationH = 60;
  static double situationRadius = 10;
  static double sitIconLeft = 15;
  static double sitIcon = 33;
  static double sitIconToDivider = 14;
  static double situationDividerH = 40;
  static double situationDividerToText = 12;
  static double situationLabel = 7.4;
  static double situationTitle = 11;

  // Intervention cards
  static double situationToCards = 16;
  static double cardH = 56; // minimum — grows if text wraps
  static double cardGap = 10;
  static double cardRadius = 10;
  static double boxLeft = 10;
  static double box = 42;
  static double boxH = 40;
  static double boxRadius = 7;
  static double boxIcon = 22;
  static double boxToDivider = 9;
  static double dividerH = 36;
  static double dividerToText = 11;
  static double cardTitle = 11.4;
  static double titleToText = 2;
  static double cardText = 8.2;

  // Reminder notice
  static double cardsToNotice = 16;
  static double noticeH = 52;
  static double noticeRadius = 10;
  static double noticeIconLeft = 12;
  static double noticeIcon = 22;
  static double noticeIconToDivider = 10;
  static double noticeDividerH = 34;
  static double noticeDividerToText = 10;
  static double noticeFont = 8.2;

  // Button
  static double noticeToButton = 18;
  static double buttonH = 36;
  static double buttonFont = 11.4;
  static double buttonArrow = 16;
}

TextStyle _font(
    double size, {
      FontWeight w = FontWeight.w400,
      Color? c,
      double h = 1.25,
    }) => AppTypography.style(fontSize: size, fontWeight: w, color: c, height: h);

// ---------------------------------------------------------------------------
// Content
// ---------------------------------------------------------------------------

final List<String> _steps = [
  'Select\nSituation',
  'Safety\nCheck',
  'Interventions',
  'Language',
  'Next\nSteps',
  'Documentation',
];

final int _currentStep = 4; // 0-based: "Next Steps"

enum _Icon { binoculars, procedures, supervisor, followUp }

class _NextStep {
  _NextStep(this.icon, this.title, this.text);

  final _Icon icon;
  final String title;
  final String text;
}

final List<_NextStep> _nextSteps = <_NextStep>[
  _NextStep(
    _Icon.binoculars,
    'Continue Monitoring',
    'Continue to monitor the client’s behavior and safety.',
  ),
  _NextStep(
    _Icon.procedures,
    'Follow Agency Procedures',
    'Follow agency procedures and applicable protocols.',
  ),
  _NextStep(
    _Icon.supervisor,
    'Consult a Supervisor',
    'Consult a supervisor when additional support is needed.',
  ),
  _NextStep(
    _Icon.followUp,
    'Determine a Follow-Up Plan',
    'Determine and document an appropriate follow-up plan '
        '(e.g., next contact, referral, or services).',
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class NextStepsScreen extends StatelessWidget {
  const NextStepsScreen({super.key});

  // TODO: wire these to AppRouter.
  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  // TODO: navigate to the Documentation step.
  void _continue(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Open Documentation Assistance')));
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
                  onBell: () => _snack(context, 'Notifications'),
                  onProfile: () => _snack(context, 'Profile'),
                ),
                SizedBox(height: _Ref.headerToTitle * u),
                Text(
                  'Next Steps',
                  style: _font(
                    _Ref.pageTitleFont * u,
                    w: FontWeight.w700,
                    c: AppColors.textPrimary,
                    h: 1.1,
                  ).copyWith(letterSpacing: -0.3 * u),
                ),
                SizedBox(height: _Ref.titleToDesc * u),
                Text(
                  'Recommended follow-up actions after the '
                      'immediate interaction.',
                  style: _font(
                    _Ref.descFont * u,
                    w: FontWeight.w400,
                    c: AppColors.textBody,
                    h: 1.3,
                  ),
                ),
                SizedBox(height: _Ref.descToStepper * u),
                _Stepper(u: u, current: _currentStep),
                SizedBox(height: _Ref.stepperToCard * u),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: _Ref.outer * u),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _SituationCard(u: u),
                      SizedBox(height: _Ref.situationToCards * u),
                      for (var i = 0; i < _nextSteps.length; i++) ...[
                        if (i > 0) SizedBox(height: _Ref.cardGap * u),
                        _StepCard(u: u, data: _nextSteps[i]),
                      ],
                      SizedBox(height: _Ref.cardsToNotice * u),
                      _Reminder(u: u),
                      SizedBox(height: _Ref.noticeToButton * u),
                      _ContinueButton(
                        u: u,
                        label: 'Open Documentation Assistance',
                        onTap: () => _continue(context),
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

// ---------------------------------------------------------------------------
// Stepper
// ---------------------------------------------------------------------------

class _Stepper extends StatelessWidget {
  const _Stepper({required this.u, required this.current});

  final double u;
  final int current;

  @override
  Widget build(BuildContext context) {
    final d = _Ref.stepCircle * u;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < _steps.length; i++)
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: d,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: i == 0
                                ? SizedBox()
                                : Container(
                              height: _Ref.stepLineH * u,
                              color: i <= current
                                  ? AppColors.primary
                                  : AppColors.borderLight,
                            ),
                          ),
                          SizedBox(width: d),
                          Expanded(
                            child: i == _steps.length - 1
                                ? SizedBox()
                                : Container(
                              height: _Ref.stepLineH * u,
                              color: i < current
                                  ? AppColors.primary
                                  : AppColors.borderLight,
                            ),
                          ),
                        ],
                      ),
                      _StepCircle(u: u, index: i, current: current),
                    ],
                  ),
                ),
                SizedBox(height: _Ref.stepLabelGap * u),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _steps[i],
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    softWrap: false,
                    style: _font(
                      _Ref.stepLabelFont * u,
                      w: i == current ? FontWeight.w600 : FontWeight.w500,
                      c: i == current
                          ? AppColors.primaryLabel
                          : i < current
                          ? AppColors.primary
                          : AppColors.textBody,
                      h: 1.15,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _StepCircle extends StatelessWidget {
  const _StepCircle({
    required this.u,
    required this.index,
    required this.current,
  });

  final double u;
  final int index;
  final int current;

  @override
  Widget build(BuildContext context) {
    final d = _Ref.stepCircle * u;
    final done = index < current;
    final active = index == current;

    if (done || active) {
      return Container(
        width: d,
        height: d,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: done
            ? Icon(
          Icons.check_rounded,
          color: AppColors.surface,
          size: d * 0.68,
        )
            : Text(
          '${index + 1}',
          style: _font(
            _Ref.stepFont * u,
            w: FontWeight.w700,
            c: AppColors.surface,
            h: 1.0,
          ),
        ),
      );
    }
    return Container(
      width: d,
      height: d,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.borderLight, width: 1.1 * u),
      ),
      child: Text(
        '${index + 1}',
        style: _font(
          _Ref.stepFont * u,
          w: FontWeight.w600,
          c: AppColors.textBody,
          h: 1.0,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Situation card
// ---------------------------------------------------------------------------

class _SituationCard extends StatelessWidget {
  const _SituationCard({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: _Ref.situationH * u),
      padding: EdgeInsets.symmetric(vertical: 10 * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(_Ref.situationRadius * u),
        border: Border.all(color: AppColors.primary.withOpacity(0.12)),
      ),
      child: Row(
        children: [
          SizedBox(width: _Ref.sitIconLeft * u),
          CustomPaint(
            size: Size.square(_Ref.sitIcon * u),
            painter: _ChecklistPainter(),
          ),
          SizedBox(width: _Ref.sitIconToDivider * u),
          Container(
            width: 1.3 * u,
            height: _Ref.situationDividerH * u,
            color: AppColors.primary.withOpacity(0.25),
          ),
          SizedBox(width: _Ref.situationDividerToText * u),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SITUATION',
                  style: _font(
                    _Ref.situationLabel * u,
                    w: FontWeight.w700,
                    c: AppColors.primaryLabel,
                    h: 1.1,
                  ).copyWith(letterSpacing: 0.3 * u),
                ),
                SizedBox(height: 2 * u),
                Text(
                  'Possible Intoxication with Escalating Behavior',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: _font(
                    _Ref.situationTitle * u,
                    w: FontWeight.w700,
                    c: AppColors.textPrimary,
                    h: 1.18,
                  ).copyWith(letterSpacing: -0.2 * u),
                ),
              ],
            ),
          ),
          SizedBox(width: 12 * u),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Next-step card
// ---------------------------------------------------------------------------

class _StepCard extends StatelessWidget {
  const _StepCard({required this.u, required this.data});

  final double u;
  final _NextStep data;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    return Container(
      constraints: BoxConstraints(minHeight: _Ref.cardH * u),
      padding: EdgeInsets.symmetric(vertical: 8 * u),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: radius,
        border: Border.all(color: AppColors.borderLight, width: 0.9),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 7 * u,
            offset: Offset(0, 2 * u),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(width: _Ref.boxLeft * u),
          Container(
            width: _Ref.box * u,
            height: _Ref.boxH * u,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primaryBg,
              borderRadius: BorderRadius.circular(_Ref.boxRadius * u),
            ),
            child: _StepIcon(icon: data.icon, size: _Ref.boxIcon * u),
          ),
          SizedBox(width: _Ref.boxToDivider * u),
          Container(
            width: 1.3 * u,
            height: _Ref.dividerH * u,
            color: AppColors.primary.withOpacity(0.25),
          ),
          SizedBox(width: _Ref.dividerToText * u),
          // Same text size on every card — long text wraps.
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
                    c: AppColors.textPrimary,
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
                    w: FontWeight.w400,
                    c: AppColors.textBody,
                    h: 1.3,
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

class _StepIcon extends StatelessWidget {
  const _StepIcon({required this.icon, required this.size});

  final _Icon icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    switch (icon) {
      case _Icon.binoculars:
        return CustomPaint(
          size: Size.square(size),
          painter: _BinocularsPainter(),
        );
      case _Icon.procedures:
      // Document with a small check badge at the bottom-right.
        return SizedBox.square(
          dimension: size,
          child: Stack(
            children: [
              Icon(
                Icons.description_outlined,
                color: AppColors.primary,
                size: size,
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: size * 0.46,
                  height: size * 0.46,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.primaryBg,
                      width: size * 0.07,
                    ),
                  ),
                  child: Icon(
                    Icons.check_rounded,
                    color: AppColors.surface,
                    size: size * 0.32,
                  ),
                ),
              ),
            ],
          ),
        );
      case _Icon.supervisor:
        return Icon(
          Icons.groups_outlined,
          color: AppColors.primary,
          size: size * 1.1,
        );
      case _Icon.followUp:
        return Icon(
          Icons.event_available_outlined,
          color: AppColors.primary,
          size: size,
        );
    }
  }
}

/// Outlined binoculars.
class _BinocularsPainter extends CustomPainter {
  _BinocularsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final p = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.08
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    // Two lenses
    canvas.drawCircle(Offset(s * 0.24, s * 0.68), s * 0.18, p);
    canvas.drawCircle(Offset(s * 0.76, s * 0.68), s * 0.18, p);
    // Barrels (rising from the lenses)
    final left = Path()
      ..moveTo(s * 0.07, s * 0.64)
      ..lineTo(s * 0.18, s * 0.26)
      ..lineTo(s * 0.38, s * 0.26)
      ..lineTo(s * 0.42, s * 0.62);
    final right = Path()
      ..moveTo(s * 0.93, s * 0.64)
      ..lineTo(s * 0.82, s * 0.26)
      ..lineTo(s * 0.62, s * 0.26)
      ..lineTo(s * 0.58, s * 0.62);
    canvas.drawPath(left, p);
    canvas.drawPath(right, p);
    // Eyepieces + bridge
    canvas.drawLine(Offset(s * 0.22, s * 0.12), Offset(s * 0.34, s * 0.12), p);
    canvas.drawLine(Offset(s * 0.66, s * 0.12), Offset(s * 0.78, s * 0.12), p);
    canvas.drawLine(Offset(s * 0.40, s * 0.44), Offset(s * 0.60, s * 0.44), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Clipboard with a three-row checklist (situation card icon).
class _ChecklistPainter extends CustomPainter {
  _ChecklistPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final p = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.065
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    canvas.drawRRect(
      RRect.fromLTRBR(
        s * 0.14,
        s * 0.12,
        s * 0.86,
        s * 0.97,
        Radius.circular(s * 0.08),
      ),
      p,
    );
    canvas.drawRRect(
      RRect.fromLTRBR(
        s * 0.34,
        s * 0.03,
        s * 0.66,
        s * 0.20,
        Radius.circular(s * 0.05),
      ),
      p,
    );
    for (final y in [0.40, 0.60, 0.80]) {
      // tick
      canvas.drawPath(
        Path()
          ..moveTo(s * 0.27, s * y)
          ..lineTo(s * 0.33, s * (y + 0.05))
          ..lineTo(s * 0.43, s * (y - 0.05)),
        p,
      );
      // line
      canvas.drawLine(Offset(s * 0.52, s * y), Offset(s * 0.74, s * y), p);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// Reminder notice
// ---------------------------------------------------------------------------

class _Reminder extends StatelessWidget {
  const _Reminder({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    final base = _font(
      _Ref.noticeFont * u,
      w: FontWeight.w400,
      c: AppColors.textBody,
      h: 1.38,
    );
    return Container(
      constraints: BoxConstraints(minHeight: _Ref.noticeH * u),
      padding: EdgeInsets.symmetric(vertical: 8 * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(_Ref.noticeRadius * u),
        border: Border.all(color: AppColors.primary.withOpacity(0.12)),
      ),
      child: Row(
        children: [
          SizedBox(width: _Ref.noticeIconLeft * u),
          Icon(
            Icons.info_outline_rounded,
            color: AppColors.primary,
            size: _Ref.noticeIcon * u,
          ),
          SizedBox(width: _Ref.noticeIconToDivider * u),
          Container(
            width: 1.2 * u,
            height: _Ref.noticeDividerH * u,
            color: AppColors.primary.withOpacity(0.25),
          ),
          SizedBox(width: _Ref.noticeDividerToText * u),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: base,
                children: [
                  TextSpan(
                    text: 'Reminder: ',
                    style: base.copyWith(
                      color: AppColors.primaryLabel,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text:
                    'Use your professional judgment and follow your '
                        'agency’s policies and local protocols for ongoing '
                        'care and follow-up.',
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 8 * u),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Continue button
// ---------------------------------------------------------------------------

class _ContinueButton extends StatelessWidget {
  const _ContinueButton({
    required this.u,
    required this.label,
    required this.onTap,
  });

  final double u;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _Ref.buttonH * u,
      child: Material(
        color: AppColors.primary,
        shape: StadiumBorder(),
        child: InkWell(
          customBorder: StadiumBorder(),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DocumentationAssistanceScreen(),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                label,
                style: _font(
                  _Ref.buttonFont * u,
                  w: FontWeight.w600,
                  c: AppColors.surface,
                  h: 1.0,
                ),
              ),
              SizedBox(width: 9 * u),
              Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.surface,
                size: _Ref.buttonArrow * u,
              ),
            ],
          ),
        ),
      ),
    );
  }
}