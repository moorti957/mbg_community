import 'package:flutter/material.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/features/home/home_screen.dart';
import 'package:mbg_community/features/home/widgets/main_bottom_navigation.dar.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  // 🔌 INTEGRATE: Replace placeholder screens with your real ones.
  late final List<Widget> _pages = [
    HomeDashboardScreen(),
    _placeholder('Events'),
    _placeholder('Community'),
    _placeholder('Consultations'),
    _placeholder('More'),
  ];

  static Widget _placeholder(String name) => Scaffold(
    appBar: AppBar(title: Text(name)),
    body: Center(child: Text('$name screen')),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: MainBottomNavigation(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
