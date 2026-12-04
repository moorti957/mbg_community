// lib/features/social_worker/immediate_safety_check_screen.dart
//
// Immediate Safety Check (step 2 of 6) — matches the reference design
// (300 x 589 px screenshot):
//   • Header: shared MbgAppHeader (same as every other screen)
//   • 6-step progress stepper (done / current / upcoming)
//   • Mint "SITUATION" card with shield icon
//   • "Review Safety & Urgency" title + description
//   • White checklist card: 4 rows (mint icon box, question, checkbox)
//   • Pink "Important" warning box
//   • Teal "Continue to Interventions →" button
//
// Font: Poppins via google_fonts (pubspec.yaml:  google_fonts: ^6.2.1).
//
// Spacing: the whole screen sits inside `_Ref.screenH` / `_Ref.screenTop` /
// `_Ref.screenBottom` padding, so no box touches the phone's edges.
// All font sizes are scaled by `fontScale` (+4%).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 300` converts them to logical px.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/social_worker/recommended_interventions_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 300;

  // Screen padding (gap from the phone edges) + global font scale.
  static double screenH = 14; // left & right
  static double screenTop = 10;
  static double screenBottom = 24;
  // all text +4%

  // Stepper
  static double headerToStepper = 14;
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
  static double shieldLeft = 15;
  static double shield = 33;
  static double shieldToDivider = 14;
  static double situationDividerH = 38;
  static double situationDividerToText = 12;
  static double situationLabel = 7.4;
  static double situationTitle = 10.8;
  // Page title (app bar ke neeche)
  static double headerToTitle = 13;
  static double pageTitleFont = 16;
  // Review title
  static double cardToTitle = 16;
  static double titleLeft = 2;
  static double titleFont = 16.6;
  static double titleToDesc = 3;
  static double descFont = 8.7;
  static double descToList = 14;

  // Checklist
  static double listRadius = 10;
  static double rowH = 50; // minimum — grows if a question wraps
  static double rowPadL = 11;
  static double box = 35;
  static double boxH = 33;
  static double boxRadius = 7;
  static double boxIcon = 19;
  static double boxToText = 12;
  static double questionFont = 8.8;
  static double checkbox = 15;
  static double checkboxRadius = 3;
  static double checkboxRight = 12;
  static double rowDividerInset = 11;

  // Warning
  static double listToWarn = 16;
  static double warnH = 53;
  static double warnRadius = 9;
  static double warnIconLeft = 8;
  static double warnIcon = 24;
  static double warnIconToDivider = 9;
  static double warnDividerH = 32;
  static double warnDividerToText = 9;
  static double warnFont = 7.8;

  // Button
  static double warnToButton = 22;
  static double buttonH = 36;
  static double buttonFont = 11.6;
  static double buttonArrow = 16;
}

// Warning palette (soft red/pink) — only used by the "Important" box.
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

final int _currentStep = 1; // 0-based: "Safety Check"

class _Question {
  _Question(this.icon, this.text);

  final IconData icon;
  final String text;
}

