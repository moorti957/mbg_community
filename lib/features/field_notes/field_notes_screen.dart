// lib/features/field_notes/field_notes_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/features/field_notes/field_note_detail_screen.dart';
import 'package:mbg_community/features/field_notes/models/field_resource.dart';
import 'package:mbg_community/features/field_notes/my_saved_resources_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';

// ============================================================
// SPACING + FONT SCALE (reference px, multiplied by `s`)
// Every box stays this far from the phone's edges.
// ============================================================
// Left/right gap + top gap come from MbgAppHeader (shared app bar).
double _pageBottom = 24; // gap below the last card
double fontScale = 1.04; // all text +4%

// ============================================================
// COLORS
// ============================================================

// ============================================================
//   Headings: Bold 700 · Card titles / tabs: SemiBold 600 · Body: Regular 400
// ============================================================

// Picks an icon from the category name (falls back to a generic article).


// ============================================================
// DATA — comes from FieldResources.all (models/field_resource.dart)
// ============================================================

// ============================================================
// SCREEN  (design reference width = 318)
// ============================================================
class FieldNotesScreen extends StatefulWidget {
  const FieldNotesScreen({super.key});

  @override
  State<FieldNotesScreen> createState() => _FieldNotesScreenState();
}

class _FieldNotesScreenState extends State<FieldNotesScreen> {
  int _tab = 0;
  static final _tabs = ['Most Popular', 'Recently Viewed', 'Saved', ];
  static final _tabIcons = [
    Icons.local_fire_department_rounded,
    Icons.auto_awesome_rounded,
    Icons.save_alt_rounded,
  ];

