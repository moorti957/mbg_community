// lib/features/training/training_screen.dart
//
// Training screen (YouTube-style feed):
//   - Header: shared MbgAppHeader (back arrow, title, search + bell + profile)
//   - Scrollable filter chips: All / Training / Webinars / Events / CEUs
//   - Vertical feed of big image cards (16:9 thumbnail + title + meta)
//
// The bottom navigation bar is NOT drawn here: keep using your
// existing app shell / BottomNavigationBar for it.
//
// Data: `_items` is sample data. Replace with your API list
// (imageUrl can be a network URL or an asset path; empty = mint placeholder).

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/events/data/event_mock_data.dart';
import 'package:mbg_community/features/events/models/event_model.dart';
import 'package:mbg_community/features/events/screens/event_details_screen.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/features/events/screens/events_hub_screen.dart';
import 'package:mbg_community/features/events/screens/webinars_list_screen.dart';
import 'package:mbg_community/features/training/training_programs_list_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static const double edge = 20;
  static const double feedGap = 22;
  static const double thumbRadius = 14;
  static const double avatar = 38;
}

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

enum _Kind { program, webinar, event, ceu }

class _Item {
  const _Item({
    required this.kind,
    required this.title,
    required this.meta,
    this.badge = '',
    this.imageUrl = '',
  });

  final _Kind kind;
  final String title;

  /// e.g. "Webinar · Nov 20, 2026"
  final String meta;

  /// Small dark badge on the thumbnail, e.g. "45 min", "Nov 20", "2 CEUs".
  final String badge;

  /// Network URL (http/https) or asset path. Empty = mint placeholder.
  final String imageUrl;
}

extension _KindX on _Kind {
  String get label {
    switch (this) {
      case _Kind.program:
        return 'Learning Opportunities';
      case _Kind.webinar:
        return 'Webinar';
      case _Kind.event:
        return 'Event';
      case _Kind.ceu:
        return 'CEU';
    }
  }

  IconData get icon {
    switch (this) {
      case _Kind.program:
        return Icons.school_outlined;
      case _Kind.webinar:
        return Icons.laptop_rounded;
      case _Kind.event:
        return Icons.groups_outlined;
      case _Kind.ceu:
        return Icons.workspace_premium_outlined;
    }
  }
}

// TODO: replace with data from your API / provider.
const List<_Item> _items = [
  _Item(
    kind: _Kind.program,
    title: 'Core Clinical Competencies: Foundations Program',
    meta: 'Training Program · 6 modules · Self-paced',
    badge: '6 modules',
    imageUrl: 'assets/images/fn_notes.png',
  ),
  _Item(
    kind: _Kind.webinar,
    title: 'De-escalation Strategies for Group Therapy Settings',
    meta: 'Webinar · Nov 20, 2026 · Live',
    badge: '45 min',
    imageUrl: 'assets/images/fn_deescalation.png',
  ),
  _Item(
    kind: _Kind.event,
    title: 'Annual Community Conference 2026',
    meta: 'Event · Dec 5, 2026 · Chicago, IL',
    badge: 'Dec 5',
    imageUrl: 'assets/images/cat_question.png',
  ),
  _Item(
    kind: _Kind.ceu,
    title: 'Ethics & Boundaries: Earn 2 CEUs',
    meta: 'CEU · Maintain your credentials',
    badge: '2 CEUs',
    imageUrl: 'assets/images/cat_risk.png',
  ),
  _Item(
    kind: _Kind.webinar,
    title: 'Telehealth Consent Across State Lines',
    meta: 'Webinar · Dec 2, 2026 · Live',
    badge: '60 min',
    imageUrl: 'assets/images/cat_scenario.png',
  ),
  _Item(
    kind: _Kind.event,
    title: 'Supervision Skills Workshop',
    meta: 'Event · Dec 12, 2026 · Online',
    badge: 'Dec 12',
    imageUrl: 'assets/images/events_hero_banner.png',
  ),
];

enum _Tab { all, programs, webinars, events, ceus }

extension _TabX on _Tab {
  String get label {
    switch (this) {
      case _Tab.all:
        return 'All';
      case _Tab.programs:
        return 'Learning Opportunities';
      case _Tab.webinars:
        return 'Webinars';
      case _Tab.events:
        return 'Events';
      case _Tab.ceus:
        return 'CEUs';
    }
  }

  _Kind? get kind {
    switch (this) {
      case _Tab.all:
        return null;
      case _Tab.programs:
        return _Kind.program;
      case _Tab.webinars:
        return _Kind.webinar;
      case _Tab.events:
        return _Kind.event;
      case _Tab.ceus:
        return _Kind.ceu;
    }
  }
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class TrainingScreen extends StatefulWidget {
  const TrainingScreen({super.key});

  @override
  State<TrainingScreen> createState() => _TrainingScreenState();
}

class _TrainingScreenState extends State<TrainingScreen> {
  _Tab _selectedTab = _Tab.all;

