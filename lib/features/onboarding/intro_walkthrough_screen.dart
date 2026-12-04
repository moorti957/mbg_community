import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';

import '../../core/navigation/app_router.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/pagination_dots.dart';
import 'models/onboarding_page_model.dart';
import 'onboarding_controller.dart';

class IntroWalkthroughScreen extends StatefulWidget {
  const IntroWalkthroughScreen({super.key});

  @override
  State<IntroWalkthroughScreen> createState() => _IntroWalkthroughScreenState();
}

class _IntroWalkthroughScreenState extends State<IntroWalkthroughScreen> {
  late final OnboardingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = OnboardingController();
    _controller.addListener(_onControllerUpdate);
  }

  void _onControllerUpdate() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    _controller.dispose();
    super.dispose();
  }

  void _skip() {
    AppRouter.navigateToLogin(context);
  }

  void _next() {
    _controller.goToNextPage(context);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isSmall = size.height < 720;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(isSmall),
            Expanded(
              child: PageView.builder(
                controller: _controller.pageController,
                itemCount: _controller.pages.length,
                onPageChanged: _controller.updatePage,
                itemBuilder: (context, index) {
                  return _buildPage(
                    _controller.pages[index],
                    index,
                    size.width,
                    isSmall,
                  );
                },
              ),
            ),
            _buildBottom(isSmall),
            SizedBox(height: 6),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isSmall) {
    return SizedBox(
      height: isSmall ? 78 : 90,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 230,
                  height: 80,
                  fit: BoxFit.contain,
                  alignment: Alignment.centerLeft,
                  errorBuilder: (_, __, ___) => Text(
                    'MILLS\nBERRY GILES PLLC',
                    style: AppTypography.style(
                      color: AppColors.onboardingLogoFallback,

                      fontSize: 19,
                      height: 0.95,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            TextButton(
              onPressed: _skip,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.onboardingTeal,
                padding: EdgeInsets.symmetric(horizontal: 4),
                minimumSize: Size(40, 40),
              ),
              child: Text(
                'Skip',
                style: AppTypography.style(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(
    OnboardingPageModel page,
    int index,
    double screenWidth,
    bool isSmall,
  ) {
    final screenHeight = MediaQuery.sizeOf(context).height;
    final availableHeight =
        screenHeight -
        MediaQuery.of(context).padding.top -
        (isSmall ? 78 : 90) -
        (isSmall ? 100 : 118);

    final heroHeight = (availableHeight * 0.64).clamp(250.0, 430.0).toDouble();

    return SingleChildScrollView(
      physics: ClampingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: screenWidth,
            height: heroHeight,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipPath(
                  clipper: _BackMintClipper(),
                  child: ColoredBox(color: AppColors.onboardingMint),
                ),
                ClipPath(
                  clipper: _HeroImageClipper(),
                  child: Image.asset(
                    page.imageAsset ?? 'assets/images/man2.png',
                    width: screenWidth,
                    height: heroHeight,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.onboardingMint,
                      alignment: Alignment.center,
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        color: AppColors.onboardingTeal,
                        size: 64,
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: ClipPath(
                      clipper: _BottomWhiteClipper(),
                      child: ColoredBox(color: AppColors.surface),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(23, 0, 23, isSmall ? 6 : 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 82,
                  height: 26,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: AppColors.onboardingMint,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${(index + 1).toString().padLeft(2, '0')} OF '
                    '${_controller.pages.length.toString().padLeft(2, '0')}',
                    style: AppTypography.style(
                      color: AppColors.onboardingTeal,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  page.title,
                  textAlign: TextAlign.left,
                  style:
                      AppTypography.headingLarge(
                        fontSize: isSmall ? 32 : 36,
                        color: AppColors.onboardingHeading,
                      ).copyWith(
                        fontWeight: FontWeight.w700,
                        height: 1.08,
                        letterSpacing: -0.7,
                      ),
                ),
                SizedBox(height: 14),
                Text(
                  page.description,
                  textAlign: TextAlign.left,
                  style: AppTypography.bodyLarge(fontSize: isSmall ? 16 : 17)
                      .copyWith(
                        color: AppColors.onboardingDescription,
                        height: 1.4,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottom(bool isSmall) {
    final isLastPage = _controller.currentPage == _controller.pages.length - 1;

    return Padding(
      padding: EdgeInsets.fromLTRB(14, 0, 14, isSmall ? 6 : 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          PaginationDots(
            totalPages: _controller.pages.length,
            currentPage: _controller.currentPage,
            activeColor: AppColors.onboardingTeal,
            inactiveColor: AppColors.onboardingInactive,
            dotSize: 11,
            activeDotSize: 12,
            spacing: 9,
          ),
          SizedBox(height: isSmall ? 10 : 12),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _next,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.onboardingTeal,
                foregroundColor: AppColors.surface,
                elevation: 0,
                shape: StadiumBorder(),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isLastPage ? 'Get Started' : 'Next',
                    style: AppTypography.style(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 12),
                  Icon(Icons.arrow_forward, size: 22),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, size.height * 0.13);
    path.cubicTo(
      size.width * 0.25,
      size.height * 0.19,
      size.width * 0.55,
      size.height * 0.13,
      size.width,
      0,
    );
    path.lineTo(size.width, size.height * 0.84);
    path.cubicTo(
      size.width * 0.77,
      size.height * 0.91,
      size.width * 0.55,
      size.height * 0.99,
      size.width * 0.34,
      size.height * 0.88,
    );
    path.cubicTo(
      size.width * 0.17,
      size.height * 0.80,
      size.width * 0.08,
      size.height * 0.77,
      0,
      size.height * 0.76,
    );
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant _HeroImageClipper oldClipper) => false;
}

class _BackMintClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, size.height * 0.75);
    path.cubicTo(
      size.width * 0.25,
      size.height * 0.86,
      size.width * 0.68,
      size.height * 0.94,
      size.width,
      size.height * 0.77,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant _BackMintClipper oldClipper) => false;
}

class _BottomWhiteClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, size.height * 0.75);
    path.cubicTo(
      size.width * 0.25,
      size.height * 0.79,
      size.width * 0.58,
      size.height * 0.98,
      size.width,
      size.height * 0.87,
    );
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant _BottomWhiteClipper oldClipper) => false;
}