  // TODO: wire these to AppRouter.
  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _openSaved() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MySavedResourcesScreen(openedFromFieldNotes: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.sizeOf(context).width / 318;
    // Left / right gap shared with MbgAppHeader so everything lines up.
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // ---------- APP BAR (shared, same as every screen) ----------
            Padding(
              padding: MbgAppHeader.pagePadding(
                context,
                bottom: 0,
              ).copyWith(bottom: 0),
              child: MbgAppHeader(
                title: 'Field Notes',
                onSearch: () => _snack('Search'),

                onBell: () => _snack('Notifications'),
                onProfile: () => _snack('Profile'),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: ClampingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  edge,
                  14 * hu,
                  edge,
                  MediaQuery.viewPaddingOf(context).bottom + _pageBottom * s,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ---------- HERO ----------
                    _hero(s),
                    SizedBox(height: 16 * s),

                    // ---------- TABS (width = label length ke hisaab se) ----------
                    // Lamba label => zyada width, taaki sabka font same size rahe.
                    SizedBox(
                      height: 34 * s,
                      child: Row(
                        children: [
                          for (var i = 0; i < _tabs.length; i++) ...[
                            if (i > 0) SizedBox(width: 6 * s),
                            Expanded(
                              flex: _tabs[i].length + 6, // +6 = icon + padding
                              child: _tabItem(s, i),
                            ),
                          ],
                        ],
                      ),
                    ),
                    SizedBox(height: 16 * s),

                    // ---------- GRID ----------
                    // Two cards per row. Each row is as tall as its tallest
                    // card, so long titles / descriptions are never cut.
                    ..._gridRows(s),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _gridRows(double s) {
    final items = FieldResources.all;
    final rows = <Widget>[];
    for (var i = 0; i < items.length; i += 2) {
      if (i > 0) rows.add(SizedBox(height: 12 * s));
      rows.add(
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _NoteCard(s: s, resource: items[i]),
              ),
              SizedBox(width: 12 * s),
              Expanded(
                child: i + 1 < items.length
                    ? _NoteCard(s: s, resource: items[i + 1])
                    : SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }
    return rows;
  }

  // ----------------------------------------------------------
  // HERO — shared MbgHeroBanner (same design on every screen).
  // Glass button (top right) → My Saved Resources.
  // ----------------------------------------------------------
  Widget _hero(double s) {
    return MbgHeroBanner(
      image: 'assets/images/field_notes_hero.png',
      title: 'Guidance for Your Work',
      description:
      'Explore practical tips, helpful resources, and expert insights to support your daily work.',

    );
  }

  // ----------------------------------------------------------
  // TAB PILL (icon + label)
  // ----------------------------------------------------------
  Widget _tabItem(double s, int i) {
    final on = _tab == i;
    final fg = on ? AppColors.surface : AppColors.primary;
    return GestureDetector(
      onTap: () {
        if (i == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const RecentlyViewedScreen(),
            ),
          );
        } else if (i == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MySavedResourcesScreen(
                openedFromFieldNotes: true,
              ),
            ),
          );
        } else {
          setState(() => _tab = i);
        }
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 6 * s),
        decoration: BoxDecoration(
          color: on ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(17 * s),
          border: Border.all(
            color: on ? AppColors.primary : AppColors.border,
            width: 1,
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(_tabIcons[i], size: 12 * s, color: fg),
              SizedBox(width: 3 * s),
              Text(
                _tabs[i],
                maxLines: 1,
                softWrap: false,
                style: AppTypography.style(
                  size: 10 * s,
                  color: fg,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// NOTE CARD  (min height 224, image 92 – grows with the text)
// ============================================================
class _NoteCard extends StatelessWidget {
  final double s;
  final FieldResource resource;

  const _NoteCard({required this.s, required this.resource});

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(14 * s);


    return Container(
      constraints: BoxConstraints(minHeight: 224 * s),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: r,
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: ClipRRect(
        borderRadius: r,
        child: Material(
          color: AppColors.surface,
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      FieldNoteDetailScreen(resource: resource),
                ),
              );
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // image + soft bottom fade + category icon badge
                SizedBox(
                  height: 92 * s,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        resource.imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Container(color: AppColors.placeholderDark),
                      ),
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppColors.textPrimary.withOpacity(0.18),
                            ],
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(9 * s, 8 * s, 8 * s, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // tag chip (icon + category, wraps if long)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6 * s,
                          vertical: 3 * s,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.chipBackground,
                          borderRadius: BorderRadius.circular(6 * s),
                        ),
                        child: Text(
                          resource.category,
                          style: AppTypography.style(
                            size: 6.8 * s,
                            color: AppColors.primary,
                            weight: FontWeight.w600,
                            height: 1.2,
                          ),
                        ),
                      ),
                      SizedBox(height: 6 * s),
                      // title (full text, wraps to as many lines as needed)
                      Text(
                        resource.title,
                        style: AppTypography.style(
                          size: 11.2 * s,
                          weight: FontWeight.w600,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 3 * s),
                      // description (full text)
                      Text(
                        resource.description,
                        style: AppTypography.style(
                          size: 9.6 * s,
                          color: AppColors.textBody,
                          height: 1.35,
                        ),
                      ),
                      SizedBox(height: 1 * s),
                    ],
                  ),
                ),
                Spacer(),
                // footer: "Learn More" pill – bottom left, arrow first

                Padding(
                  padding: EdgeInsets.fromLTRB(9 * s, 0, 8 * s, 9 * s),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.fromLTRB(
                          3 * s,
                          2 * s,
                          2 * s,
                          2 * s,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.border,
                          borderRadius: BorderRadius.circular(30 * s),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            SizedBox(width: 5 * s),
                            Text(
                              'Learn More',
                              style: AppTypography.style(
                                fontSize: 9 * s,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryDark,
                              ),
                            ),
                            SizedBox(width: 5 * s),
                            Container(
                              width: 17 * s,
                              height: 17 * s,
                              decoration: BoxDecoration(
                                color: AppColors.primaryDark,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.arrow_forward_rounded,
                                size: 12 * s,
                                color: AppColors.surface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RecentlyViewedScreen extends StatelessWidget {
  const RecentlyViewedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.sizeOf(context).width / 318;
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;
    final items = FieldResources.all;

    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: MbgAppHeader.pagePadding(
                context,
                bottom: 0,
              ).copyWith(bottom: 0),
              child: MbgAppHeader(
                title: 'Recently Viewed',
                onSearch: () {},
                onBell: () {},
                onProfile: () {},
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  edge,
                  14 * hu,
                  edge,
                  MediaQuery.viewPaddingOf(context).bottom +
                      _pageBottom * s,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    SizedBox(height: 16 * s),

                    for (var i = 0; i < items.length; i += 2) ...[
                      if (i > 0) SizedBox(height: 12 * s),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: _NoteCard(
                                s: s,
                                resource: items[i],
                              ),
                            ),
                            SizedBox(width: 12 * s),
                            Expanded(
                              child: i + 1 < items.length
                                  ? _NoteCard(
                                s: s,
                                resource: items[i + 1],
                              )
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}