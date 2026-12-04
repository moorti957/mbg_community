// lib/core/navigation/app_router.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';

// Core
import 'package:mbg_community/core/navigation/main_navigation.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/features/events/screens/register_event_screen.dart';
import 'package:mbg_community/features/profile/my_profile_screen.dart';
import 'package:mbg_community/features/screens/notifications_screen.dart';

// Splash / Onboarding
import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/onboarding/intro_walkthrough_screen.dart';

// Auth
import '../../features/auth/login_screen.dart';
import '../../features/auth/registration_screen.dart';
import '../../features/auth/verify_email_screen.dart';

// Chat
import 'package:mbg_community/features/chat/community_chat_screen.dart';
import 'package:mbg_community/features/chat/chat_detail_screen.dart';

// Community
import '../../features/community/community_details_screen.dart';

// Events
import '../../features/events/screens/events_hub_screen.dart';
import '../../features/events/events_webinars_screen.dart';
import '../../features/events/models/event_model.dart';
import '../../features/events/screens/event_details_screen.dart';

// Groups
import 'package:mbg_community/features/groups/groups_screen.dart';
import 'package:mbg_community/features/groups/group_detail_screen.dart';

// Notifications

import 'package:mbg_community/features/profile/edit_profile_screen.dart';
import 'package:mbg_community/features/profile/customize_profile_screen.dart';
import 'package:mbg_community/features/profile/public_profile_preview_screen.dart';

class AppRouter {
  AppRouter._();

  // ==============================
  // ROUTE CONSTANTS
  // ==============================

  // ==============================
  // ROUTE CONSTANTS
  // ==============================

  static const String onboarding = '/';
  static const String splash = '/splash';
  static const String introWalkthrough = '/intro-walkthrough';

  static const String login = '/login';
  static const String signup = '/signup';
  static const String registration = '/registration';
  static const String verifyEmail = '/verify-email';
  static const String forgotPassword = '/forgot-password';

  static const String mainNavigation = '/main';
  static const String home = '/home';

  static const String chat = '/chat';
  static const String chatDetail = '/chat-detail';

  static const String groups = '/groups';
  static const String groupDetail = '/group-detail';

  static const String communityDetails = '/community-details';

  static const String eventsHub = '/events-hub';
  static const String eventsWebinars = '/events-webinars';
  static const String events = '/events';
  static const String eventDetail = '/event-detail';

  static const String notifications = '/notifications';

  static const String myProfile = '/my-profile';
  static const String editProfile = '/edit-profile';
  static const String customizeProfile = '/customize-profile';
  static const String publicProfilePreview = '/public-profile-preview';
  static const String registerEvent = '/register-event';

  // ==============================
  // ROUTE BUILDER
  // ==============================
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRouter.onboarding:
        return MaterialPageRoute(
          builder: (_) => OnboardingScreen(),
          settings: settings,
        );

      case AppRouter.splash:
        return MaterialPageRoute(
          builder: (_) => SplashScreen(),
          settings: settings,
        );

      case AppRouter.introWalkthrough:
        return MaterialPageRoute(
          builder: (_) => IntroWalkthroughScreen(),
          settings: settings,
        );

      case AppRouter.login:
        return MaterialPageRoute(
          builder: (_) => LoginScreen(),
          settings: settings,
        );

      case AppRouter.registration:
        return MaterialPageRoute(
          builder: (_) => RegistrationScreen(),
          settings: settings,
        );