final List<_Question> _questions = <_Question>[
  _Question(Icons.groups_outlined, 'Is anyone in immediate danger?'),
  _Question(
    Icons.medical_services_outlined,
    'Does the client appear to need urgent medical attention?',
  ),
  _Question(
    Icons.location_on_outlined,
    'Is the environment safe for the worker and client?',
  ),
  _Question(
    Icons.call_outlined,
    'Is emergency assistance required (e.g., 911 or local emergency services)?',
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class ImmediateSafetyCheckScreen extends StatefulWidget {
  const ImmediateSafetyCheckScreen({super.key});

  @override
  State<ImmediateSafetyCheckScreen> createState() =>
      _ImmediateSafetyCheckScreenState();
}

class _ImmediateSafetyCheckScreenState
    extends State<ImmediateSafetyCheckScreen> {
  final _checked = List<bool>.filled(_questions.length, false);

  // TODO: wire these to AppRouter.
  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  // TODO: navigate to the Interventions step.
  void _continue() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text('Continue to Interventions')));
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
                  onBell: () => _snack('Notifications'),
                  onProfile: () => _snack('Profile'),
                ),
                SizedBox(height: _Ref.headerToTitle * u),
                Text(
                  'Immediate Safety Check',
                  style: _font(
                    _Ref.pageTitleFont * u,
                    w: FontWeight.w700,
                    c: AppColors.textPrimary,
                    h: 1.1,
                  ).copyWith(letterSpacing: -0.3 * u),
                ),
                SizedBox(height: _Ref.headerToStepper * u),
                _Stepper(u: u, current: _currentStep),
                SizedBox(height: _Ref.stepperToCard * u),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: _Ref.outer * u),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _SituationCard(u: u),
                      SizedBox(height: _Ref.cardToTitle * u),
                      Padding(
                        padding: EdgeInsets.only(left: _Ref.titleLeft * u),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Review Safety & Urgency',
                              style: _font(
                                _Ref.titleFont * u,
                                w: FontWeight.w700,
                                c: AppColors.textPrimary,
                                h: 1.1,
                              ).copyWith(letterSpacing: -0.3 * u),
                            ),
                            SizedBox(height: _Ref.titleToDesc * u),
                            Text(
                              'Check the following considerations before '
                                  'proceeding with interventions.',
                              style: _font(
                                _Ref.descFont * u,
                                w: FontWeight.w400,
                                c: AppColors.textBody,
                                h: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: _Ref.descToList * u),
                      _Checklist(
                        u: u,
                        checked: _checked,
                        onToggle: (i) =>
                            setState(() => _checked[i] = !_checked[i]),
                      ),
                      SizedBox(height: _Ref.listToWarn * u),
                      _WarningBox(u: u),
                      SizedBox(height: _Ref.warnToButton * u),
                      _ContinueButton(u: u, onTap: _continue),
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
                      // Connector lines (left half + right half).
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
          SizedBox(width: _Ref.shieldLeft * u),
          CustomPaint(
            size: Size.square(_Ref.shield * u),
            painter: _ShieldPainter(),
          ),
          SizedBox(width: _Ref.shieldToDivider * u),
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

/// Outlined shield with an exclamation mark.
class _ShieldPainter extends CustomPainter {
  _ShieldPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final p = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.07
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final shield = Path()
      ..moveTo(s * 0.5, s * 0.05)
      ..quadraticBezierTo(s * 0.68, s * 0.16, s * 0.88, s * 0.18)
      ..lineTo(s * 0.88, s * 0.48)
      ..cubicTo(s * 0.88, s * 0.72, s * 0.70, s * 0.88, s * 0.5, s * 0.96)
      ..cubicTo(s * 0.30, s * 0.88, s * 0.12, s * 0.72, s * 0.12, s * 0.48)
      ..lineTo(s * 0.12, s * 0.18)
      ..quadraticBezierTo(s * 0.32, s * 0.16, s * 0.5, s * 0.05)
      ..close();
    canvas.drawPath(shield, p);

    canvas.drawLine(Offset(s * 0.5, s * 0.32), Offset(s * 0.5, s * 0.58), p);
    canvas.drawCircle(
      Offset(s * 0.5, s * 0.72),
      s * 0.045,
      Paint()..color = AppColors.primary,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// Checklist
// ---------------------------------------------------------------------------

class _Checklist extends StatelessWidget {
  const _Checklist({
    required this.u,
    required this.checked,
    required this.onToggle,
  });

  final double u;
  final List<bool> checked;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.listRadius * u);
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
        child: Column(
          children: [
            for (var i = 0; i < _questions.length; i++) ...[
              if (i > 0)
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: _Ref.rowDividerInset * u,
                  ),
                  child: Container(height: 1, color: AppColors.borderLight),
                ),
              _ChecklistRow(
                u: u,
                data: _questions[i],
                checked: checked[i],
                onTap: () => onToggle(i),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ChecklistRow extends StatelessWidget {
  const _ChecklistRow({
    required this.u,
    required this.data,
    required this.checked,
    required this.onTap,
  });

  final double u;
  final _Question data;
  final bool checked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cb = _Ref.checkbox * u;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: _Ref.rowH * u),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 7 * u),
          child: Row(
            children: [
              SizedBox(width: _Ref.rowPadL * u),
              Container(
                width: _Ref.box * u,
                height: _Ref.boxH * u,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primaryBg,
                  borderRadius: BorderRadius.circular(_Ref.boxRadius * u),
                ),
                child: Icon(
                  data.icon,
                  color: AppColors.primary,
                  size: _Ref.boxIcon * u,
                ),
              ),
              SizedBox(width: _Ref.boxToText * u),
              // Same text size on every row — long questions wrap.
              Expanded(
                child: Text(
                  data.text,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: _font(
                    _Ref.questionFont * u,
                    w: FontWeight.w500,
                    c: AppColors.textPrimary,
                    h: 1.3,
                  ),
                ),
              ),
              SizedBox(width: 8 * u),
              AnimatedContainer(
                duration: Duration(milliseconds: 150),
                width: cb,
                height: cb,
                decoration: BoxDecoration(
                  color: checked ? AppColors.primary : AppColors.surface,
                  borderRadius: BorderRadius.circular(_Ref.checkboxRadius * u),
                  border: Border.all(
                    color: checked
                        ? AppColors.primary
                        : AppColors.textBody.withOpacity(0.45),
                    width: 1.2 * u,
                  ),
                ),
                child: checked
                    ? Icon(
                  Icons.check_rounded,
                  color: AppColors.surface,
                  size: cb * 0.8,
                )
                    : null,
              ),
              SizedBox(width: _Ref.checkboxRight * u),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Warning box
// ---------------------------------------------------------------------------

class _WarningBox extends StatelessWidget {
  const _WarningBox({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    final base = _font(
      _Ref.warnFont * u,
      w: FontWeight.w500,
      c: _warnFg.withOpacity(0.9),
      h: 1.38,
    );
    return Container(
      constraints: BoxConstraints(minHeight: _Ref.warnH * u),
      padding: EdgeInsets.symmetric(vertical: 6 * u),
      decoration: BoxDecoration(
        color: _warnBg,
        borderRadius: BorderRadius.circular(_Ref.warnRadius * u),
        border: Border.all(color: _warnFg.withOpacity(0.18)),
      ),
      child: Row(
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
                      fontSize: _Ref.warnFont * u * 1.12,
                    ),
                  ),
                  TextSpan(
                    text:
                    'If there is immediate danger or a medical '
                        'emergency, follow emergency procedures and local '
                        'protocols. Do not rely on the app as a substitute.',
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
  const _ContinueButton({required this.u, required this.onTap});

  final double u;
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
              builder: (context) => RecommendedInterventionsScreen(),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Continue to Interventions',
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