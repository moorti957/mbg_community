// lib/features/social_worker/practical_language_screen.dart
//
// Practical Language to Use (step 4 of 6) — matches the reference design
// (303 x 607 px screenshot):
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Description
//   • 6-step stepper (steps 1–3 done, step 4 current)
//   • Mint "SITUATION" card with chat icon
//   • 5 phrase cards: mint quote box, phrase text, copy button
//   • Teal "Continue to Next Steps →" button
//
// Font: Poppins via google_fonts (pubspec.yaml:  google_fonts: ^6.2.1).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 303` converts them to logical px.
//
// UPDATE: one equal 14px gap from the left / right screen edge for every
// block (+ gap at top / bottom), fonts ~4% bigger, and cards grow with
// their content (no fixed heights) so text never leaves its box.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/social_worker/next_steps_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens (same palette as the other Social Worker steps)
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 303;

  // Description (title lives in the shared header)
  static double descFont = 9; // was 8.6

  // Stepper
  static double descToStepper = 14;
  static double stepCircle = 20;
  static double stepFont = 9.9; // was 9.5
  static double stepLineH = 1.4;
  static double stepLabelGap = 4;
  static double stepLabelFont = 7.3; // was 7
  static double stepperToCard = 17;

  // Situation card
  static double situationMinH = 57;
  static double situationVPad = 8;
  static double situationRadius = 10;
  static double chatLeft = 13;
  static double chatIcon = 34;
  static double chatToDivider = 13;
  static double situationDividerH = 40;
  static double situationDividerToText = 12;
  static double situationLabel = 7.7; // was 7.4
  static double situationTitle = 11.4; // was 11


  // Page title (app bar ke neeche)
  static double headerToTitle = 13;
  static double pageTitleFont = 16;
  static double titleToDesc = 5;
  // Phrase cards
  static double situationToCards = 13;
  static double cardGap = 8;
  static double cardRadius = 10;
  static double cardPadV = 9;
  static double cardMinH = 48;
  static double boxLeft = 10;
  static double box = 35;
  static double boxH = 32;
  static double boxRadius = 7;
  static double quoteFont = 30;
  static double boxToText = 12;
  static double phraseFont = 9; // was 8.7
  static double copyIcon = 16;
  static double copyRight = 11;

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

final int _currentStep = 3; // 0-based: "Language"

// Clean one-line strings — the card wraps them to fit its width.
final List<String> _phrases = [
  '“I understand that this may feel overwhelming. We can take a moment '
      'and talk through what would feel most helpful right now.”',
  '“Would you prefer to sit here for a moment or move somewhere quieter?”',
  '“I hear that you’re feeling frustrated. Let’s see what options might '
      'work best for you right now.”',
  '“It’s okay to feel upset. I’m here to listen and work with you on '
      'next steps.”',
  '“We can take a few minutes to pause and regroup, then decide together '
      'what to do next.”',
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class PracticalLanguageScreen extends StatelessWidget {
  const PracticalLanguageScreen({super.key});

  // TODO: wire these to AppRouter.
  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _continue(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NextStepsScreen()),
    );
  }

  Future<void> _copy(BuildContext context, String phrase) async {
    await Clipboard.setData(ClipboardData(text: phrase));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Phrase copied'),
          duration: Duration(seconds: 1),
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
                  'Practical Language to Use',
                  style: _font(
                    _Ref.pageTitleFont * u,
                    w: FontWeight.w700,
                    c: AppColors.textPrimary,
                    h: 1.1,
                  ).copyWith(letterSpacing: -0.3 * u),
                ),
                SizedBox(height: _Ref.titleToDesc * u),
                Text(
                  'Sample phrases you may use during the interaction. '
                      'Choose, read, or copy the language that fits the situation.',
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
                for (var i = 0; i < _phrases.length; i++) ...[
                  if (i > 0) SizedBox(height: _Ref.cardGap * u),
                  _PhraseCard(
                    u: u,
                    phrase: _phrases[i],
                    onCopy: () => _copy(context, _phrases[i]),
                  ),
                ],
                SizedBox(height: _Ref.cardsToButton * u),
                _ContinueButton(
                  u: u,
                  label: 'Continue to Next Steps',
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
      padding: EdgeInsets.symmetric(vertical: _Ref.situationVPad * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(_Ref.situationRadius * u),
        border: Border.all(color: AppColors.primary.withOpacity(0.12)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: _Ref.chatLeft * u),
          Icon(
            Icons.sms_outlined,
            color: AppColors.primary,
            size: _Ref.chatIcon * u,
          ),
          SizedBox(width: _Ref.chatToDivider * u),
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
// Phrase card
// ---------------------------------------------------------------------------

class _PhraseCard extends StatelessWidget {
  const _PhraseCard({
    required this.u,
    required this.phrase,
    required this.onCopy,
  });

  final double u;
  final String phrase;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: _Ref.cardMinH * u),
      padding: EdgeInsets.symmetric(vertical: _Ref.cardPadV * u),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(_Ref.cardRadius * u),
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
            decoration: BoxDecoration(
              color: AppColors.primaryBg,
              borderRadius: BorderRadius.circular(_Ref.boxRadius * u),
            ),
            alignment: Alignment.center,
            // Big bold “ glyph, nudged down so it sits centred like the
            // reference (the glyph's ink is at the top of its line box).
            child: Transform.translate(
              offset: Offset(0, _Ref.quoteFont * u * 0.22),
              child: Text(
                '“',
                style: AppTypography.style(
                  fontSize: _Ref.quoteFont * u,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                  height: 1.0,
                ),
              ),
            ),
          ),
          SizedBox(width: _Ref.boxToText * u),
          Expanded(
            child: Text(
              phrase,
              style: _font(
                _Ref.phraseFont * u,
                w: FontWeight.w400,
                c: AppColors.textPrimary,
                h: 1.45,
              ),
            ),
          ),
          SizedBox(width: 6 * u),
          InkResponse(
            onTap: onCopy,
            radius: 16 * u,
            child: Padding(
              padding: EdgeInsets.all(3 * u),
              // Mirrored so the front square sits bottom-left, as in the
              // reference.
              child: Transform.flip(
                flipX: true,
                child: Icon(
                  Icons.copy_rounded,
                  color: AppColors.textBody,
                  size: _Ref.copyIcon * u,
                ),
              ),
            ),
          ),
          SizedBox(width: (_Ref.copyRight - 3) * u),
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