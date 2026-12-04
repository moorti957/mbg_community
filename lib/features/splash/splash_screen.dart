import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';

import '../../core/network/auth_storage.dart';
import '../../core/navigation/app_router.dart';

/// Animated brand splash, built entirely with Flutter animation APIs.
///
/// Timeline (one master controller, 3000 ms):
///   0    – 250  ms  pure black, logo hidden
///   250  – 1100 ms  logo fade-in, scale 0.88 → 1.0, rise 28 → 0 px (ease-out)
///   250  – 1100 ms  background black → white (ease-in-out), bars follow
///   250  – 1100 ms  soft glow behind the logo, peaks early, gone before white
///   900  – 1550 ms  tagline fade + small rise
///   1250 – 2050 ms  light sweep across the logo artwork only
///   2050 – 3000 ms  static hold on white, then navigate
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  static final String _logoAsset = 'assets/images/logo.png';

  /// Intrinsic aspect ratio of mbg_logo.png (1499 × 737).
  static final double _logoAspectRatio = 1499 / 737;

  static final int _totalMs = 3000;

  late final AnimationController _intro;
  late final Future<bool> _sessionFuture;

  late final Animation<double> _logoOpacity;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoRise;
  late final Animation<Color?> _background;
  late final Animation<double> _glow;
  late final Animation<double> _taglineOpacity;
  late final Animation<double> _taglineRise;
  late final Animation<double> _sweep;

  bool _started = false;
  bool _navigating = false;

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      _overlayStyleFor(AppColors.textPrimary),
    );

    _sessionFuture = _readSession();

    _intro = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: _totalMs),
    )..addStatusListener(_onIntroStatus);

    final reveal = _interval(250, 1100, Curves.easeOutCubic);

    _logoOpacity = _interval(250, 950, Curves.easeOut);
    _logoScale = Tween<double>(begin: 0.88, end: 1.0).animate(reveal);
    _logoRise = Tween<double>(begin: 28, end: 0).animate(reveal);

    _background = ColorTween(
      begin: AppColors.textPrimary,
      end: AppColors.white,
    ).animate(_interval(250, 1100, Curves.easeInOut));

    // 0 → 1 → 0 bell: glow is visible only while the background is dark.
    _glow = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 0.0,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 0.0,
        ).chain(CurveTween(curve: Curves.easeIn)),
        weight: 60,
      ),
    ]).animate(_interval(250, 1100, Curves.linear));

    final tagline = _interval(900, 1550, Curves.easeOutCubic);
    _taglineOpacity = tagline;
    _taglineRise = Tween<double>(begin: 10, end: 0).animate(tagline);

    _sweep = _interval(1250, 2050, Curves.easeInOutSine);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_started) return;
    _started = true;

    // Decode the logo before the reveal so the first visible frame is sharp.
    precacheImage(
      AssetImage(_logoAsset),
      context,
      onError: (error, stackTrace) =>
          debugPrint('Splash logo precache error: $error'),
    ).whenComplete(() {
      if (mounted) _intro.forward();
    });
  }

  Animation<double> _interval(int startMs, int endMs, Curve curve) {
    return CurvedAnimation(
      parent: _intro,
      curve: Interval(startMs / _totalMs, endMs / _totalMs, curve: curve),
    );
  }

  void _onIntroStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _navigateNext();
    }
  }

  Future<bool> _readSession() async {
    try {
      return await AuthStorage.isLoggedIn();
    } catch (e) {
      debugPrint('Session error: $e');
      return false;
    }
  }

  Future<void> _navigateNext() async {
    if (!mounted || _navigating) return;

    _navigating = true;

    final isLoggedIn = await _sessionFuture;

    if (!mounted) return;

    if (isLoggedIn) {
      AppRouter.navigateToHomeAndClearStack(context);
    } else {
      AppRouter.navigateToOnboardingAndClearStack(context);
    }
  }

  SystemUiOverlayStyle _overlayStyleFor(Color color) {
    final isLight = color.computeLuminance() > 0.5;
    final iconBrightness = isLight ? Brightness.dark : Brightness.light;

    return SystemUiOverlayStyle(
      statusBarColor: color,
      systemNavigationBarColor: color,
      systemNavigationBarDividerColor: color,
      statusBarIconBrightness: iconBrightness,
      statusBarBrightness: isLight ? Brightness.light : Brightness.dark,
      systemNavigationBarIconBrightness: iconBrightness,
      systemStatusBarContrastEnforced: false,
      systemNavigationBarContrastEnforced: false,
    );
  }

  /// Narrow diagonal highlight band; applied with srcATop so it only lights
  /// the logo's own pixels (transparent areas stay untouched — no rectangle).
  Shader _sweepShader(Rect bounds) {
    final t = _sweep.value;
    final active = t > 0 && t < 1;
    final centre = -0.25 + 1.5 * t;
    const half = 0.12;

    double clamp01(double v) => v.clamp(0.0, 1.0).toDouble();
    final s0 = clamp01(centre - half);
    final s1 = clamp01(centre).clamp(s0, 1.0).toDouble();
    final s2 = clamp01(centre + half).clamp(s1, 1.0).toDouble();

    return LinearGradient(
      begin: Alignment(-1.0, -0.35),
      end: Alignment(1.0, 0.35),
      colors: [
        AppColors.surfaceOverlay00,
        Color.fromRGBO(255, 255, 255, active ? 0.38 : 0.0),
        AppColors.surfaceOverlay00,
      ],
      stops: [s0, s1, s2],
    ).createShader(bounds);
  }

  @override
  Widget build(BuildContext context) {
    final logo = Image.asset(
      _logoAsset,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      gaplessPlayback: true,
    );

    return AnimatedBuilder(
      animation: _intro,
      builder: (context, _) {
        final background = _background.value ?? AppColors.textPrimary;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: _overlayStyleFor(background),
          child: Scaffold(
            backgroundColor: background,
            body: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final height = constraints.maxHeight;

                  // Logo: 78% of width, capped for tablets and short screens.
                  double logoWidth = width * 0.78;
                  if (logoWidth > 440) logoWidth = 440;
                  final maxByHeight = height * 0.34 * _logoAspectRatio;
                  if (logoWidth > maxByHeight) logoWidth = maxByHeight;
                  final logoHeight = logoWidth / _logoAspectRatio;

                  final fontSize = width < 360
                      ? 10.5
                      : width < 420
                      ? 11.5
                      : 13.0;

                  return Center(
                    child: SingleChildScrollView(
                      physics: NeverScrollableScrollPhysics(),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: logoWidth,
                            height: logoHeight,
                            child: Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.center,
                              children: [
                                // Soft glow (only perceptible on dark bg).
                                Positioned(
                                  left: -logoWidth * 0.18,
                                  right: -logoWidth * 0.18,
                                  top: -logoHeight * 0.45,
                                  bottom: -logoHeight * 0.45,
                                  child: IgnorePointer(
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        gradient: RadialGradient(
                                          radius: 0.62,
                                          colors: [
                                            Color.fromRGBO(
                                              214,
                                              236,
                                              228,
                                              0.20 * _glow.value,
                                            ),
                                            AppColors.white,
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Transform.translate(
                                  offset: Offset(0, _logoRise.value),
                                  child: ScaleTransition(
                                    scale: _logoScale,
                                    child: FadeTransition(
                                      opacity: _logoOpacity,
                                      child: ShaderMask(
                                        blendMode: BlendMode.srcATop,
                                        shaderCallback: _sweepShader,
                                        child: SizedBox.expand(child: logo),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: height * 0.05),
                          // Space is always reserved: no layout shift.
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.08,
                            ),
                            child: Transform.translate(
                              offset: Offset(0, _taglineRise.value),
                              child: FadeTransition(
                                opacity: _taglineOpacity,
                                child: Text(
                                  'BEHAVIORAL HEALTH CONSULTING | '
                                  'TRAUMA-INFORMED | EVIDENCE-BASED',
                                  textAlign: TextAlign.center,
                                  style: AppTypography.style(
                                    color: AppColors.primary,
                                    fontSize: fontSize,
                                    fontWeight: FontWeight.w600,
                                    height: 1.6,
                                    letterSpacing: fontSize * 0.09,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _intro.removeStatusListener(_onIntroStatus);
    _intro.dispose();
    super.dispose();
  }
}
