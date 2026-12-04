// lib/features/social_worker/template_copied_screen.dart
//
// Template Copied! — confirmation screen, matches the reference design
// (308 x 615 px screenshot):
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Illustration (drawn in code): mint blob, document, check badge,
//     small dots and "sparkle" strokes
//   • Bold "Template Copied!" + navy centered description
//   • Mint "Next Steps" tip card with light-bulb icon
//   • Teal "Copy Again" button + outlined "Back to Home" button
//
// Font: Poppins via google_fonts (pubspec.yaml:  google_fonts: ^6.2.1).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 308` converts them to logical px.
//
// Usage:
//   Navigator.of(context).push(MaterialPageRoute(
//     builder: (_) => TemplateCopiedScreen(templateText: dapTemplate),
//   ));

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/resources/resources_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens (same palette as the other Social Worker screens)
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 308;

  // Page title (app bar ke neeche)
  static double headerToTitle = 13;
  static double pageTitleFont = 16;
  // Illustration box (ref px; drawn by _IllustrationPainter)
  static double backToArt = 20;
  static double artH = 185;

  // Text
  static double artToTitle = 8;
  static double titleFont = 20.5;
  static double titleToDesc = 9;
  static double descFont = 10.2;
  static double hPad = 11;

  // Tip card
  static double descToTip = 19;
  static double tipH = 73;
  static double tipRadius = 10;
  static double bulbLeft = 18;
  static double bulb = 30;
  static double bulbToDivider = 17;
  static double tipDividerH = 50;
  static double tipDividerToText = 14;
  static double tipTitle = 10.4;
  static double tipText = 7.8;

  // Buttons
  static double tipToButtons = 25;
  static double buttonH = 36;
  static double buttonGap = 12;
  static double buttonFont = 12.4;
  static double buttonIcon = 19;
  static double buttonIconGap = 9;
  static double outlineW = 1.6;

  static double bottomPad = 20;
}

TextStyle _font(
    double size, {
      FontWeight w = FontWeight.w400,
      Color? c,
      double h = 1.25,
    }) => AppTypography.style(fontSize: size, fontWeight: w, color: c, height: h);

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class TemplateCopiedScreen extends StatelessWidget {
  const TemplateCopiedScreen({super.key, this.templateText});

  /// The template that was copied — "Copy Again" copies it once more.
  final String? templateText;

  Future<void> _copyAgain(BuildContext context) async {
    final text = templateText;
    if (text != null) {
      await Clipboard.setData(ClipboardData(text: text));
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Template copied to clipboard'),
          duration: Duration(seconds: 1),
        ),
      );
  }

  // TODO: wire these to AppRouter.
  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  // Back to the first route (home). Swap for your AppRouter home route
  // if home is not the first route in the stack.
  void _backToHome(BuildContext context) {
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.45).toDouble();
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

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
            padding: EdgeInsets.only(bottom: bottomInset + _Ref.bottomPad * u),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Shared header, placed with the same padding as every
                // other screen (this page's body is full-width for the art).
                Padding(
                  padding: MbgAppHeader.pagePadding(
                    context,
                    bottom: 0,
                  ).copyWith(bottom: 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MbgAppHeader(
                        title: '',
                        onBell: () => _snack(context, 'Notifications'),
                        onProfile: () => _snack(context, 'Profile'),
                      ),
                      SizedBox(height: _Ref.headerToTitle * u),
                      Text(
                        'Documentation',
                        style: _font(
                          _Ref.pageTitleFont * u,
                          w: FontWeight.w700,
                          c: AppColors.textPrimary,
                          h: 1.1,
                        ).copyWith(letterSpacing: -0.3 * u),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: _Ref.backToArt * u),
                SizedBox(
                  height: _Ref.artH * u,
                  child: CustomPaint(painter: _IllustrationPainter(u)),
                ),
                SizedBox(height: _Ref.artToTitle * u),
                Text(
                  'Template Copied!',
                  textAlign: TextAlign.center,
                  style: _font(
                    _Ref.titleFont * u,
                    w: FontWeight.w700,
                    c: AppColors.textPrimary,
                    h: 1.1,
                  ).copyWith(letterSpacing: -0.3 * u),
                ),
                SizedBox(height: _Ref.titleToDesc * u),
                Text(
                  'Your DAP or SOAP template has been\n'
                      'successfully copied to your clipboard.',
                  textAlign: TextAlign.center,
                  style: _font(
                    _Ref.descFont * u,
                    w: FontWeight.w400,
                    c: AppColors.textBody,
                    h: 1.55,
                  ),
                ),
                SizedBox(height: _Ref.descToTip * u),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: _Ref.hPad * u),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _TipCard(u: u),
                      SizedBox(height: _Ref.tipToButtons * u),
                      _FilledButton(
                        u: u,
                        icon: Icons.content_paste_rounded,
                        label: 'Copy Again',
                        onTap: () => _copyAgain(context),
                      ),
                      SizedBox(height: _Ref.buttonGap * u),
                      _OutlinedButton(
                        u: u,
                        icon: Icons.home_outlined,
                        label: 'Back to Home',
                        onTap: () => Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (_) => ResourcesScreen()),
                              (route) => false,
                        ),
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
// Illustration
// ---------------------------------------------------------------------------

