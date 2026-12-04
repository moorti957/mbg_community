// lib/features/social_worker/documentation_assistance_screen.dart
//
// Documentation Assistance (step 6 of 6) — matches the reference design
// (300 x 644 px screenshot):
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Description
//   • 6-step stepper (steps 1–5 done, step 6 current)
//   • Mint "SITUATION" card with document-and-pen icon
//   • 4 template cards (DAP / SOAP / Progress Note / Examples) with chevron
//   • "DAP Documentation Prompts" card (D / A / P rows)
//   • Pink "Important" privacy notice
//
// Font: Poppins via google_fonts (pubspec.yaml:  google_fonts: ^6.2.1).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 300` converts them to logical px.
//
// UPDATE: one equal 14px gap from the left / right screen edge for every
// block (+ gap at top / bottom), fonts ~4% bigger, and cards grow with
// their content (no fixed heights) so text never leaves its box.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/social_worker/template_copied_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens (same palette as the Immediate Safety Check screen)
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 300;

  // Description (title lives in the shared header)
  static double descFont = 9.2; // was 8.8

  // Stepper
  static double descToStepper = 14;
  static double stepCircle = 20;
  static double stepFont = 9.9; // was 9.5
  static double stepLineH = 1.4;
  static double stepLabelGap = 4;
  static double stepLabelFont = 7.3; // was 7
  static double stepperToCard = 16;

  // Situation card
  // Page title (app bar ke neeche)
  static double headerToTitle = 13;
  static double pageTitleFont = 16;
  static double titleToDesc = 5;
  static double situationMinH = 57;
  static double situationVPad = 8;
  static double situationRadius = 10;
  static double sitIconLeft = 14;
  static double sitIcon = 33;
  static double sitIconToDivider = 14;
  static double situationDividerH = 40;
  static double situationDividerToText = 12;
  static double situationLabel = 7.7; // was 7.4
  static double situationTitle = 11.4; // was 11

  // Template cards
  static double situationToCards = 14;
  static double cardMinH = 43;
  static double cardVPad = 6;
  static double cardGap = 10;
  static double cardRadius = 10;
  static double boxLeft = 10;
  static double box = 36;
  static double boxH = 34;
  static double boxRadius = 7;
  static double boxIcon = 24;
  static double boxToDivider = 9;
  static double dividerH = 30;
  static double dividerToText = 11;
  static double cardTitle = 11.9; // was 11.4
  static double titleToText = 3;
  static double cardText = 8.3; // was 8

  static double chevron = 16;
  static double chevronRight = 10;

  // DAP prompts card
  static double cardsToPrompts = 14;
  static double promptsRadius = 10;
  static double promptsHeaderMinH = 26;
  static double promptsHeaderVPad = 6;
  static double promptsHeaderFont = 12.1; // was 11.6
  static double promptsPadL = 10;
  static double promptRowMinH = 33;
  static double promptRowVPad = 7;
  static double letterW = 25;
  static double letterH = 21;
  static double letterRadius = 6;
  static double letterFont = 12; // was 11.5
  static double letterToDivider = 8;
  static double promptDividerH = 21;
  static double promptDividerToText = 8;
  static double promptFont = 8.3; // was 8

  // Important notice
  static double promptsToWarn = 16;
  static double warnMinH = 44;
  static double warnVPad = 8;
  static double warnRadius = 9;
  static double warnIconLeft = 10;
  static double warnIcon = 22;
  static double warnIconToDivider = 9;
  static double warnDividerH = 30;
  static double warnDividerToText = 9;
  static double warnFont = 8.2; // was 7.9

  static double bottomPad = 24; // gap at the bottom
}

// Warning palette (soft red/pink) — same as the Safety Check screen.
const Color _warnBg = Color(0xFFFDEEEE);
const Color _warnFg = Color(0xFFC0392B);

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

final int _currentStep = 5; // 0-based: "Documentation"

enum _Icon { dap, soap, progress, examples }

class _Template {
  _Template(this.icon, this.title, this.text);

  final _Icon icon;
  final String title;
  final String text;
}

final List<_Template> _templates = <_Template>[
  _Template(_Icon.dap, 'DAP Note', 'Data, Assessment, Plan'),
  _Template(_Icon.soap, 'SOAP Note', 'Subjective, Objective, Assessment, Plan'),
  _Template(
    _Icon.progress,
    'Progress Note',
    'General service and interaction documentation',
  ),
  _Template(
    _Icon.examples,
    'Documentation Examples',
    'Situation-specific sample notes',
  ),
];

class _Prompt {
  _Prompt(this.letter, this.label, this.text);

  final String letter;
  final String label;
  final String text;
}