      case AppRouter.verifyEmail:
        final email = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => VerifyEmailScreen(email: email),
          settings: settings,
        );

      case AppRouter.mainNavigation:
        return MaterialPageRoute(
          builder: (_) => MainNavigation(),
          settings: settings,
        );

      case AppRouter.home:
        return MaterialPageRoute(
          builder: (_) => MainNavigation(initialIndex: 0),
          settings: settings,
        );

      case AppRouter.chat:
        final showBackButton = settings.arguments as bool? ?? false;
        return MaterialPageRoute(
          builder: (_) => CommunityChatScreen(showBackButton: showBackButton),
          settings: settings,
        );

      case AppRouter.chatDetail:
        final chat = settings.arguments as ChatItem?;
        if (chat == null) {
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              body: Center(
                child: Text(
                  'Chat not found',
                  style: AppTypography.bodyMedium(),
                ),
              ),
            ),
            settings: settings,
          );
        }
        return MaterialPageRoute(
          builder: (_) => ChatDetailScreen(chat: chat),
          settings: settings,
        );

      case AppRouter.groups:
        final showBackButton = settings.arguments as bool? ?? false;
        return MaterialPageRoute(
          builder: (_) => GroupsScreen(showBackButton: showBackButton),
          settings: settings,
        );

      case AppRouter.groupDetail:
        final group = settings.arguments as GroupItem?;
        if (group == null) {
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              body: Center(
                child: Text(
                  'Group not found',
                  style: AppTypography.bodyMedium(),
                ),
              ),
            ),
            settings: settings,
          );
        }
        return MaterialPageRoute(
          builder: (_) => GroupDetailScreen(group: group),
          settings: settings,
        );

      case AppRouter.communityDetails:
        final communityId = settings.arguments as int?;
        if (communityId == null) {
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              body: Center(
                child: Text(
                  'Community not found',
                  style: AppTypography.bodyMedium(),
                ),
              ),
            ),
            settings: settings,
          );
        }
        return MaterialPageRoute(
          builder: (_) => CommunityDetailsScreen(communityId: communityId),
          settings: settings,
        );

      case AppRouter.eventsHub:
        return MaterialPageRoute(
          builder: (_) => EventsHubScreen(),
          settings: settings,
        );

      case AppRouter.eventsWebinars:
        final showBackButton = settings.arguments as bool? ?? false;
        return MaterialPageRoute(
          builder: (_) => EventsWebinarsScreen(showBackButton: showBackButton),
          settings: settings,
        );

      case AppRouter.registerEvent:
        final event = settings.arguments as EventModel?;
        if (event == null) {
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              body: Center(
                child: Text(
                  'Event not found',
                  style: AppTypography.bodyMedium(),
                ),
              ),
            ),
            settings: settings,
          );
        }
        return MaterialPageRoute(
          builder: (_) => RegisterEventScreen(event: event),
          settings: settings,
        );
      case AppRouter.eventDetail:
        final event = settings.arguments as EventModel?;
        if (event == null) {
          return MaterialPageRoute(
            builder: (_) => Scaffold(
              body: Center(
                child: Text(
                  'Event not found',
                  style: AppTypography.bodyMedium(),
                ),
              ),
            ),
            settings: settings,
          );
        }
        return MaterialPageRoute(
          builder: (_) => EventDetailsScreen(event: event),
          settings: settings,
        );

      case AppRouter.notifications:
        return MaterialPageRoute(
          builder: (_) => NotificationsScreen(),
          settings: settings,
        );

      case AppRouter.myProfile:
        return MaterialPageRoute(
          builder: (_) => ProfileScreen(),
          settings: settings,
        );

      case AppRouter.editProfile:
        return MaterialPageRoute(
          builder: (_) => EditProfileScreen(),
          settings: settings,
        );

      case AppRouter.customizeProfile:
        return MaterialPageRoute(
          builder: (_) => CustomizeProfileScreen(),
          settings: settings,
        );

      case AppRouter.publicProfilePreview:
        return MaterialPageRoute(
          builder: (_) => PublicProfilePreviewScreen(),
          settings: settings,
        );

      case AppRouter.forgotPassword:
        return MaterialPageRoute(
          builder: (_) => _ForgotPasswordPlaceholder(),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) => OnboardingScreen(),
          settings: settings,
        );
    }
  }

  // ==============================
  // NAVIGATION HELPERS
  // ==============================

  /// Poore app ka (root) navigator — bottom-nav tabs ke bahar.
  /// Login / logout / home jaise stack-clearing kaamon ke liye.
  static NavigatorState _root(BuildContext context) =>
      Navigator.of(context, rootNavigator: true);

  // Auth
  static void navigateToLogin(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.login);

  static void navigateToRegistration(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.registration);

  static void navigateToVerifyEmail(BuildContext context, String email) =>
      Navigator.pushNamed(context, AppRouter.verifyEmail, arguments: email);

  static void navigateToForgotPassword(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.forgotPassword);

  // Onboarding / Splash
  static void navigateToOnboarding(BuildContext context) =>
      _root(context).pushReplacementNamed(AppRouter.onboarding);

  static void navigateToOnboardingAndClearStack(BuildContext context) => _root(
    context,
  ).pushNamedAndRemoveUntil(AppRouter.onboarding, (route) => false);

  static void navigateToIntroWalkthrough(BuildContext context) =>
      _root(context).pushReplacementNamed(AppRouter.introWalkthrough);

  static void navigateToSplash(BuildContext context) => _root(
    context,
  ).pushNamedAndRemoveUntil(AppRouter.splash, (route) => false);

  // Home / Main
  static void navigateToHome(BuildContext context) =>
      _root(context).pushReplacementNamed(AppRouter.mainNavigation);

  static void navigateToHomeAndClearStack(BuildContext context) => _root(
    context,
  ).pushNamedAndRemoveUntil(AppRouter.mainNavigation, (route) => false);

  // Auth stack-clearing
  static void navigateToLoginAndClearStack(BuildContext context) =>
      _root(context).pushNamedAndRemoveUntil(AppRouter.login, (route) => false);

  static void navigateToRegistrationAndClearStack(BuildContext context) =>
      _root(context).pushNamedAndRemoveUntil(
        AppRouter.registration,
        (route) => route.settings.name == AppRouter.onboarding,
      );

  // Chat
  static void navigateToChat(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.chat, arguments: true);

  static void navigateToChatDetail(BuildContext context, ChatItem chat) =>
      Navigator.pushNamed(context, AppRouter.chatDetail, arguments: chat);

  // Groups
  static void navigateToGroups(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.groups, arguments: true);

  static void navigateToGroupDetail(BuildContext context, GroupItem group) =>
      Navigator.pushNamed(context, AppRouter.groupDetail, arguments: group);

  // Community
  static void navigateToCommunityDetails(
    BuildContext context,
    int communityId,
  ) => Navigator.pushNamed(
    context,
    AppRouter.communityDetails,
    arguments: communityId,
  );

  static Future<bool?> navigateToRegisterEvent(
    BuildContext context,
    EventModel event,
  ) {
    return Navigator.pushNamed<bool>(
      context,
      AppRouter.registerEvent,
      arguments: event,
    );
  }

  // Events
  static void navigateToEventsHub(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.eventsHub);

  static void navigateToEventsWebinars(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.eventsWebinars, arguments: true);

  static void navigateToEventDetail(BuildContext context, EventModel event) =>
      Navigator.pushNamed(context, AppRouter.eventDetail, arguments: event);

  // Notifications
  static void navigateToNotifications(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.notifications);

  // Profile
  static void navigateToMyProfile(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.myProfile);

  static void navigateToEditProfile(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.editProfile);

  static void navigateToCustomizeProfile(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.customizeProfile);

  static void navigateToPublicProfilePreview(BuildContext context) =>
      Navigator.pushNamed(context, AppRouter.publicProfilePreview);

  // ==============================
  // GO BACK
  // ==============================

  static void goBack(BuildContext context) => Navigator.maybePop(context);

  static void goBackWithResult<T>(BuildContext context, T result) =>
      Navigator.pop(context, result);
}

// ==============================
// FORGOT PASSWORD PLACEHOLDER
// Kept as a named widget so the file is self-contained and the inline
// Colors / usage is removed from the route builder.
// ==============================
class _ForgotPasswordPlaceholder extends StatelessWidget {
  const _ForgotPasswordPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.loginBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: AppColors.darkGray),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Forgot Password',
          style: AppTypography.bodyMedium(
            fontSize: 18.0,
            color: AppColors.darkGray,
          ).copyWith(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'Forgot Password screen coming soon',
          style: AppTypography.bodyMedium(
            fontSize: 16.0,
            color: AppColors.mediumGray,
          ),
        ),
      ),
    );
  }
}
