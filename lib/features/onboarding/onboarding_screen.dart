// lib/features/onboarding/onboarding_screen.dart
//
// Welcome / onboarding screen — matches the "Strengthen Behavioral Health
// Care" reference design (316 x 669 px screenshot).
//
// Layout (top → bottom):
//   • Centered logo (overlaps the top of the photo, which fades to white)
//   • Hero photo with layered waves at its bottom edge:
//       teal ribbon (left) + mint wave (right) + white front wave
//   • Serif heading (2 lines) + short teal underline bar
//   • Description (3 lines, centered)
//   • 3 feature tiles (icon box + label) with thin vertical dividers
//   • "Get Started →" filled button + "Sign In" outlined button
//
// Every size is a reference px from the screenshot. At runtime
// `u = screenWidth / 316` converts them to logical px.

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';

// ---------------------------------------------------------------------------
// Design tokens (tune here — nothing else in the file has magic numbers)
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 316;

  // Header / hero
  static double logoTop = 6;
  static double logoHeight = 74;
  static double logoWidthFraction = 0.30; // of screen width
  static double heroFraction = 0.46; // of available height
  static double minHero = 210;
  static double topFadeFraction = 0.42; // white fade behind logo

  // Content
  static double hPad = 22;
  static double headingFont = 23;
  static double headingLineHeight = 1.12;
  static double headingToBar = 12;
  static double barW = 46;
  static double barH = 3.5;
  static double barToBody = 13;
  static double bodyFont = 11.5;
  static double bodyLineHeight = 1.38;
  static double bodyToFeatures = 14;

  // Feature tiles
  static double tileW = 66;
  static double tileH = 42;
  static double tileRadius = 10;
  static double tileIcon = 27;
  static double tileToLabel = 6;
  static double labelFont = 11.5;
  static double dividerH = 44;

  // Buttons
  static double featuresToButton = 24;
  static double btnHPad = 20;
  static double primaryH = 37;
  static double secondaryH = 33;
  static double btnGap = 10;
  static double primaryFont = 16.5;
  static double secondaryFont = 15.5;
  static double arrow = 21;
  static double arrowGap = 10;
  static double bottomPad = 14; // + system inset

  // Everything below the hero, in ref px (used to shrink hero on short phones)
  static double contentNeed = 330;
}

