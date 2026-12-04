// lib/features/social_worker/recommended_interventions_screen.dart
//
// Recommended Interventions (step 3 of 6) — matches the reference design
// (304 x 606 px screenshot):
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Description
//   • 6-step stepper (steps 1–2 done, step 3 current)
//   • Mint "SITUATION" card with target icon
//   • 5 intervention cards: mint icon box, teal divider, title, text
//   • Teal "Continue to Practical Language →" button
//
// Font: Poppins via google_fonts (pubspec.yaml:  google_fonts: ^6.2.1).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 304` converts them to logical px.
//
// UPDATE: one equal 14px gap from the left / right screen edge for every
// block (+ gap at top / bottom), fonts ~4% bigger, and cards grow with
// their content (no fixed heights) so text never leaves its box.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/social_worker/practical_language_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens (same palette as the Immediate Safety Check screen)
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 304;

  // Description (title lives in the shared header)
  static double descFont = 9.2; // was 8.8

  // Stepper
  static double descToStepper = 14;
  static double stepCircle = 20;
  static double stepFont = 9.9; // was 9.5
  static double stepLineH = 1.4;
  static double stepLabelGap = 4;
  static double stepLabelFont = 7.3; // was 7
  static double stepperToCard = 17;
  // Page title (app bar ke neeche)
  static double headerToTitle = 13;
  static double pageTitleFont = 16;
  static double titleToDesc = 5;

  // Situation card
  static double situationMinH = 59;
  static double situationVPad = 8;
  static double situationRadius = 10;
  static double targetLeft = 14;
  static double target = 33;
  static double targetToDivider = 14;
  static double situationDividerH = 40;
  static double situationDividerToText = 12;
  static double situationLabel = 7.7; // was 7.4
  static double situationTitle = 11.4; // was 11

  // Intervention cards
  static double situationToCards = 12;
  static double cardMinH = 53;
  static double cardVPad = 6;
  static double cardGap = 8;
  static double cardRadius = 10;
  static double boxLeft = 10;
  static double box = 42;
  static double boxH = 40;
  static double boxRadius = 7;
  static double boxIcon = 22;
  static double boxToDivider = 9;
  static double dividerH = 36;
  static double dividerToText = 11;
  static double cardTitle = 11.9; // was 11.4
  static double titleToText = 3;
  static double cardText = 8.5; // was 8.2

  // Button
  static double cardsToButton = 22;
  static double buttonMinH = 36;
  static double buttonVPad = 8;
  static double buttonFont = 11.9; // was 11.4
  static double buttonArrow = 16;

  static double bottomPad = 24; // gap at the bottom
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

final int _currentStep = 2; // 0-based: "Interventions"

enum _Icon { speaker, space, chat, heart, choices }

class _Intervention {
  _Intervention(this.icon, this.title, this.text);

  final _Icon icon;
  final String title;
  final String text;
}

