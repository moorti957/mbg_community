// lib/features/onboarding/onboarding_screen_complete.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/onboarding/models/onboarding_page_model.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/pagination_dots.dart';
import 'onboarding_controller.dart';

/// Main Onboarding Screen for MBG Community
/// This is the first screen users see when opening the app
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  late final OnboardingController _controller;
  late AnimationController _fadeAnimationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = OnboardingController();

    // Setup fade animation for smooth transitions
    _fadeAnimationController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeAnimationController,
      curve: Curves.easeInOut,
    );

    _fadeAnimationController.forward();

    _controller.addListener(_onControllerUpdate);
  }

  void _onControllerUpdate() {
    // Animate when page changes
    _fadeAnimationController.reset();
    _fadeAnimationController.forward();
    setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    _controller.dispose();
    _fadeAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final screenHeight = screenSize.height;
    final screenWidth = screenSize.width;
    final isSmallDevice = screenHeight < 700;
    final isMediumDevice = screenHeight >= 700 && screenHeight < 800;

    // Set status bar color to match background
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.primaryGreen,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.primaryGreen,
                AppColors.primary,
                AppColors.primary,
              ],
              stops: [0.0, 0.4, 0.8],
            ),
          ),
          child: Column(
            children: [
              // Main content with PageView
              Expanded(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: PageView(
                    controller: _controller.pageController,
                    onPageChanged: (page) {
                      _controller.updatePage(page);
                    },
                    children: _controller.pages.map((page) {
                      return _buildPageContent(
                        page,
                        screenWidth,
                        screenHeight,
                        isSmallDevice,
                      );
                    }).toList(),
                  ),
                ),
              ),

              // Bottom section with pagination and buttons
              _buildBottomSection(
                context,
                screenWidth,
                screenHeight,
                isSmallDevice,
                isMediumDevice,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPageContent(
    OnboardingPageModel page,
    double screenWidth,
    double screenHeight,
    bool isSmallDevice,
  ) {
    final verticalPadding = isSmallDevice ? 8.0 : 16.0;
    final horizontalPadding = screenWidth * 0.08;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Logo with constrained height
          _buildLogo(screenWidth, isSmallDevice),

          SizedBox(height: isSmallDevice ? 12.0 : 20.0),

          // 3D Illustration
          Expanded(
            flex: isSmallDevice ? 3 : 4,
            child: _buildIllustration(
              page,
              screenWidth,
              screenHeight,
              isSmallDevice,
            ),
          ),

          SizedBox(height: isSmallDevice ? 16.0 : 24.0),

          // Heading
          _buildHeading(page.title, isSmallDevice),

          SizedBox(height: isSmallDevice ? 8.0 : 12.0),

          // Description
          _buildDescription(page.description, isSmallDevice),

          // Add some bottom spacing for balance
          SizedBox(height: isSmallDevice ? 8.0 : 12.0),
        ],
      ),
    );
  }

  Widget _buildLogo(double screenWidth, bool isSmallDevice) {
    double logoHeight = isSmallDevice ? 40.0 : 55.0;

    return Container(
      height: logoHeight,
      constraints: BoxConstraints(maxWidth: screenWidth * 0.7),
      child: Image.asset(
        'assets/images/mbg_logo_white.png',
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          // Development fallback - shows brand text
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.eco_rounded, color: AppColors.surface, size: 32.0),
              SizedBox(height: 4.0),
              Text(
                'MBG',
                style: AppTypography.style(
                  color: AppColors.surface,
                  fontSize: 18.0,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildIllustration(
    OnboardingPageModel page,
    double screenWidth,
    double screenHeight,
    bool isSmallDevice,
  ) {
    // Responsive illustration sizing
    double illustrationHeight;
    if (isSmallDevice) {
      illustrationHeight = screenHeight * 0.28;
    } else if (screenHeight < 800) {
      illustrationHeight = screenHeight * 0.32;
    } else {
      illustrationHeight = screenHeight * 0.37;
    }

    // Safety caps
    illustrationHeight = illustrationHeight.clamp(130.0, 330.0);

    return Container(
      constraints: BoxConstraints(
        maxHeight: illustrationHeight,
        maxWidth: screenWidth * 0.85,
      ),
      child: Image.asset(
        page.imageAsset!,
        fit: BoxFit.contain,
        alignment: Alignment.center,
        errorBuilder: (context, error, stackTrace) {
          // Development fallback - shows placeholder
          return Container(
            width: screenWidth * 0.75,
            height: illustrationHeight,
            decoration: BoxDecoration(
              color: AppColors.primaryGreenLight.withOpacity(0.3),
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Icon(
              Icons.people_alt_rounded,
              color: AppColors.surface,
              size: 60.0,
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeading(String title, bool isSmallDevice) {
    return Text(
      title,
      style: AppTypography.headingLarge(
        fontSize: isSmallDevice ? 22.0 : 28.0,
        color: AppColors.surface,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildDescription(String description, bool isSmallDevice) {
    return Text(
      description,
      style: AppTypography.bodyLarge(fontSize: isSmallDevice ? 14.0 : 16.0),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildBottomSection(
    BuildContext context,
    double screenWidth,
    double screenHeight,
    bool isSmallDevice,
    bool isMediumDevice,
  ) {
    final bottomPadding = isSmallDevice ? 16.0 : (isMediumDevice ? 24.0 : 32.0);

    return Container(
      padding: EdgeInsets.only(
        bottom: bottomPadding,
        left: screenWidth * 0.08,
        right: screenWidth * 0.08,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Pagination dots with smooth animation
          AnimatedSwitcher(
            duration: Duration(milliseconds: 300),
            child: PaginationDots(
              key: ValueKey<int>(_controller.currentPage),
              totalPages: _controller.pages.length,
              currentPage: _controller.currentPage,
              activeColor: AppColors.onboardingActiveDot,
              inactiveColor: AppColors.onboardingInactiveDot,
              dotSize: isSmallDevice ? 6.0 : 8.0,
              activeDotSize: isSmallDevice ? 18.0 : 24.0,
              spacing: isSmallDevice ? 6.0 : 8.0,
            ),
          ),

          SizedBox(height: isSmallDevice ? 16.0 : 24.0),

          // Get Started Button
          Hero(
            tag: 'get_started_button',
            child: PrimaryButton(
              text: 'Get Started',
              onPressed: () => _controller.goToNextPage(context),
              height: isSmallDevice ? 48.0 : 56.0,
              borderRadius: 30.0,
            ),
          ),

          SizedBox(height: isSmallDevice ? 12.0 : 16.0),

          // Login Link with haptic feedback
          GestureDetector(
            onTap: () {
              if (Theme.of(context).platform == TargetPlatform.iOS) {
                HapticFeedback.lightImpact();
              }

              _controller.goToLogin(context);
            },
            child: _buildLoginLink(isSmallDevice),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginLink(bool isSmallDevice) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: AppTypography.linkText(fontSize: isSmallDevice ? 13.0 : 14.0),
        children: [
          TextSpan(
            text: 'Already have an account? ',
            style: AppTypography.style(
              color: AppColors.loginLinkText,
              fontWeight: FontWeight.w400,
            ),
          ),
          TextSpan(
            text: 'Log In',
            style: AppTypography.style(
              color: AppColors.loginLinkHighlight,
              fontWeight: FontWeight.w600,
              fontSize: isSmallDevice ? 13.0 : 14.0,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.loginLinkHighlight.withOpacity(0.6),
              decorationThickness: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