String _heroAsset = 'assets/images/bat.png'; // replace with your photo
String _logoAsset = 'assets/images/llogo.png';

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _getStarted(BuildContext context) => AppRouter.navigateToLogin(context);

  void _signIn(BuildContext context) => AppRouter.navigateToLogin(context);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.4).toDouble();
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final totalH = constraints.maxHeight;
              final byRatio = totalH * _Ref.heroFraction;
              final byFit = totalH - _Ref.contentNeed * u - bottomInset;
              final heroH = math.max(
                _Ref.minHero * u,
                math.min(byRatio, byFit),
              );

              return SingleChildScrollView(
                physics: ClampingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: totalH),
                  child: IntrinsicHeight(
                    child: Column(
                      children: [
                        SizedBox(
                          height: heroH,
                          width: double.infinity,
                          child: _Hero(u: u, width: width, height: heroH),
                        ),
                        Expanded(
                          child: _Body(
                            u: u,
                            bottomInset: bottomInset,
                            onGetStarted: () => _getStarted(context),
                            onSignIn: () => _signIn(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Hero: photo + waves + top fade + logo
// ---------------------------------------------------------------------------

class _Hero extends StatelessWidget {
  const _Hero({required this.u, required this.width, required this.height});

  final double u;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // 1. Photo (full box — the wave layers cover its bottom edge).
        ClipRect(
          child: Image.asset(
            _heroAsset,
            width: width,
            height: height,
            fit: BoxFit.cover,
            alignment: Alignment(0, 0.15),
            errorBuilder: (_, __, ___) => Container(
              color: AppColors.primary,
              alignment: Alignment.center,
              child: Icon(
                Icons.image_outlined,
                color: AppColors.primary,
                size: 56,
              ),
            ),
          ),
        ),

        // 2. White fade at the top so the logo reads cleanly.
        IgnorePointer(
          child: Align(
            alignment: Alignment.topCenter,
            child: FractionallySizedBox(
              heightFactor: _Ref.topFadeFraction,
              widthFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.surfaceOverlay90,
                      AppColors.surfaceOverlay85,
                      AppColors.surfaceOverlay00,
                    ],
                    stops: [0.0, 0.55, 1.0],
                  ),
                ),
              ),
            ),
          ),
        ),

        // 3. Back wave — deeper teal, only peeks out at the right edge
        //    where it rises above the aqua ribbon.
        IgnorePointer(
          child: ClipPath(
            clipper: _WaveClipper(_Waves.deepTop),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment(0, 0.65),
                  end: Alignment.bottomCenter,
                  colors: [AppColors.primary, AppColors.primary],
                ),
              ),
            ),
          ),
        ),

        // 4. Aqua ribbon — the river-like wave: thick on the left, dips,
        //    thins out over the crest, then dips again on the right.
        IgnorePointer(
          child: ClipPath(
            clipper: _WaveClipper(_Waves.bandTop),
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.primary,
                    AppColors.primary,
                    AppColors.primary,
                  ],
                  stops: [0.0, 0.7, 1.0],
                ),
              ),
            ),
          ),
        ),

        // 5. White front wave (content sits on it).
        IgnorePointer(
          child: ClipPath(
            clipper: _WaveClipper(_Waves.whiteTop),
            child: ColoredBox(color: AppColors.surface),
          ),
        ),

        // 6. Logo, centered on top.
        Positioned(
          top: _Ref.logoTop * u,
          left: 0,
          right: 20,
          height: _Ref.logoHeight * u,
          child: Center(
            child: SizedBox(
              width: width * _Ref.logoWidthFraction,
              child: Image.asset(
                _logoAsset,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => _LogoFallback(u: u),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LogoFallback extends StatelessWidget {
  const _LogoFallback({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.spa_outlined, color: AppColors.primary, size: 44 * u),
          SizedBox(width: 6 * u),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'MILLS\nBERRY\nGILES PLLC',
                style: AppTypography.style(
                  color: AppColors.textPrimary,

                  fontSize: 17 * u,
                  height: 0.95,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 2 * u),
              Text(
                'Behavioral Health Consulting',
                style: AppTypography.style(
                  color: AppColors.textPrimary,
                  fontSize: 7.5 * u,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Body: heading, underline, description, features, buttons
// ---------------------------------------------------------------------------

class _Body extends StatelessWidget {
  const _Body({
    required this.u,
    required this.bottomInset,
    required this.onGetStarted,
    required this.onSignIn,
  });

  final double u;
  final double bottomInset;
  final VoidCallback onGetStarted;
  final VoidCallback onSignIn;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset + _Ref.bottomPad * u),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: _Ref.hPad * u),
            child: Column(
              children: [
                Text(
                  'Strengthen\nBehavioral Health Care',
                  textAlign: TextAlign.center,
                  style: AppTypography.style(
                    fontSize: _Ref.headingFont * u,
                    fontWeight: FontWeight.w700,
                    height: _Ref.headingLineHeight,
                    letterSpacing: -0.4 * u,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: _Ref.headingToBar * u),
                Container(
                  width: _Ref.barW * u,
                  height: _Ref.barH * u,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(_Ref.barH * u),
                  ),
                ),
                SizedBox(height: _Ref.barToBody * u),
                Text(
                  'A practical, easy-to-use tool that helps your team '
                  'deliver better care, remove barriers, and improve '
                  'client outcomes.',
                  textAlign: TextAlign.center,
                  style: AppTypography.style(
                    fontSize: _Ref.bodyFont * u,
                    height: _Ref.bodyLineHeight,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: _Ref.bodyToFeatures * u),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16 * u),
            child: _FeatureRow(u: u),
          ),

          SizedBox(height: _Ref.featuresToButton * u),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: _Ref.btnHPad * u),
            child: Column(
              children: [
                _PrimaryButton(u: u, onPressed: onGetStarted),
                SizedBox(height: _Ref.btnGap * u),
                _SecondaryButton(u: u, onPressed: onSignIn),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Feature tiles
// ---------------------------------------------------------------------------

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    final iconSize = _Ref.tileIcon * u;
    final divider = Container(
      width: 1,
      height: _Ref.dividerH * u,
      color: AppColors.divider,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: _FeatureTile(
            u: u,
            label: 'Support\nYour Team',
            icon: Icon(
              Icons.groups_outlined,
              color: AppColors.white,
              size: iconSize,
            ),
          ),
        ),
        divider,
        Expanded(
          child: _FeatureTile(
            u: u,
            label: 'Improve\nOutcomes',
            icon: CustomPaint(
              size: Size.square(iconSize),
              painter: _GrowthChartPainter(color: AppColors.white),
            ),
          ),
        ),
        divider,
        Expanded(
          child: _FeatureTile(
            u: u,
            label: 'Reduce\nBarriers',
            icon: Icon(
              Icons.verified_user_outlined,
              color: AppColors.white,
              size: iconSize,
            ),
          ),
        ),
      ],
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.u,
    required this.label,
    required this.icon,
  });

  final double u;
  final String label;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: _Ref.tileW * u,
          height: _Ref.tileH * u,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(_Ref.tileRadius * u),
            border: Border.all(color: AppColors.primary, width: 1),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.primary, AppColors.primary],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.08),
                blurRadius: 6 * u,
                offset: Offset(0, 2 * u),
              ),
            ],
          ),
          child: icon,
        ),
        SizedBox(height: _Ref.tileToLabel * u),
        Text(
          label,
          textAlign: TextAlign.center,
          style: AppTypography.style(
            fontSize: _Ref.labelFont * u,
            height: 1.15,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}

/// Outlined bar chart (4 rising bars) with an upward arrow — the
/// "Improve Outcomes" icon.
class _GrowthChartPainter extends CustomPainter {
  _GrowthChartPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.075
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final baseY = s * 0.92;
    final barW = s * 0.13;
    final gap = s * 0.095;
    final heights = [0.22, 0.34, 0.46, 0.58];
    var x = s * 0.08;
    for (final h in heights) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, baseY - s * h, barW, s * h),
          Radius.circular(s * 0.02),
        ),
        stroke,
      );
      x += barW + gap;
    }

    // Trend arrow.
    final line = Path()
      ..moveTo(s * 0.06, s * 0.50)
      ..lineTo(s * 0.36, s * 0.28)
      ..lineTo(s * 0.52, s * 0.38)
      ..lineTo(s * 0.88, s * 0.08);
    canvas.drawPath(line, stroke);
    final head = Path()
      ..moveTo(s * 0.68, s * 0.08)
      ..lineTo(s * 0.88, s * 0.08)
      ..lineTo(s * 0.88, s * 0.28);
    canvas.drawPath(head, stroke);
  }

  @override
  bool shouldRepaint(covariant _GrowthChartPainter old) => old.color != color;
}