final List<_Intervention> _interventions = <_Intervention>[
  _Intervention(
    _Icon.speaker,
    'Reduce Stimulation',
    'Move away from unnecessary noise or distractions when possible.',
  ),
  _Intervention(
    _Icon.space,
    'Maintain Physical Space',
    'Give the client adequate personal space.',
  ),
  _Intervention(
    _Icon.chat,
    'Speak Calmly',
    'Use a slow, clear, non-confrontational tone.',
  ),
  _Intervention(
    _Icon.heart,
    'Validate Concerns',
    'Acknowledge the client’s feelings without arguing.',
  ),
  _Intervention(
    _Icon.choices,
    'Offer Simple Choices',
    'Present two manageable options where appropriate.',
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class RecommendedInterventionsScreen extends StatelessWidget {
  const RecommendedInterventionsScreen({super.key});

  // TODO: wire these to AppRouter.
  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _continue(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => PracticalLanguageScreen()),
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
            // Same page padding as every other screen, so the shared
            // header sits in exactly the same place.
            padding: MbgAppHeader.pagePadding(
              context,
              bottom: _Ref.bottomPad,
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
                  'Recommended Interventions',
                  style: _font(
                    _Ref.pageTitleFont * u,
                    w: FontWeight.w700,
                    c: AppColors.textPrimary,
                    h: 1.1,
                  ).copyWith(letterSpacing: -0.3 * u),
                ),
                SizedBox(height: _Ref.titleToDesc * u),
                Text(
                  'Use these trauma-informed, step-by-step approaches '
                      'when there is no immediate emergency.',
                  style: _font(
                    _Ref.descFont * u,
                    w: FontWeight.w400,
                    c: AppColors.textBody,
                    h: 1.4,
                  ),
                ),
                SizedBox(height: _Ref.descToStepper * u),
                _Stepper(u: u, current: _currentStep),
                SizedBox(height: _Ref.stepperToCard * u),
                _SituationCard(u: u),
                SizedBox(height: _Ref.situationToCards * u),
                for (var i = 0; i < _interventions.length; i++) ...[
                  if (i > 0) SizedBox(height: _Ref.cardGap * u),
                  _InterventionCard(u: u, data: _interventions[i]),
                ],
                SizedBox(height: _Ref.cardsToButton * u),
                _ContinueButton(
                  u: u,
                  label: 'Continue to Practical Language',
                  onTap: () => _continue(context),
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
      constraints: BoxConstraints(minHeight: _Ref.situationMinH * u),
      padding: EdgeInsets.symmetric(
        vertical: _Ref.situationVPad * u,
        horizontal: 0,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(_Ref.situationRadius * u),
        border: Border.all(color: AppColors.primary.withOpacity(0.12)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: _Ref.targetLeft * u),
          CustomPaint(
            size: Size.square(_Ref.target * u),
            painter: _IconPainter(_Icon.speaker, target: true),
          ),
          SizedBox(width: _Ref.targetToDivider * u),
          Container(
            width: 1.3 * u,
            height: _Ref.situationDividerH * u,
            color: AppColors.primary.withOpacity(0.25),
          ),
          SizedBox(width: _Ref.situationDividerToText * u),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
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
                SizedBox(height: 3 * u),
                Text(
                  'Possible Intoxication with Escalating Behavior',
                  style: _font(
                    _Ref.situationTitle * u,
                    w: FontWeight.w700,
                    c: AppColors.textPrimary,
                    h: 1.22,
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
// Intervention card
// ---------------------------------------------------------------------------

class _InterventionCard extends StatelessWidget {
  const _InterventionCard({required this.u, required this.data});

  final double u;
  final _Intervention data;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    return Container(
      constraints: BoxConstraints(minHeight: _Ref.cardMinH * u),
      padding: EdgeInsets.symmetric(vertical: _Ref.cardVPad * u),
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
        crossAxisAlignment: CrossAxisAlignment.center,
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
            child: _InterventionIcon(icon: data.icon, size: _Ref.boxIcon * u),
          ),
          SizedBox(width: _Ref.boxToDivider * u),
          Container(
            width: 1.3 * u,
            height: _Ref.dividerH * u,
            color: AppColors.primary.withOpacity(0.25),
          ),
          SizedBox(width: _Ref.dividerToText * u),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.title,
                  style: _font(
                    _Ref.cardTitle * u,
                    w: FontWeight.w700,
                    c: AppColors.textPrimary,
                    h: 1.2,
                  ).copyWith(letterSpacing: -0.3 * u),
                ),
                SizedBox(height: _Ref.titleToText * u),
                Text(
                  data.text,
                  style: _font(
                    _Ref.cardText * u,
                    w: FontWeight.w400,
                    c: AppColors.textBody,
                    h: 1.35,
                  ),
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

class _InterventionIcon extends StatelessWidget {
  const _InterventionIcon({required this.icon, required this.size});

  final _Icon icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    switch (icon) {
      case _Icon.speaker:
        return Icon(
          Icons.volume_up_outlined,
          color: AppColors.primary,
          size: size,
        );
      case _Icon.chat:
        return Icon(Icons.sms_outlined, color: AppColors.primary, size: size);
      case _Icon.heart:
        return Icon(
          Icons.favorite_border_rounded,
          color: AppColors.primary,
          size: size,
        );
      case _Icon.choices:
        return Icon(
          Icons.call_split_rounded,
          color: AppColors.primary,
          size: size,
        );
      case _Icon.space:
        return CustomPaint(
          size: Size.square(size),
          painter: _IconPainter(_Icon.space),
        );
    }
  }
}

/// Custom icons: the "↔" personal-space arrows, and the target with an
/// arrow used on the situation card.
class _IconPainter extends CustomPainter {
  _IconPainter(this.icon, {this.target = false});

  final _Icon icon;
  final bool target;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final p = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * (target ? 0.075 : 0.085)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    if (target) {
      final c = Offset(s * 0.46, s * 0.54);
      // Outer ring is open at the top-right, where the arrow enters.
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: s * 0.40),
        -0.95,
        5.4,
        false,
        p,
      );
      canvas.drawCircle(c, s * 0.24, p);
      canvas.drawCircle(c, s * 0.07, Paint()..color = AppColors.primary);
      // Arrow shaft + fletching
      canvas.drawLine(c, Offset(s * 0.86, s * 0.14), p);
      canvas.drawLine(
        Offset(s * 0.72, s * 0.12),
        Offset(s * 0.72, s * 0.28),
        p,
      );
      canvas.drawLine(
        Offset(s * 0.72, s * 0.28),
        Offset(s * 0.88, s * 0.28),
        p,
      );
      return;
    }

    // ← →  with a gap in the middle
    final y = s * 0.5;
    canvas.drawLine(Offset(s * 0.06, y), Offset(s * 0.40, y), p);
    canvas.drawLine(Offset(s * 0.06, y), Offset(s * 0.20, y - s * 0.14), p);
    canvas.drawLine(Offset(s * 0.06, y), Offset(s * 0.20, y + s * 0.14), p);
    canvas.drawLine(Offset(s * 0.60, y), Offset(s * 0.94, y), p);
    canvas.drawLine(Offset(s * 0.94, y), Offset(s * 0.80, y - s * 0.14), p);
    canvas.drawLine(Offset(s * 0.94, y), Offset(s * 0.80, y + s * 0.14), p);
  }

  @override
  bool shouldRepaint(covariant _IconPainter old) =>
      old.icon != icon || old.target != target;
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
    return Material(
      color: AppColors.primary,
      shape: StadiumBorder(),
      child: InkWell(
        customBorder: StadiumBorder(),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: _Ref.buttonMinH * u),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16 * u,
              vertical: _Ref.buttonVPad * u,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: _font(
                      _Ref.buttonFont * u,
                      w: FontWeight.w600,
                      c: AppColors.surface,
                      h: 1.2,
                    ),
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
      ),
    );
  }
}