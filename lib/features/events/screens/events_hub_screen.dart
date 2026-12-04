// lib/features/events/screens/events_hub_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/features/events/data/event_mock_data.dart';
import 'package:mbg_community/features/events/models/event_model.dart';
import 'package:mbg_community/features/events/screens/event_details_screen.dart';
import 'package:mbg_community/features/events/screens/register_event_screen.dart';
import 'package:mbg_community/features/events/data/event_mock_data.dart';
import 'package:mbg_community/features/events/models/event_model.dart';
import 'package:mbg_community/features/events/screens/event_details_screen.dart';
import 'package:mbg_community/features/events/widgets/event_card.dart';
import 'package:mbg_community/features/events/widgets/event_search_filter.dart';
import 'package:mbg_community/features/events/widgets/event_tabs.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';

class EventsHubScreen extends StatefulWidget {
  const EventsHubScreen({super.key});

  @override
  State<EventsHubScreen> createState() => _EventsHubScreenState();
}

class _EventsHubScreenState extends State<EventsHubScreen> {
  final _searchCtrl = TextEditingController();
  int _selectedTab = 0;
  String _searchQuery = '';
  String _filterCategory = 'All';
  EventFormat? _filterFormat;

  late List<EventModel> _upcoming;
  late List<EventModel> _past;