final List<_Prompt> _prompts = <_Prompt>[
  _Prompt(
    'D',
    'Data:',
    'Objective observations, client statements, and what occurred.',
  ),
  _Prompt('A', 'Assessment:', 'Safety concerns and professional observations.'),
  _Prompt(
    'P',
    'Plan:',
    'Interventions used, client response, consultation '
        'completed, and follow-up plan.',
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class DocumentationAssistanceScreen extends StatelessWidget {
  const DocumentationAssistanceScreen({super.key});

  // TODO: wire these to AppRouter.
  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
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
                  'Documentation Assistance',
                  style: _font(
                    _Ref.pageTitleFont * u,
                    w: FontWeight.w700,
                    c: AppColors.textPrimary,
                    h: 1.1,
                  ).copyWith(letterSpacing: -0.3 * u),
                ),
                SizedBox(height: _Ref.titleToDesc * u),
                Text(
                  'Use ready-made templates, prompts, and examples to '
                      'document the interaction.',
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
                for (var i = 0; i < _templates.length; i++) ...[
                  if (i > 0) SizedBox(height: _Ref.cardGap * u),
                  _TemplateCard(
                    u: u,
                    data: _templates[i],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TemplateCopiedScreen(),
                      ),
                    ),
                  ),
                ],
                SizedBox(height: _Ref.cardsToPrompts * u),
                _PromptsCard(u: u),
                SizedBox(height: _Ref.promptsToWarn * u),
                _ImportantNotice(u: u),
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
      padding: EdgeInsets.symmetric(vertical: _Ref.situationVPad * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(_Ref.situationRadius * u),
        border: Border.all(color: AppColors.primary.withOpacity(0.12)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: _Ref.sitIconLeft * u),
          CustomPaint(
            size: Size.square(_Ref.sitIcon * u),
            painter: _DocPenPainter(),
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
// Template card
// ---------------------------------------------------------------------------

class _TemplateCard extends StatelessWidget {
  const _TemplateCard({
    required this.u,
    required this.data,
    required this.onTap,
  });

  final double u;
  final _Template data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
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
              padding: EdgeInsets.symmetric(vertical: _Ref.cardVPad * u),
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
                    child: _TemplateIcon(
                      icon: data.icon,
                      size: _Ref.boxIcon * u,
                    ),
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
                  SizedBox(width: 6 * u),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.textBody,
                    size: _Ref.chevron * u,
                  ),
                  SizedBox(width: _Ref.chevronRight * u),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TemplateIcon extends StatelessWidget {
  const _TemplateIcon({required this.icon, required this.size});

  final _Icon icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    switch (icon) {
      case _Icon.dap:
      case _Icon.soap:
        return SizedBox.square(
          dimension: size,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: Size.square(size),
                painter: _ClipboardPainter(),
              ),
              Padding(
                padding: EdgeInsets.only(top: size * 0.16),
                child: Text(
                  icon == _Icon.dap ? 'DAP' : 'SOAP',
                  style: _font(
                    size * (icon == _Icon.dap ? 0.24 : 0.21),
                    w: FontWeight.w700,
                    c: AppColors.primary,
                    h: 1.0,
                  ),
                ),
              ),
            ],
          ),
        );
      case _Icon.progress:
        return Icon(
          Icons.article_outlined,
          color: AppColors.primary,
          size: size,
        );
      case _Icon.examples:
        return Icon(
          Icons.layers_outlined,
          color: AppColors.primary,
          size: size,
        );
    }
  }
}

