// lib/core/navigation/main_navigation.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/features/ask_expert/ask_expert_screen.dart';
import 'package:mbg_community/features/field_notes/field_notes_screen.dart';
import 'package:mbg_community/features/profile/my_profile_screen.dart';
import 'package:mbg_community/features/resources/resources_screen.dart';
import 'package:mbg_community/features/training/training_programs_list_screen.dart';
import 'package:mbg_community/features/training/training_screen.dart';

import '../../core/widgets/app_bottom_navigation.dart';

class MainNavigation extends StatefulWidget {
  static final GlobalKey<MainNavigationState> navigationKey =
  GlobalKey<MainNavigationState>();

  // ---- Tab indexes (bottom bar ke order se match nahi, Navigator index hai) ----
  static const int homeTab = 0; // ResourcesScreen (Home)
  static const int trainingTab = 1; // TrainingScreen
  static const int consultationTab = 2; // AskExpertScreen
  static const int resourcesTab = 3; // FieldNotesScreen
  static const int moreTab = 4; // ProfileScreen
  static const int tabCount = 5;

  final int initialIndex;

  const MainNavigation({super.key, this.initialIndex = homeTab});

  /// Kisi bhi tab ke andar ki screen se shell ka state.
  /// Pehle widget tree mein ancestor dhoondta hai, warna global key.
  static MainNavigationState? maybeOf(BuildContext context) {
    return context.findAncestorStateOfType<MainNavigationState>() ??
        navigationKey.currentState;
  }

  /// Kahin se bhi tab switch karo:
  /// `MainNavigation.switchTo(context, MainNavigation.trainingTab);`
  /// Returns false agar shell tree mein nahi mila.
  static bool switchTo(BuildContext context, int index) {
    final state = maybeOf(context);
    if (state == null) return false;
    state.switchTab(index);
    return true;
  }

  @override
  State<MainNavigation> createState() => MainNavigationState();
}

class MainNavigationState extends State<MainNavigation> {
  late int _selectedIndex;

  int get selectedIndex => _selectedIndex;

  // Separate Navigator for every tab
  final List<GlobalKey<NavigatorState>> _navigatorKeys = List.generate(
    MainNavigation.tabCount,
        (_) => GlobalKey<NavigatorState>(),
  );

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();

    _selectedIndex =
        widget.initialIndex.clamp(0, MainNavigation.tabCount - 1);

    _screens = List.generate(
      MainNavigation.tabCount,
          (index) => Navigator(
        key: _navigatorKeys[index],
        onGenerateRoute: (settings) {
          // Tab ki pehli (root) screen
          if (settings.name == null ||
              settings.name == Navigator.defaultRouteName) {
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => _buildRootScreen(index),
            );
          }
          // Baaki saare named routes (pushNamed) AppRouter se banenge.
          return AppRouter.generateRoute(settings);
        },
      ),
    );
  }

  // Root screen for each tab
  Widget _buildRootScreen(int index) {
    switch (index) {
      case MainNavigation.homeTab:
        return ResourcesScreen();
      case MainNavigation.trainingTab:
        return TrainingScreen();
      case MainNavigation.consultationTab:
        return AskExpertScreen(showBackButton: false);
      case MainNavigation.resourcesTab:
        return FieldNotesScreen();
      case MainNavigation.moreTab:
        return ProfileScreen();
      default:
        return ResourcesScreen();
    }
  }

  // ==========================================================
  // TAB STACK RESET
  // Ek tab ke Navigator ko uski root screen tak wapas le jata hai.
  // popUntil PopScope ko bypass karta hai — tab chhodne par nested
  // screen hamesha band honi chahiye.
  // ==========================================================
  void _resetTab(int index) {
    final nav = _navigatorKeys[index].currentState;
    if (nav != null && nav.canPop()) {
      nav.popUntil((route) => route.isFirst);
    }
  }

  // ==========================================================
  // SINGLE ENTRY POINT for every tab change
  // (bottom bar tap, switchTab(), system back → Home)
  //
  // Rule: jo tab visible nahi hai, uska stack hamesha root par hoga.
  // Isliye wapas aane par tab ki main screen hi dikhegi.
  // ==========================================================
  void _selectTab(int index) {
    if (index < 0 || index >= MainNavigation.tabCount) return;

    // Hidden tab ka TextField focus/keyboard naye tab par na rahe.
    FocusManager.instance.primaryFocus?.unfocus();

    if (index == _selectedIndex) {
      // Same tab dobara → us tab ki root screen par wapas
      _resetTab(index);
      return;
    }

    setState(() => _selectedIndex = index);

    // Naya tab dikhne ke baad baaki saare (hidden) tabs root par reset.
    // Isi frame mein hota hai, purana tab paint nahi hota, isliye
    // user ko koi ajeeb pop animation nahi dikhega.
    for (var i = 0; i < MainNavigation.tabCount; i++) {
      if (i != index) _resetTab(i);
    }
  }

  // Switch tabs from anywhere
  void switchTab(int index) => _selectTab(index);

  void _onTabTapped(int index) => _selectTab(index);

  // ==========================================================
  // PHONE KA BACK BUTTON
  //  1) Current tab mein koi screen khuli hai → wo band hogi
  //  2) Tab ki root screen par ho (Home tab nahi) → Home tab
  //  3) Home tab ki root screen par → app band
  // ==========================================================
  void _handleSystemBack() {
    final tabNav = _navigatorKeys[_selectedIndex].currentState;

    if (tabNav != null && tabNav.canPop()) {
      tabNav.maybePop(); // screen ke apne PopScope ko bhi respect karta hai
      return;
    }

    if (_selectedIndex != MainNavigation.homeTab) {
      _selectTab(MainNavigation.homeTab);
      return;
    }

    SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _handleSystemBack();
      },
      child: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: _screens),

        // Persistent bottom navigation
        bottomNavigationBar: AppBottomNavigation(
          currentIndex: _selectedIndex,
          onTap: _onTabTapped,
        ),
      ),
    );
  }
}