// lib/features/field_support/field_support_screen.dart
//
// Field Support Tool screen — same layout as the Training screen,
// but WITHOUT the tabs and with 3 cards:
//   • Video Library
//   • Field Notes
//   • What Does This App Do?
//
// Sizes are reference px from the 360-wide design. At runtime
// `u = screenWidth / 360` (clamped) converts them, so proportions stay
// the same on every phone.
//
// Header: shared MbgAppHeader (same app bar as every screen).

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/app_info/what_this_app_does_screen.dart';
import 'package:mbg_community/features/field_notes/field_notes_screen.dart';
import 'package:mbg_community/features/videos/screens/videos_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 360;

  // Bottom gap (left/right/top padding comes from MbgAppHeader)
  static double screenBottom = 24;

  // Title + description
  static double headerToTitle = 16;
  static double titleSize = 16;
  static double titleToDesc = 6;
  static double descSize = 11;
  static double descToCards = 26;

  // Cards
  static double cardGap = 11;
  static double cardMinH = 68;
  static double cardRadius = 14;
  static double cardPadL = 11;
  static double cardPadV = 7;
  static double cardPadR = 13;
  static double iconBox = 55;
  static double iconBoxRadius = 12;
  static double iconSize = 28;
  static double iconToText = 17;
  static double cardTitle = 15;
  static double cardTitleToDesc = 3;
  static double cardDesc = 11;
  static double chevron = 22;
}

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

class _ToolItem {
  _ToolItem({
    required this.icon,
    required this.title,
    required this.description,
    required this.gradient,
    required this.route,
  });

  final IconData icon;
  final String title;
  final String description;
  final List<Color> gradient; // icon box background
  final String route; // name shown until real navigation is wired
}

final dynamic _items = [
  _ToolItem(
    icon: Icons.video_library_outlined,
    title: 'Video Library',
    description: 'Short how-to videos and guided walkthroughs for your work.',
    gradient: [AppColors.primary, AppColors.primary],
    route: 'Video Library',
  ),
  _ToolItem(
    icon: Icons.edit_note_rounded,
    title: 'Field Notes',
    description: 'Capture observations and notes while you work in the field.',
    gradient: [AppColors.primary, AppColors.wave],
    route: 'Field Notes',
  ),
  _ToolItem(
    icon: Icons.help_outline_rounded,
    title: 'What Does This App Do?',
    description:
    'Learn about the app’s features and how to get the most from it.',
    gradient: [AppColors.primary, AppColors.primary],
    route: 'What Does This App Do?',
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class FieldSupportScreen extends StatelessWidget {
  const FieldSupportScreen({super.key});

  // TODO: wire these to AppRouter.
  void _open(BuildContext context, String name) {
    if (name == 'Video Library') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              VideosScreen(showBackButton: true, showBottomNavigation: false),
        ),
      );
      return;
    }
    if (name == 'Field Notes') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => FieldNotesScreen()),
      );
      return;
    }
    if (name == 'What Does This App Do?') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => WhatThisAppDoesScreen()),
      );
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(name)));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.9, 1.3).toDouble();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: ClampingScrollPhysics(),
            // Same page padding as every other screen, so the shared
            // app bar sits in exactly the same place.
            padding: MbgAppHeader.pagePadding(
              context,
              bottom: _Ref.screenBottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ---------- APP BAR (shared, same as every screen) ----------
                // Screen ka naam app bar mein nahi — neeche title hai.
                MbgAppHeader(
                  title: '',
                  onBell: () => _open(context, 'Notifications'),
                  onProfile: () => _open(context, 'Profile'),
                ),
                SizedBox(height: _Ref.headerToTitle * u),

                // ---------- Title ----------
                Text(
                  'Field Support Tool',
                  style: AppTypography.style(
                    fontSize: _Ref.titleSize * u,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.1,
                  ),
                ),
                SizedBox(height: _Ref.titleToDesc * u),

                // ---------- Description ----------
                Text(
                  'Practical tools and resources to support your work in '
                      'the field, all in one place.',
                  style: AppTypography.style(
                    fontSize: _Ref.descSize * u,
                    height: 1.4,
                    color: AppColors.textBody,
                    letterSpacing: 0.2,
                  ),
                ),
                SizedBox(height: _Ref.descToCards * u),

                // ---------- Cards ----------
                for (var i = 0; i < _items.length; i++) ...[
                  if (i > 0) SizedBox(height: _Ref.cardGap * u),
                  _ToolCard(
                    u: u,
                    item: _items[i],
                    onTap: () => _open(context, _items[i].route),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Header → shared MbgAppHeader (lib/widgets/mbg_app_header.dart)

// ---------------------------------------------------------------------------
// Tool card
// ---------------------------------------------------------------------------

class _ToolCard extends StatelessWidget {
  const _ToolCard({required this.u, required this.item, required this.onTap});

  final double u;
  final _ToolItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: AppColors.borderLight, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          // Min height like the reference; grows if the text wraps,
          // so nothing is ever clipped.
          constraints: BoxConstraints(minHeight: _Ref.cardMinH * u),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              _Ref.cardPadL * u,
              _Ref.cardPadV * u,
              _Ref.cardPadR * u,
              _Ref.cardPadV * u,
            ),
            child: Row(
              children: [
                // Icon box
                Container(
                  width: _Ref.iconBox * u,
                  height: _Ref.iconBox * u,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(_Ref.iconBoxRadius * u),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: item.gradient,
                    ),
                  ),
                  child: Icon(
                    item.icon,
                    color: AppColors.surface,
                    size: _Ref.iconSize * u,
                  ),
                ),
                SizedBox(width: _Ref.iconToText * u),

                // Title + description
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: AppTypography.style(
                          fontSize: _Ref.cardTitle * u,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.2,
                          letterSpacing: -0.2,
                        ),
                      ),
                      SizedBox(height: _Ref.cardTitleToDesc * u),
                      Text(
                        item.description,
                        style: AppTypography.style(
                          fontSize: _Ref.cardDesc * u,
                          color: AppColors.textBody,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8 * u),
                Icon(
                  Icons.chevron_right_rounded,
                  color: AppColors.textPrimary,
                  size: _Ref.chevron * u,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}