/// Empty clipboard outline (text is laid on top for DAP / SOAP).
class _ClipboardPainter extends CustomPainter {
  _ClipboardPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final p = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.07
      ..strokeJoin = StrokeJoin.round;
    canvas.drawRRect(
      RRect.fromLTRBR(
        s * 0.12,
        s * 0.12,
        s * 0.88,
        s * 0.96,
        Radius.circular(s * 0.1),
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
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Document with a pen across its bottom-right corner (situation icon).
class _DocPenPainter extends CustomPainter {
  _DocPenPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final p = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.065
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    // Page with folded corner, open at the bottom-right for the pen.
    final page = Path()
      ..moveTo(s * 0.62, s * 0.94)
      ..lineTo(s * 0.18, s * 0.94)
      ..quadraticBezierTo(s * 0.10, s * 0.94, s * 0.10, s * 0.86)
      ..lineTo(s * 0.10, s * 0.14)
      ..quadraticBezierTo(s * 0.10, s * 0.06, s * 0.18, s * 0.06)
      ..lineTo(s * 0.56, s * 0.06)
      ..lineTo(s * 0.78, s * 0.28)
      ..lineTo(s * 0.78, s * 0.44);
    canvas.drawPath(page, p);
    canvas.drawPath(
      Path()
        ..moveTo(s * 0.56, s * 0.06)
        ..lineTo(s * 0.56, s * 0.28)
        ..lineTo(s * 0.78, s * 0.28),
      p,
    );
    // Text lines
    canvas.drawLine(Offset(s * 0.24, s * 0.44), Offset(s * 0.56, s * 0.44), p);
    canvas.drawLine(Offset(s * 0.24, s * 0.60), Offset(s * 0.48, s * 0.60), p);

    // Pen
    final pen = Path()
      ..moveTo(s * 0.86, s * 0.48)
      ..lineTo(s * 0.98, s * 0.60)
      ..lineTo(s * 0.70, s * 0.88)
      ..lineTo(s * 0.54, s * 0.92)
      ..lineTo(s * 0.58, s * 0.76)
      ..close();
    canvas.drawPath(pen, p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// DAP prompts card
// ---------------------------------------------------------------------------

class _PromptsCard extends StatelessWidget {
  const _PromptsCard({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.promptsRadius * u);
    return Container(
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
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            constraints: BoxConstraints(minHeight: _Ref.promptsHeaderMinH * u),
            color: AppColors.surfaceMint,
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.symmetric(
              horizontal: _Ref.promptsPadL * u,
              vertical: _Ref.promptsHeaderVPad * u,
            ),
            child: Text(
              'DAP Documentation Prompts',
              style: _font(
                _Ref.promptsHeaderFont * u,
                w: FontWeight.w700,
                c: AppColors.textPrimary,
                h: 1.2,
              ).copyWith(letterSpacing: -0.2 * u),
            ),
          ),
          for (var i = 0; i < _prompts.length; i++) ...[
            if (i > 0)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: _Ref.promptsPadL * u),
                child: Container(height: 1, color: AppColors.borderLight),
              ),
            _PromptRow(u: u, data: _prompts[i]),
          ],
          SizedBox(height: 4 * u),
        ],
      ),
    );
  }
}

class _PromptRow extends StatelessWidget {
  const _PromptRow({required this.u, required this.data});

  final double u;
  final _Prompt data;

  @override
  Widget build(BuildContext context) {
    final base = _font(
      _Ref.promptFont * u,
      w: FontWeight.w400,
      c: AppColors.textBody,
      h: 1.45,
    );
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: _Ref.promptRowMinH * u),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: _Ref.promptRowVPad * u),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: _Ref.promptsPadL * u),
            Container(
              width: _Ref.letterW * u,
              height: _Ref.letterH * u,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primaryBg,
                borderRadius: BorderRadius.circular(_Ref.letterRadius * u),
              ),
              child: Text(
                data.letter,
                style: _font(
                  _Ref.letterFont * u,
                  w: FontWeight.w700,
                  c: AppColors.primary,
                  h: 1.0,
                ),
              ),
            ),
            SizedBox(width: _Ref.letterToDivider * u),
            Container(
              width: 1.3 * u,
              height: _Ref.promptDividerH * u,
              color: AppColors.primary.withOpacity(0.25),
            ),
            SizedBox(width: _Ref.promptDividerToText * u),
            Expanded(
              child: Text.rich(
                TextSpan(
                  style: base,
                  children: [
                    TextSpan(
                      text: '${data.label} ',
                      style: base.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(text: data.text),
                  ],
                ),
              ),
            ),
            SizedBox(width: 10 * u),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Important notice
// ---------------------------------------------------------------------------

class _ImportantNotice extends StatelessWidget {
  const _ImportantNotice({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    final base = _font(
      _Ref.warnFont * u,
      w: FontWeight.w500,
      c: _warnFg.withOpacity(0.9),
      h: 1.45,
    );
    return Container(
      constraints: BoxConstraints(minHeight: _Ref.warnMinH * u),
      padding: EdgeInsets.symmetric(vertical: _Ref.warnVPad * u),
      decoration: BoxDecoration(
        color: _warnBg,
        borderRadius: BorderRadius.circular(_Ref.warnRadius * u),
        border: Border.all(color: _warnFg.withOpacity(0.18)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: _Ref.warnIconLeft * u),
          Icon(
            Icons.warning_amber_rounded,
            color: _warnFg,
            size: _Ref.warnIcon * u,
          ),
          SizedBox(width: _Ref.warnIconToDivider * u),
          Container(
            width: 1.2 * u,
            height: _Ref.warnDividerH * u,
            color: _warnFg.withOpacity(0.3),
          ),
          SizedBox(width: _Ref.warnDividerToText * u),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: base,
                children: [
                  TextSpan(
                    text: 'Important: ',
                    style: base.copyWith(
                      color: _warnFg,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextSpan(
                    text:
                    'Do not enter client names or other '
                        'identifying details. The app does not store '
                        'client records.',
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 10 * u),
        ],
      ),
    );
  }
}