// ---------------------------------------------------------------------------
// Buttons
// ---------------------------------------------------------------------------

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.u, required this.onPressed});

  final double u;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(23);
    return SizedBox(
      width: double.infinity,
      height: _Ref.primaryH * u,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primary, AppColors.primaryDeep],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.25),
              blurRadius: 8 * u,
              offset: Offset(0, 3 * u),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: radius,
            onTap: onPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Get Started',
                  style: AppTypography.style(
                    color: AppColors.surface,
                    fontSize: _Ref.primaryFont * u,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.1,
                  ),
                ),
                SizedBox(width: _Ref.arrowGap * u),
                Icon(
                  Icons.arrow_forward_rounded,
                  color: AppColors.surface,
                  size: _Ref.arrow * u,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  const _SecondaryButton({required this.u, required this.onPressed});

  final double u;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: _Ref.secondaryH * u,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          backgroundColor: AppColors.surface,
          side: BorderSide(color: AppColors.primary, width: 1.6 * u),
          shape: StadiumBorder(),
          padding: EdgeInsets.zero,
        ),
        child: Text(
          'Sign In',
          style: AppTypography.style(
            fontSize: _Ref.secondaryFont * u,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Waves
//
// Each edge is a list of points measured pixel-by-pixel from the reference
// screenshot, as fractions of the hero box (x of width, y of height). A
// Catmull-Rom spline runs through them, so the curve is smooth and flowing
// like a river wave — no kinks. To reshape a wave, move a point.
// ---------------------------------------------------------------------------

class _Waves {
  /// Top edge of the aqua ribbon (= visible bottom edge of the photo).
  /// High on the left → dips (~34% across) → crest (~72%) → dips at right.
  static const List<Offset> bandTop = <Offset>[
    Offset(0.00, 0.792),
    Offset(0.11, 0.866),
    Offset(0.22, 0.914),
    Offset(0.34, 0.932),
    Offset(0.46, 0.916),
    Offset(0.57, 0.887),
    Offset(0.72, 0.861),
    Offset(0.82, 0.868),
    Offset(0.90, 0.893),
    Offset(0.95, 0.926),
    Offset(1.00, 0.966),
  ];

  /// Top edge of the white front wave (= bottom edge of the ribbon).
  /// Runs parallel to [bandTop]: ribbon is thick on the left and thin
  /// over the crest.
  static const List<Offset> whiteTop = <Offset>[
    Offset(0.00, 0.880),
    Offset(0.11, 0.928),
    Offset(0.22, 0.954),
    Offset(0.33, 0.960),
    Offset(0.46, 0.933),
    Offset(0.60, 0.893),
    Offset(0.72, 0.884),
    Offset(0.82, 0.898),
    Offset(0.89, 0.926),
    Offset(0.95, 0.966),
    Offset(1.00, 1.000),
  ];

  /// Top edge of the deeper back wave. Hidden behind the ribbon until
  /// ~90% across, then rises above it toward the right edge.
  static const List<Offset> deepTop = <Offset>[
    Offset(0.00, 1.000),
    Offset(0.55, 1.000),
    Offset(0.75, 0.955),
    Offset(0.86, 0.920),
    Offset(0.918, 0.896),
    Offset(0.95, 0.872),
    Offset(0.987, 0.858),
    Offset(1.00, 0.849),
  ];
}

/// Fills everything below a smooth curve through [points].
class _WaveClipper extends CustomClipper<Path> {
  _WaveClipper(this.points);

  final List<Offset> points;

  @override
  Path getClip(Size size) {
    final pts = [
      for (final p in points) Offset(p.dx * size.width, p.dy * size.height),
    ];
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    _addCatmullRom(path, pts);
    return path
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant _WaveClipper oldClipper) =>
      oldClipper.points != points;
}

/// Appends a smooth curve through [pts] (path must already be at pts[0]).
void _addCatmullRom(Path path, List<Offset> pts) {
  for (var i = 0; i < pts.length - 1; i++) {
    final p0 = pts[i == 0 ? 0 : i - 1];
    final p1 = pts[i];
    final p2 = pts[i + 1];
    final p3 = pts[i + 2 < pts.length ? i + 2 : pts.length - 1];
    final c1 = p1 + (p2 - p0) / 6;
    final c2 = p2 - (p3 - p1) / 6;
    path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
  }
}