/// Everything is drawn in reference px (308-wide screen), with the box's
/// top at y = 50 of the screenshot; `u` scales it to the real width.
class _IllustrationPainter extends CustomPainter {
  _IllustrationPainter(this.u);

  final double u;

  @override
  void paint(Canvas canvas, Size size) {
    // Center the 308-wide drawing horizontally in whatever width we get.
    final dx = (size.width - _Ref.width * u) / 2;
    canvas.save();
    canvas.translate(dx, 0);
    canvas.scale(u);
    canvas.translate(0, -50); // ref y = 50 is the top of this box

    // Soft mint background shapes.
    final fill = Paint()..color = AppColors.primaryBg;

    // Main soft blob
    final blob = Path()
      ..moveTo(150, 62)
      ..cubicTo(190, 58, 214, 92, 236, 110)
      ..cubicTo(262, 132, 262, 186, 238, 208)
      ..cubicTo(214, 230, 168, 226, 140, 224)
      ..cubicTo(100, 222, 66, 214, 54, 186)
      ..cubicTo(42, 158, 62, 132, 80, 112)
      ..cubicTo(100, 90, 116, 64, 150, 62)
      ..close();
    canvas.drawPath(blob, fill);

    // Small dots / blobs around it
    canvas.drawCircle(Offset(72, 95), 10, fill);
    canvas.drawCircle(Offset(250, 196), 9, fill);
    canvas.drawPath(
      Path()
        ..moveTo(52, 200)
        ..quadraticBezierTo(62, 194, 76, 204)
        ..quadraticBezierTo(82, 212, 70, 213)
        ..quadraticBezierTo(54, 213, 52, 200)
        ..close(),
      fill,
    );

    final teal = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.2
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    // Document (white page, teal outline, folded corner)
    const double l = 111.0;
    const double t = 96.0;
    const double r = 200.0;
    const double b = 197.0;
    const double fold = 20.0;
    final page = Path()
      ..moveTo(l + 8, t)
      ..lineTo(r - fold, t)
      ..lineTo(r, t + fold)
      ..lineTo(r, b - 8)
      ..quadraticBezierTo(r, b, r - 8, b)
      ..lineTo(l + 8, b)
      ..quadraticBezierTo(l, b, l, b - 8)
      ..lineTo(l, t + 8)
      ..quadraticBezierTo(l, t, l + 8, t)
      ..close();
    canvas.drawPath(page, Paint()..color = AppColors.surface);
    canvas.drawPath(page, teal);
    canvas.drawPath(
      Path()
        ..moveTo(r - fold, t)
        ..lineTo(r - fold, t + fold - 3)
        ..quadraticBezierTo(r - fold, t + fold, r - fold + 3, t + fold)
        ..lineTo(r, t + fold)
        ..close(),
      Paint()..color = AppColors.primary.withOpacity(0.25),
    );

    // Text lines on the page
    final line = Paint()
      ..color = AppColors.primary.withOpacity(0.35)
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(129, 123), Offset(170, 123), line);
    canvas.drawLine(Offset(129, 139), Offset(182, 139), line);
    canvas.drawLine(Offset(129, 155), Offset(170, 155), line);
    canvas.drawLine(Offset(129, 171), Offset(151, 171), line);