  @override
  void initState() {
    super.initState();
    _upcoming = List.of(EventMockData.upcoming);
    _past = List.of(EventMockData.past);
    _searchCtrl.addListener(() {
      setState(() => _searchQuery = _searchCtrl.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  // ---------- Filtered lists by tab ----------
  List<EventModel> get _visibleEvents {
    List<EventModel> base;
    switch (_selectedTab) {
      case 1: // My Events
        base = [
          ..._upcoming.where(
                (e) => e.isRegistered || e.isWaitlisted || e.isBookmarked,
          ),
          ..._past.where(
                (e) => e.isRegistered || e.isWaitlisted || e.isBookmarked,
          ),
        ];
        break;
      case 2: // Past Events
        base = _past;
        break;
      default: // Upcoming
        base = _upcoming;
    }

    if (_searchQuery.isNotEmpty) {
      base = base.where((e) {
        return e.title.toLowerCase().contains(_searchQuery) ||
            e.description.toLowerCase().contains(_searchQuery) ||
            e.category.toLowerCase().contains(_searchQuery);
      }).toList();
    }

    if (_filterCategory != 'All') {
      base = base.where((e) => e.category == _filterCategory).toList();
    }

    if (_filterFormat != null) {
      base = base.where((e) => e.format == _filterFormat).toList();
    }

    return base;
  }

  // ---------- Navigation ----------
  void _openEventDetails(EventModel event) {
    Navigator.push<EventModel>(
      context,
      MaterialPageRoute(builder: (_) => EventDetailsScreen(event: event)),
    ).then((updated) {
      if (updated is EventModel && mounted) {
        setState(() {
          _upcoming = _upcoming
              .map((e) => e.id == updated.id ? updated : e)
              .toList();
          _past = _past.map((e) => e.id == updated.id ? updated : e).toList();
        });
      }
    });
  }

  // ---------- Interactions ----------
  void _toggleBookmark(EventModel event) {
    setState(() {
      _upcoming = _upcoming
          .map(
            (e) => e.id == event.id
            ? e.copyWith(isBookmarked: !e.isBookmarked)
            : e,
      )
          .toList();
      _past = _past
          .map(
            (e) => e.id == event.id
            ? e.copyWith(isBookmarked: !e.isBookmarked)
            : e,
      )
          .toList();
    });
  }

  Future<void> _handleRegister(EventModel event) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => RegisterEventScreen(event: event)),
    );

    if (!mounted) return;

    if (result == true) {
      setState(() {
        _upcoming = _upcoming.map((e) {
          return e.id == event.id ? e.copyWith(isRegistered: true) : e;
        }).toList();
      });
    }
  }

  void _handleMyEventAction(EventModel event) {
    if (event.isWaitlisted) {
      _snack('Manage Waitlist — coming soon');
    } else if (event.isRegistered && event.meetingUrl != null) {
      _snack('Opening ${event.meetingUrl}');
    } else {
      _openEventDetails(event);
    }
  }

  // One card design for all tabs → one action handler that
  // decides what the card's button does based on the tab.
  void _handleCardAction(EventModel event) {
    switch (_selectedTab) {
      case 0: // Upcoming
        if (event.isRegistered) {
          _openEventDetails(event);
        } else {
          _handleRegister(event);
        }
        break;
      case 2: // Past
        _handleWatchRecording(event);
        break;
      default: // My Events
        _handleMyEventAction(event);
    }
  }

  void _handleWatchRecording(EventModel event) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(event.title, style: AppTypography.style(size: 14)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Recording', style: AppTypography.style(size: 14)),
            SizedBox(height: 4),
            Text(
              event.recordingDuration ?? '—',
              style: AppTypography.style(size: 14),
            ),
            SizedBox(height: 12),
            Text(
              'The recording player will open here once connected to the backend.',
              style: AppTypography.style(size: 14),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close')),
        ],
      ),
    );
  }

  void _handleCreateEvent() => _snack('Create Event — coming soon');

  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _handleFilterTap() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => _FilterSheet(
        currentCategory: _filterCategory,
        currentFormat: _filterFormat,
      ),
    );
    if (result != null) {
      setState(() {
        _filterCategory = result['category'] as String? ?? 'All';
        _filterFormat = result['format'] as EventFormat?;
      });
    }
  }

  // ---------- Hero (shared banner + Create Event button) ----------
  Widget _hero() {
    return MbgHeroBanner(
      image: 'assets/images/community_banner.png', // <- your events image
      title: 'Learn. Connect. Make an Impact.',
      description:
      'Live and virtual events to grow your knowledge, network with peers, and strengthen communities.',
      action: _createEventButton(),
    );
  }

  Widget _createEventButton() {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(30),
      elevation: 0,
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: _handleCreateEvent,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add_circle_outline_rounded,
                size: 16,
                color: AppColors.primary,
              ),
              SizedBox(width: 6),
              Text(
                'Create Event',
                style: AppTypography.style(
                  size: 12,
                  color: AppColors.primary,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- Build ----------
  @override
  Widget build(BuildContext context) {
    final events = _visibleEvents;

    final s = MediaQuery.sizeOf(context).width / 318;
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

    return Scaffold(
      backgroundColor: AppColors.backgroundSoft,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // ---------- APP BAR (shared) ----------
            Padding(
              padding: MbgAppHeader.pagePadding(
                context,
                bottom: 0,
              ).copyWith(bottom: 0),
              child: MbgAppHeader(
                title: '',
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
                  MediaQuery.viewPaddingOf(context).bottom + 100,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ---------- HERO ----------
                    _hero(),
                    SizedBox(height: 16 * s),

                    // ---------- TABS ----------
                    EventTabs(
                      tabs: ['Upcoming', 'My Events', 'Past Events'],
                      selectedIndex: _selectedTab,
                      onChanged: (i) => setState(() => _selectedTab = i),
                    ),
                    SizedBox(height: 14 * s),

                    // ---------- SEARCH ----------
                    EventSearchFilter(
                      controller: _searchCtrl,
                      onFilterTap: _handleFilterTap,
                      showFilter: false,
                    ),
                    SizedBox(height: 14 * s),

                    // ---------- LIST (same card on all 3 tabs) ----------
                    if (events.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 60),
                        child: Center(
                          child: Text(
                            'No events match your search.',
                            style: AppTypography.style(
                              size: 14,
                              color: AppColors.muted,
                            ),
                          ),
                        ),
                      )
                    else
                      for (final e in events)
                        GestureDetector(
                          onTap: () => _openEventDetails(e),
                          child: EventCardHorizontal(
                            event: e,
                            onBookmark: () => _toggleBookmark(e),
                            onAction: () => _handleCardAction(e),
                          ),
                        ),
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

// ============================================================
// Filter bottom sheet  (unchanged)
// ============================================================
class _FilterSheet extends StatefulWidget {
  final String currentCategory;
  final EventFormat? currentFormat;

  const _FilterSheet({
    required this.currentCategory,
    required this.currentFormat,
  });

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late String _category;
  late EventFormat? _format;

  @override
  void initState() {
    super.initState();
    _category = widget.currentCategory;
    _format = widget.currentFormat;
  }

  @override
  Widget build(BuildContext context) {
    const categories = [
      'All',
      'Webinar',
      'Workshop',
      'Networking',
      'Conference',
    ];

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filter Events', style: AppTypography.style(size: 14)),
            SizedBox(height: 16),
            Text('Event Type', style: AppTypography.style(size: 14)),
            SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: categories.map((c) {
                return _FilterChip(
                  label: c,
                  active: _category == c,
                  onTap: () => setState(() => _category = c),
                );
              }).toList(),
            ),
            SizedBox(height: 16),
            Text('Format', style: AppTypography.style(size: 14)),
            SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                _FilterChip(
                  label: 'All',
                  active: _format == null,
                  onTap: () => setState(() => _format = null),
                ),
                _FilterChip(
                  label: 'Online',
                  active: _format == EventFormat.online,
                  onTap: () => setState(() => _format = EventFormat.online),
                ),
                _FilterChip(
                  label: 'In-person',
                  active: _format == EventFormat.inPerson,
                  onTap: () => setState(() => _format = EventFormat.inPerson),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _category = 'All';
                        _format = null;
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: AppColors.loginInputBorder),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text(
                      'Clear Filters',
                      style: AppTypography.style(size: 14),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context, {
                      'category': _category,
                      'format': _format,
                    }),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.teal,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: Text('Apply', style: AppTypography.style(size: 14)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// Filter chip  (unchanged)
// ============================================================
class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? AppColors.teal : AppColors.filterChipInactiveBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: active ? AppTypography.style() : AppTypography.style(size: 14),
        ),
      ),
    );
  }
}