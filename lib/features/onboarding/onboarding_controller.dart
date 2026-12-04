import 'package:flutter/material.dart';

import 'models/onboarding_page_model.dart';
import '../../core/navigation/app_router.dart';

class OnboardingController extends ChangeNotifier {
  final PageController pageController = PageController(initialPage: 0);

  int _currentPage = 0;

  int get currentPage => _currentPage;

  final List<OnboardingPageModel> pages = [
    OnboardingPageModel(
      title: 'Join a Supportive\nCommunity',
      description:
          'Connect with behavioral health professionals, share experiences, and learn from one another.',
      imageAsset: 'assets/images/man.png',
    ),
    OnboardingPageModel(
      title: 'Access Practical\nTools & Resources',
      description:
          'Find practical tools, case vignettes, guides, and resources for your everyday practice.',
      imageAsset: 'assets/images/man2.png',
    ),
    OnboardingPageModel(
      title: 'Grow Your\nProfessional Skills',
      description:
          'Discover helpful insights and build your confidence with resources designed for behavioral health professionals.',
      imageAsset: 'assets/images/man4.png',
    ),
  ];

  void updatePage(int page) {
    if (page < 0 || page >= pages.length) return;

    _currentPage = page;
    notifyListeners();
  }

  void goToNextPage(BuildContext context) {
    if (_currentPage < pages.length - 1) {
      pageController.nextPage(
        duration: Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      AppRouter.navigateToLogin(context);
    }
  }

  void goToLogin(BuildContext context) {
    AppRouter.navigateToLogin(context);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
