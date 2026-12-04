import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static Color teal = AppColors.primary;
  static Color mint = AppColors.primary;
  static Color dark = AppColors.primary;
  static Color gray = AppColors.primary;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final screenHeight = constraints.maxHeight;
            final screenWidth = constraints.maxWidth;

            final headerHeight = screenHeight * 0.145;
            final heroHeight = screenHeight * 0.425;

            return Column(
              children: [
                // Header
                SizedBox(
                  height: headerHeight,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Image.asset(
                            'assets/images/mills_berry_giles_logo.png',
                            alignment: Alignment.centerLeft,
                            fit: BoxFit.contain,
                            height: headerHeight * 0.76,
                            errorBuilder: (_, __, ___) {
                              return Text(
                                'MILLS BERRY\nGILES PLLC',
                                style: AppTypography.style(
                                  fontSize: 17,
                                  height: 0.95,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              );
                            },
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                            foregroundColor: teal,
                            padding: EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 8,
                            ),
                          ),
                          child: Text(
                            'Skip',
                            style: AppTypography.style(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Hero image with flowing curved layers
                SizedBox(
                  width: screenWidth,
                  height: heroHeight,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Mint shape behind the photograph
                      ClipPath(
                        clipper: BackMintClipper(),
                        child: Container(color: mint),
                      ),

                      // Main photograph and curved masks
                      ClipPath(
                        clipper: HeroImageClipper(),
                        child: Image.asset(
                          'assets/images/behavioral_health_meeting.jpg',
                          width: screenWidth,
                          height: heroHeight,
                          fit: BoxFit.cover,
                          alignment: Alignment(0, -0.15),
                          errorBuilder: (_, __, ___) {
                            return Container(
                              color: AppColors.primary,
                              alignment: Alignment.center,
                              child: Icon(
                                Icons.people_alt_outlined,
                                size: 70,
                                color: teal,
                              ),
                            );
                          },
                        ),
                      ),

                      // White organic bottom overlay
                      Positioned.fill(
                        child: IgnorePointer(
                          child: ClipPath(
                            clipper: BottomWhiteClipper(),
                            child: Container(color: AppColors.surface),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Content
                Expanded(
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ClipPath(
                          clipper: ContentMintClipper(),
                          child: Container(color: mint),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.fromLTRB(23, 2, 23, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Step badge
                            Container(
                              width: 74,
                              height: 23,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: mint,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '01 OF 03',
                                style: AppTypography.style(
                                  color: teal,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ),

                            SizedBox(height: 14),

                            Text(
                              'Join a Supportive\nCommunity',
                              style: AppTypography.style(
                                color: dark,
                                fontSize: 31,
                                height: 0.99,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -1.15,
                              ),
                            ),

                            SizedBox(height: 13),

                            Text(
                              'Connect with behavioral health\n'
                              'professionals, share experiences,\n'
                              'and learn from one another.',
                              style: AppTypography.style(
                                fontSize: 15,
                                height: 1.27,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w400,
                              ),
                            ),

                            Spacer(),

                            // Page indicators
                            Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  PageDot(active: true),
                                  SizedBox(width: 9),
                                  PageDot(active: false),
                                  SizedBox(width: 9),
                                  PageDot(active: false),
                                ],
                              ),
                            ),

                            SizedBox(height: 13),

                            // Next button
                            SizedBox(
                              width: double.infinity,
                              height: 49,
                              child: ElevatedButton(
                                onPressed: () {
                                  // Navigate to the next onboarding page.
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: teal,
                                  foregroundColor: AppColors.surface,
                                  elevation: 0,
                                  shape: StadiumBorder(),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Next',
                                      style: AppTypography.style(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Icon(Icons.arrow_forward, size: 22),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(height: 27),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// Pagination dot
class PageDot extends StatelessWidget {
  final bool active;

  const PageDot({super.key, required this.active});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 250),
      width: active ? 12 : 11,
      height: active ? 12 : 11,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? OnboardingScreen.teal : OnboardingScreen.gray,
      ),
    );
  }
}

// Curved upper and lower edges of the photograph
class HeroImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, size.height * 0.13);

    path.cubicTo(
      size.width * 0.24,
      size.height * 0.19,
      size.width * 0.48,
      size.height * 0.13,
      size.width,
      0,
    );

    path.lineTo(size.width, size.height * 0.84);

    path.cubicTo(
      size.width * 0.75,
      size.height * 0.91,
      size.width * 0.55,
      size.height * 0.98,
      size.width * 0.35,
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
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

// Mint flowing shape behind the bottom of the image
class BackMintClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, size.height * 0.78);

    path.cubicTo(
      size.width * 0.27,
      size.height * 0.88,
      size.width * 0.62,
      size.height * 0.92,
      size.width,
      size.height * 0.77,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

// White shape overlapping the bottom of the photograph
class BottomWhiteClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, size.height * 0.75);

    path.cubicTo(
      size.width * 0.28,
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
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}

// Subtle mint wave behind the content
class ContentMintClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, 0);

    path.cubicTo(
      size.width * 0.25,
      size.height * 0.015,
      size.width * 0.68,
      size.height * 0.09,
      size.width,
      size.height * 0.14,
    );

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return false;
  }
}