  // TODO: wire these to AppRouter.
  void _open(String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(name)));
  }

  // Training card ke title se matching EventModel dhundta hai.
  // Match na mile to pehla upcoming event (fallback).
  EventModel? _findEvent(_Item item) {
    final all = [...EventMockData.upcoming, ...EventMockData.past];
    final key = item.title.trim().toLowerCase();
    for (final e in all) {
      if (e.title.trim().toLowerCase() == key) return e;
    }
    return EventMockData.upcoming.isNotEmpty
        ? EventMockData.upcoming.first
        : null;
  }

  void _openEventDetails(_Item item) {
    final event = _findEvent(item);
    if (event == null) {
      _open(item.title);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EventDetailsScreen(event: event)),
    );
  }
  void _onItemTap(_Item item) {
    switch (item.kind) {
      case _Kind.program:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => TrainingProgramsListScreen()),
        );
        break;
      case _Kind.webinar:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => WebinarsListScreen()),
        );
        break;
      case _Kind.event:
        _openEventDetails(item);
        break;
      case _Kind.ceu:
        _open(item.title);
        break;
    }
  }

  List<_Item> get _visibleItems {
    final k = _selectedTab.kind;
    if (k == null) return _items;
    return _items.where((i) => i.kind == k).toList();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    final visibleItems = _visibleItems;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: ListView(
            physics: const ClampingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              _Ref.edge,
              12,
              _Ref.edge,
              bottomInset + 24,
            ),
            children: [
              MbgAppHeader(
                title: '',
                showBack: true,
                showActions: true,
                onSearch: () => _open('Search'),
                onBell: () => _open('Notifications'),
                onProfile: () => _open('Profile'),
              ),
              const SizedBox(height: 16),

              // Filter chips
              _FilterChips(
                selected: _selectedTab,
                onChanged: (tab) => setState(() => _selectedTab = tab),
              ),
              const SizedBox(height: 18),

              // Feed
              if (visibleItems.isEmpty)
                const _EmptyState()
              else
                for (var i = 0; i < visibleItems.length; i++) ...[
                  if (i > 0) const SizedBox(height: _Ref.feedGap),
                  _FeedCard(
                    item: visibleItems[i],
                    onTap: () => _onItemTap(visibleItems[i]),
                  ),
                ],
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Filter chips (YouTube style, horizontally scrollable)
// ---------------------------------------------------------------------------

class _FilterChips extends StatelessWidget {
  const _FilterChips({required this.selected, required this.onChanged});

  final _Tab selected;
  final ValueChanged<_Tab> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: _Tab.values.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final tab = _Tab.values[i];
          final isSel = tab == selected;
          return Material(
            color: isSel ? AppColors.primary : AppColors.iconBackground,
            borderRadius: BorderRadius.circular(999),
            child: InkWell(
              borderRadius: BorderRadius.circular(999),
              onTap: () => onChanged(tab),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Center(
                  child: Text(
                    tab.label,
                    maxLines: 1,
                    style: AppTypography.style(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isSel ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Feed card (thumbnail on top, info below)
// ---------------------------------------------------------------------------

class _FeedCard extends StatelessWidget {
  const _FeedCard({required this.item, required this.onTap});

  final _Item item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(_Ref.thumbRadius),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ---------- Thumbnail ----------
          ClipRRect(
            borderRadius: BorderRadius.circular(_Ref.thumbRadius),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _Thumb(imageUrl: item.imageUrl, kind: item.kind),

                  // soft dark gradient at the bottom for readability
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.28),
                          ],
                          stops: const [0.55, 1],
                        ),
                      ),
                    ),
                  ),

                  // Play button for webinars
                  if (item.kind == _Kind.webinar)
                    Center(
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.45),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),

                  // Type tag (top-left)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            item.kind.icon,
                            size: 13,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            item.kind.label,
                            style: AppTypography.style(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                              height: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Duration / date badge (bottom-right)
                  if (item.badge.isNotEmpty)
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.75),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          item.badge,
                          style: AppTypography.style(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                            height: 1.1,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),

          // ---------- Info row ----------
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: _Ref.avatar,
                  height: _Ref.avatar,
                  decoration: BoxDecoration(
                    color: AppColors.iconBackground,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    item.kind.icon,
                    size: 20,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.meta,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(
                          fontSize: 12.5,
                          color: AppColors.textPrimaryBody,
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
    );
  }
}

/// Thumbnail image: network URL or asset path, BoxFit.cover.
/// Empty / failed image → mint box with the type icon.
class _Thumb extends StatelessWidget {
  const _Thumb({required this.imageUrl, required this.kind});

  final String imageUrl;
  final _Kind kind;

  @override
  Widget build(BuildContext context) {
    final url = imageUrl.trim();

    Widget fallback() => Container(
      color: AppColors.iconBackground,
      alignment: Alignment.center,
      child: Icon(kind.icon, size: 52, color: AppColors.primary),
    );

    if (url.isEmpty) return fallback();

    if (url.startsWith('http://') || url.startsWith('https://')) {
      return Image.network(
        url,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => fallback(),
        loadingBuilder: (context, child, progress) =>
        progress == null ? child : fallback(),
      );
    }
    return Image.asset(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => fallback(),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.video_library_outlined,
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Nothing here yet.',
            style: AppTypography.style(
              fontSize: 13,
              color: AppColors.textPrimaryBody,
            ),
          ),
        ],
      ),
    );
  }
}