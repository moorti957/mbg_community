// lib/features/home/widgets/hero_banner_carousel.dart

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';

class HeroBannerCarousel extends StatefulWidget {
  final VoidCallback? onExploreTap;

  const HeroBannerCarousel({super.key, this.onExploreTap});

  @override
  State<HeroBannerCarousel> createState() => _HeroBannerCarouselState();
}

class _HeroBannerCarouselState extends State<HeroBannerCarousel> {
  final PageController _controller = PageController();
  Timer? _timer;
  int _current = 0;

  static final _slides = <_HeroSlide>[
    _HeroSlide(
      eyebrow: 'YOUR PRACTICE MATTERS',
      title: 'Support. Learning. Connection.',
      description:
          'Access practical resources, connect with peers, and strengthen your practice.',
      cta: 'Explore Resources',
      image: 'assets/images/man.png',
    ),
    _HeroSlide(
      eyebrow: 'GROW WITH US',
      title: 'Guidance. Growth. Wellness.',
      description:
          'Advance your behavioral health practice with expert-backed content.',
      cta: 'Explore Resources',
      image: 'assets/images/man2.png',
    ),
    _HeroSlide(
      eyebrow: 'STRONGER TOGETHER',
      title: 'Learn. Share. Thrive.',
      description:
          'Join a community of professionals committed to whole-person care.',
      cta: 'Explore Resources',
      image: 'assets/images/man4.png',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 5), (_) {
      if (!mounted || !_controller.hasClients) return;
      final next = (_current + 1) % _slides.length;
      _controller.animateToPage(
        next,
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        height: 200,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              PageView.builder(
                controller: _controller,
                itemCount: _slides.length,
                onPageChanged: (i) {
                  setState(() => _current = i);
                },
                itemBuilder: (_, i) => _HeroSlideView(
                  slide: _slides[i],
                  onCta: widget.onExploreTap,
                ),
              ),

              // Carousel indicators
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.carouselDotsContainer,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(_slides.length, (i) {
                      final active = i == _current;

                      return GestureDetector(
                        onTap: () {
                          _controller.animateToPage(
                            i,
                            duration: Duration(milliseconds: 400),
                            curve: Curves.easeOut,
                          );
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 2),
                          width: active ? 14 : 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: active
                                ? AppColors.groupsJoinText
                                : AppColors.carouselDotInactive,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroSlideView extends StatelessWidget {
  final _HeroSlide slide;
  final VoidCallback? onCta;
  const _HeroSlideView({required this.slide, this.onCta});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Right-side image
        Align(
          alignment: Alignment.centerRight,
          child: FractionallySizedBox(
            widthFactor: 0.6,
            heightFactor: 1.0,
            child: SizedBox.expand(
              child: Image.asset(
                slide.image,
                fit: BoxFit.cover,
                alignment: Alignment.center,
                errorBuilder: (_, __, ___) =>
                    ColoredBox(color: AppColors.carouselDeepGreen),
              ),
            ),
          ),
        ),
        // Left green gradient
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                AppColors.carouselHeaderDark,
                AppColors.carouselGradient95,
                Colors.transparent,
              ],
              stops: [0.0, 0.55, 0.78],
            ),
          ),
        ),
        // Text content
        Padding(
          padding: EdgeInsets.fromLTRB(18, 16, 18, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(slide.eyebrow, style: AppTypography.style(size: 14)),
              SizedBox(height: 6),
              SizedBox(
                width: 220,
                child: Text(slide.title, style: AppTypography.style(size: 14)),
              ),
              SizedBox(height: 6),
              SizedBox(
                width: 220,
                child: Text(
                  slide.description,
                  style: AppTypography.style(size: 14),
                ),
              ),
              SizedBox(height: 12),
              GestureDetector(
                onTap: onCta,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(slide.cta, style: AppTypography.style(size: 14)),
                      SizedBox(width: 6),
                      Icon(
                        Icons.arrow_forward,
                        size: 13,
                        color: AppColors.carouselHeaderDark,
                      ),
                    ],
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

class _HeroSlide {
  final String eyebrow;
  final String title;
  final String description;
  final String cta;
  final String image;
  _HeroSlide({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.cta,
    required this.image,
  });
}