    // Check badge (white ring + teal disc + white tick)
    const Offset c = Offset(198, 173);
    canvas.drawCircle(c, 27.5, Paint()..color = AppColors.surface);
    canvas.drawCircle(c, 23.5, Paint()..color = AppColors.primary);
    canvas.drawPath(
      Path()
        ..moveTo(187, 174)
        ..lineTo(195, 182)
        ..lineTo(210, 167),
      Paint()
        ..color = AppColors.surface
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Sparkle strokes (top-right)
    final spark = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3.4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(226, 67), Offset(221, 84), spark);
    canvas.drawLine(Offset(247, 80), Offset(233, 92), spark);
    canvas.drawLine(Offset(238, 104), Offset(256, 105), spark);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _IllustrationPainter old) => old.u != u;
}

// ---------------------------------------------------------------------------
// Tip card
// ---------------------------------------------------------------------------

class _TipCard extends StatelessWidget {
  const _TipCard({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: _Ref.tipH * u),
      padding: EdgeInsets.symmetric(vertical: 10 * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(_Ref.tipRadius * u),
        border: Border.all(color: AppColors.primary.withOpacity(0.12)),
      ),
      child: Row(
        children: [
          SizedBox(width: _Ref.bulbLeft * u),
          Icon(
            Icons.lightbulb_outline_rounded,
            color: AppColors.primary,
            size: _Ref.bulb * u,
          ),
          SizedBox(width: _Ref.bulbToDivider * u),
          Container(
            width: 1.3 * u,
            height: _Ref.tipDividerH * u,
            color: AppColors.primary.withOpacity(0.25),
          ),
          SizedBox(width: _Ref.tipDividerToText * u),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Next Steps',
                    style: _font(
                      _Ref.tipTitle * u,
                      w: FontWeight.w700,
                      c: AppColors.textPrimary,
                      h: 1.2,
                    ).copyWith(letterSpacing: -0.2 * u),
                  ),
                  SizedBox(height: 3 * u),
                  Text(
                    'Paste the template into your notes,\n'
                        'customize it as needed, and start documenting.',
                    softWrap: false,
                    style: _font(
                      _Ref.tipText * u,
                      w: FontWeight.w400,
                      c: AppColors.textBody,
                      h: 1.4,
                    ),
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
// Buttons
// ---------------------------------------------------------------------------

class _FilledButton extends StatelessWidget {
  const _FilledButton({
    required this.u,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final double u;
  final IconData icon;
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
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: AppColors.surface, size: _Ref.buttonIcon * u),
              SizedBox(width: _Ref.buttonIconGap * u),
              Text(
                label,
                style: _font(
                  _Ref.buttonFont * u,
                  w: FontWeight.w600,
                  c: AppColors.surface,
                  h: 1.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OutlinedButton extends StatelessWidget {
  const _OutlinedButton({
    required this.u,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final double u;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final shape = StadiumBorder(
      side: BorderSide(color: AppColors.primary, width: _Ref.outlineW * u),
    );
    return SizedBox(
      height: _Ref.buttonH * u,
      child: Material(
        color: AppColors.surface,
        shape: shape,
        child: InkWell(
          customBorder: shape,
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: AppColors.primary,
                size: _Ref.buttonIcon * u * 1.1,
              ),
              SizedBox(width: _Ref.buttonIconGap * u),
              Text(
                label,
                style: _font(
                  _Ref.buttonFont * u,
                  w: FontWeight.w600,
                  c: AppColors.primary,
                  h: 1.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}