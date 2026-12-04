import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/features/events/screens/live_webinar_detail_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static const double width = 305;
  static const double edge = 14;
  static const double topPad = 10;
  static const double bottomPad = 24;

  static const double titleFont = 21;
  static const double descFont = 10;
  static const double sectionFont = 13.6;
  static const double seeAllFont = 9.8;

  static const double searchH = 36;
  static const double chipH = 27;

  static const double radius = 14;
  static const double liveImageH = 140;
  static const double upcomingW = 178;
  static const double upcomingHeaderH = 86;
}

// ---------------------------------------------------------------------------
// Model
// ---------------------------------------------------------------------------

enum WebinarType { live, upcoming, recorded }

class WebinarItem {
  WebinarItem({
    required this.id,
    required this.type,
    required this.title,
    required this.speaker,
    required this.imageUrl,
    required this.category,
    required this.ceLabel,
    this.speakerAvatarUrl = '',
    this.bannerTitle = '',
    this.month = '',
    this.day = '',
    this.timeLabel = '',
    this.durationLabel = '',
    this.startedLabel = '',
    this.watchingLabel = '',
    this.viewsLabel = '',
    this.headerColors = const [
      AppColors.primaryA,
      AppColors.primaryB,
    ],
  });

  final String id;
  final WebinarType type;
  final String title;
  final String speaker;
  final String imageUrl;
  final String speakerAvatarUrl;
  final String category;
  final String ceLabel;

  final String bannerTitle;
  final String month;
  final String day;
  final String timeLabel;
  final List<Color> headerColors;

  final String durationLabel;
  final String startedLabel;
  final String watchingLabel;
  final String viewsLabel;
}

String _pexels(String id) =>
    'https://images.pexels.com/photos/$id/pexels-photo-$id.jpeg'
        '?auto=compress&cs=tinysrgb&w=800';

final List<WebinarItem> demoWebinars = [
  WebinarItem(
    id: 'web-001',
    type: WebinarType.live,
    title: 'Building a Stronger Community in Mental Health Care',
    speaker: 'Dr. Maria Lopez',
    imageUrl: _pexels('4098148'),
    speakerAvatarUrl: _pexels('4098148'),
    category: 'Community',
    ceLabel: '1.5 CE Credits',
    startedLabel: 'Started 18 min ago',
    watchingLabel: '1.2K watching',
  ),
  WebinarItem(
    id: 'web-002',
    type: WebinarType.upcoming,
    title: 'Trauma-Informed Care in Practice',
    bannerTitle: 'Trauma-Informed Care ',
    speaker: 'Dr. James Carter',
    imageUrl: _pexels('4098221'),
    category: 'Trauma',
    ceLabel: '1.0 CE',
    month: 'NOV',
    day: '20',
    timeLabel: '6:00 PM EST',
    durationLabel: '60 min',
  ),
  WebinarItem(
    id: 'web-003',
    type: WebinarType.upcoming,
    title: 'Ethics & Boundaries in Telehealth',
    bannerTitle: 'Ethics in Telehealth',
    speaker: 'Dr. Aisha Khan',
    imageUrl: _pexels('4098232'),
    category: 'Ethics',
    ceLabel: '1.5 CE',
    month: 'NOV',
    day: '27',
    timeLabel: '5:30 PM EST',
    durationLabel: '90 min',
    headerColors: [AppColors.primary, AppColors.primary],
  ),
  WebinarItem(
    id: 'web-004',
    type: WebinarType.upcoming,
    title: 'CBT Skills for Everyday Sessions',
    bannerTitle: 'CBT Essentials Live',
    speaker: 'Dr. Robert Hayes',
    imageUrl: _pexels('4098374'),
    category: 'CBT',
    ceLabel: '1.0 CE',
    month: 'DEC',
    day: '04',
    timeLabel: '7:00 PM EST',
    durationLabel: '60 min',
    headerColors: [AppColors.primary, AppColors.primary],
  ),
  WebinarItem(
    id: 'web-005',
    type: WebinarType.recorded,
    title: 'Managing Anxiety in Clinical Practice',
    speaker: 'Dr. Emily Brooks',
    imageUrl: _pexels('7699458'),
    category: 'Anxiety',
    ceLabel: '1.5 CE',
    durationLabel: '1h 30m',
    viewsLabel: '3.4K views',
  ),
  WebinarItem(
    id: 'web-006',
    type: WebinarType.recorded,
    title: 'Mindfulness-Based Clinical Interventions',
    speaker: 'Dr. Priya Nair',
    imageUrl: _pexels('5217851'),
    category: 'Mindfulness',
    ceLabel: '1.0 CE',
    durationLabel: '58 min',
    viewsLabel: '2.1K views',
  ),
  WebinarItem(
    id: 'web-007',
    type: WebinarType.recorded,
    title: 'Supporting Children and Adolescents',
    speaker: 'Dr. Daniel Reed',
    imageUrl: _pexels('3958407'),
    category: 'Youth',
    ceLabel: '1.0 CE',
    durationLabel: '1h 05m',
    viewsLabel: '1.8K views',
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class WebinarsListScreen extends StatefulWidget {
  const WebinarsListScreen({
    super.key,
    this.webinars,
    this.onOpen,
  });

  final List<WebinarItem>? webinars;
  final void Function(BuildContext context, WebinarItem webinar)? onOpen;

  @override
  State<WebinarsListScreen> createState() => _WebinarsListScreenState();
}

enum _Filter { all, live, upcoming, recorded }

class _WebinarsListScreenState extends State<WebinarsListScreen> {
  late final List<WebinarItem> _all = widget.webinars ?? demoWebinars;

  final TextEditingController _searchCtrl = TextEditingController();
  final Set<String> _reminders = {};
  final Set<String> _bookmarkedIds = {};

  _Filter _filter = _Filter.all;
  String _query = '';

  bool get _showSavedOnly => _filter == _Filter.all && _savedMode;

  bool _savedMode = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(text)),
      );
  }

  void _open(WebinarItem w) {
    if (widget.onOpen != null) {
      widget.onOpen!(context, w);
      return;
    }


    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LiveWebinarDetailScreen(
          videoId: null,
          title: w.title,

          timeLabel: w.timeLabel.isNotEmpty
              ? w.timeLabel
              : w.durationLabel,
          speakerName: w.speaker,
          speakerProfession: w.category,
          speakerOrganization: 'Mills Berry Giles',
          speakerAvatarUrl: w.speakerAvatarUrl.isNotEmpty
              ? w.speakerAvatarUrl
              : w.imageUrl,
        ),
      ),
    );
  }

  void _toggleReminder(WebinarItem w) {
    setState(() {
      if (!_reminders.remove(w.id)) {
        _reminders.add(w.id);
      }
    });

    _snack(
      _reminders.contains(w.id)
          ? 'Reminder set for ${w.month} ${w.day}'
          : 'Reminder removed',
    );
  }

  void _toggleBookmark() {
    setState(() {
      _savedMode = !_savedMode;
    });

    _snack(
      _savedMode
          ? 'Showing saved webinars'
          : 'Showing all webinars',
    );
  }

  List<WebinarItem> _of(WebinarType type) {
    final q = _query.trim().toLowerCase();

    return _all.where((w) {
      if (w.type != type) return false;

      if (_savedMode && !_bookmarkedIds.contains(w.id)) {
        return false;
      }

      if (q.isEmpty) return true;

      return w.title.toLowerCase().contains(q) ||
          w.speaker.toLowerCase().contains(q) ||
          w.category.toLowerCase().contains(q);
    }).toList();
  }

  bool _show(_Filter filter) {
    return _filter == _Filter.all || _filter == filter;
  }

  void _showFilterSheet(double u) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18 * u),
        ),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20 * u,
            20 * u,
            20 * u,
            28 * u,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Filter Webinars',
                style: AppTypography.style(
                  fontSize: 16 * u,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimaryDark,
                ),
              ),
              SizedBox(height: 12 * u),
              for (final f in _Filter.values)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    {
                      _Filter.all: 'All Webinars',

                      _Filter.upcoming: 'Upcoming',
                      _Filter.recorded: 'Recorded',
                    }[f]!,
                  ),
                  trailing: _filter == f
                      ? Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.primary,
                  )
                      : null,
                  onTap: () {
                    setState(() => _filter = f);
                    Navigator.pop(sheetContext);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.45).toDouble();
    // Left / right gap shared with MbgAppHeader so everything lines up.
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    final live = _of(WebinarType.live);
    final upcoming = _of(WebinarType.upcoming);
    final recorded = _of(WebinarType.recorded);

    final sections = <Widget>[];

    // Live now
    if (_show(_Filter.live) && live.isNotEmpty) {
      sections.addAll([
        Padding(
          padding: EdgeInsets.symmetric(horizontal: edge),

        ),
        SizedBox(height: 10 * u),
        for (final w in (_filter == _Filter.live ? live : live.take(1))) ...[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: _LiveCard(
              u: u,
              item: w,
              onTap: () => _open(w),
              onMore: () => _showWebinarOptions(w, u),
            ),
          ),
          SizedBox(height: 12 * u),
        ],
        SizedBox(height: 8 * u),
      ]);
    }

    // Upcoming
    if (_show(_Filter.upcoming) && upcoming.isNotEmpty) {
      sections.addAll([
        Padding(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: _SectionHeader(
            u: u,
            title: 'Upcoming webinars',
            onSeeAll: () => setState(() => _filter = _Filter.upcoming),
          ),
        ),
        SizedBox(height: 10 * u),
        if (_filter == _Filter.upcoming)
          for (final w in upcoming) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: edge),
              child: _UpcomingCard(
                u: u,
                item: w,
                width: double.infinity,
                reminded: _reminders.contains(w.id),
                onTap: () => _open(w),
                onRemind: () => _toggleReminder(w),
              ),
            ),
            SizedBox(height: 12 * u),
          ]
        else
          SizedBox(
            height: _upcomingCardHeight(u),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: edge),
              physics: const BouncingScrollPhysics(),
              itemCount: upcoming.length,
              separatorBuilder: (_, __) => SizedBox(width: 10 * u),
              itemBuilder: (_, i) {
                final w = upcoming[i];

                return _UpcomingCard(
                  u: u,
                  item: w,
                  width: _Ref.upcomingW * u,
                  reminded: _reminders.contains(w.id),
                  onTap: () => _open(w),
                  onRemind: () => _toggleReminder(w),
                );
              },
            ),
          ),
        SizedBox(height: 20 * u),
      ]);
    }

    // Recorded
    if (_show(_Filter.recorded) && recorded.isNotEmpty) {
      sections.addAll([
        Padding(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: _SectionHeader(
            u: u,
            title: 'Recorded sessions',
            onSeeAll: () => setState(() => _filter = _Filter.recorded),
          ),
        ),
        SizedBox(height: 10 * u),
        for (final w in recorded) ...[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: _RecordedCard(
              u: u,
              item: w,
              onTap: () => _open(w),
            ),
          ),
          SizedBox(height: 10 * u),
        ],
      ]);
    }

    if (sections.isEmpty) {
      sections.add(
        _EmptyState(
          u: u,
          text: _savedMode
              ? 'No saved webinars yet.'
              : _query.isEmpty
              ? 'No webinars available right now.'
              : 'No webinars match "$_query".',
        ),
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            behavior: HitTestBehavior.translucent,
            child: ListView(
              physics: const ClampingScrollPhysics(),
              padding: EdgeInsets.only(
                top: MbgAppHeader.screenTop * hu,
                bottom: bottomInset + _Ref.bottomPad * u,
              ),
              children: [
                // Shared header — same as every other screen.
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: edge),
                  child: MbgAppHeader(
                    title: 'Webinars',
                    onBell: () => _snack('Notifications'),
                    onProfile: () => _snack('Profile'),
                  ),
                ),
                SizedBox(height: 14 * hu),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: edge),
                  child: Text(
                    'Live sessions & expert recordings for '
                        'behavioral health professionals.',
                    style: AppTypography.style(
                      fontSize: _Ref.descFont * u,
                      height: 1.45,
                      color: AppColors.textBody,
                    ),
                  ),
                ),
                SizedBox(height: 14 * u),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: edge),
                  child: _SearchBar(
                    u: u,
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() => _query = v),
                    onFilter: () => _showFilterSheet(u),
                    saved: _savedMode,
                    onSaved: _toggleBookmark,
                  ),
                ),
                SizedBox(height: 12 * u),
                _FilterChips(
                  u: u,
                  edge: edge,
                  selected: _filter,
                  onSelect: (f) => setState(() => _filter = f),
                ),
                SizedBox(height: 18 * u),
                ...sections,
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showWebinarOptions(WebinarItem w, double u) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18 * u),
        ),
      ),
      builder: (sheetContext) {
        final isSaved = _bookmarkedIds.contains(w.id);

        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(
                  isSaved
                      ? Icons.bookmark_remove_rounded
                      : Icons.bookmark_add_outlined,
                  color: AppColors.primary,
                ),
                title: Text(isSaved ? 'Remove bookmark' : 'Save webinar'),
                onTap: () {
                  setState(() {
                    if (isSaved) {
                      _bookmarkedIds.remove(w.id);
                    } else {
                      _bookmarkedIds.add(w.id);
                    }
                  });
                  Navigator.pop(sheetContext);
                  _snack(isSaved ? 'Bookmark removed' : 'Webinar saved');
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.open_in_new_rounded,
                  color: AppColors.primary,
                ),
                title: const Text('View webinar'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _open(w);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  double _upcomingCardHeight(double u) =>
      _Ref.upcomingHeaderH * u + 106 * u;
}

// ---------------------------------------------------------------------------
// Search
// ---------------------------------------------------------------------------

class _SearchBar extends StatelessWidget {
  const _SearchBar({
    required this.u,
    required this.controller,
    required this.onChanged,
    required this.onFilter,
    required this.saved,
    required this.onSaved,
  });

  final double u;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilter;

  /// "Saved only" toggle (moved here from the old header).
  final bool saved;
  final VoidCallback onSaved;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _Ref.searchH * u,
      padding: EdgeInsets.only(left: 12 * u, right: 4 * u),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12 * u),
        border: Border.all(color: AppColors.primary),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            size: 17 * u,
            color: AppColors.textBody,
          ),
          SizedBox(width: 8 * u),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              style: AppTypography.style(
                fontSize: 11 * u,
                color: AppColors.textPrimaryDark,
              ),
              cursorColor: AppColors.primaryDark,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: 'Search webinars or speakers...',
                hintStyle: AppTypography.style(
                  fontSize: 11 * u,
                  color: AppColors.textBody,
                ),
              ),
            ),
          ),
          Tooltip(
            message: saved ? 'Show all webinars' : 'Show saved webinars',
            child: Material(
              color: saved ? AppColors.primary : AppColors.primaryLight,
              borderRadius: BorderRadius.circular(9 * u),
              child: InkWell(
                onTap: onSaved,
                borderRadius: BorderRadius.circular(9 * u),
                child: SizedBox(
                  width: 28 * u,
                  height: 28 * u,
                  child: Icon(
                    saved
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    size: 16 * u,
                    color: saved
                        ? AppColors.surface
                        : AppColors.white,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 4 * u),
          Material(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(9 * u),
            child: InkWell(
              onTap: onFilter,
              borderRadius: BorderRadius.circular(9 * u),
              child: SizedBox(
                width: 28 * u,
                height: 28 * u,
                child: Icon(
                  Icons.filter_list_rounded,
                  size: 16 * u,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Filter chips
// ---------------------------------------------------------------------------

class _FilterChips extends StatelessWidget {
  const _FilterChips({
    required this.u,
    required this.edge,
    required this.selected,
    required this.onSelect,
  });

  final double u;
  final double edge;
  final _Filter selected;
  final ValueChanged<_Filter> onSelect;

  static const Map<_Filter, String> _labels = {
    _Filter.all: 'All',
    _Filter.live: 'Live',
    _Filter.upcoming: 'Upcoming',
    _Filter.recorded: 'Recorded',
  };

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _Ref.chipH * u,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: edge),
        physics: const BouncingScrollPhysics(),
        children: [
          for (final f in _Filter.values) ...[
            _chip(f),
            SizedBox(width: 7 * u),
          ],
        ],
      ),
    );
  }

  Widget _chip(_Filter f) {
    final active = f == selected;

    return Material(
      color: active ? AppColors.primaryDark : AppColors.surface,
      shape: StadiumBorder(
        side: BorderSide(
          color: active
              ? AppColors.primaryDark
              : AppColors.borderLight,
        ),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: () => onSelect(f),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 13 * u),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (f == _Filter.live) ...[
                Container(
                  width: 5 * u,
                  height: 5 * u,
                  decoration: BoxDecoration(
                    color: active
                        ? AppColors.surface
                        : AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: 5 * u),
              ],
              Text(
                _labels[f]!,
                style: AppTypography.style(
                  fontSize: 10.6 * u,
                  fontWeight: active
                      ? FontWeight.w700
                      : FontWeight.w500,
                  color: active
                      ? AppColors.surface
                      : AppColors.textPrimaryDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Section header
// ---------------------------------------------------------------------------

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.u,
    required this.title,
    required this.onSeeAll,
    this.liveDot = false,
  });

  final double u;
  final String title;
  final VoidCallback onSeeAll;
  final bool liveDot;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (liveDot) ...[
          Container(
            width: 7 * u,
            height: 7 * u,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.error,
                  spreadRadius: 2.5 * u,
                ),
              ],
            ),
          ),
          SizedBox(width: 9 * u),
        ],
        Expanded(
          child: Text(
            title,
            style: AppTypography.style(
              fontSize: _Ref.sectionFont * u,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimaryDark,
              letterSpacing: -0.2 * u,
            ),
          ),
        ),
        GestureDetector(
          onTap: onSeeAll,
          child: Text(
            'See all',
            style: AppTypography.style(
              fontSize: _Ref.seeAllFont * u,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDark,
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Live card
// ---------------------------------------------------------------------------

class _LiveCard extends StatelessWidget {
  const _LiveCard({
    required this.u,
    required this.item,
    required this.onTap,
    required this.onMore,
  });

  final double u;
  final WebinarItem item;
  final VoidCallback onTap;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      u: u,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: _Ref.liveImageH * u,
            child: Stack(
              fit: StackFit.expand,
              children: [
                _NetImage(url: item.imageUrl, u: u),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.textPrimaryOverlayMedium,
                        AppColors.textPrimaryOverlayFaint,
                      ],
                    ),
                  ),
                ),

                if (item.watchingLabel.isNotEmpty)
                  Positioned(
                    top: 9 * u,
                    right: 9 * u,
                    child: _Badge(
                      u: u,
                      color: AppColors.textPrimaryOverlay75,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.visibility_outlined,
                            size: 10 * u,
                            color: AppColors.surface,
                          ),

                        ],
                      ),
                    ),
                  ),
                Center(
                  child: Container(
                    width: 42 * u,
                    height: 42 * u,
                    decoration: BoxDecoration(
                      color: AppColors.textPrimary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: AppColors.surface,
                      size: 26 * u,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(11 * u, 11 * u, 4 * u, 12 * u),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Avatar(
                  u: u,
                  url: item.speakerAvatarUrl.isNotEmpty
                      ? item.speakerAvatarUrl
                      : item.imageUrl,
                  name: item.speaker,
                ),
                SizedBox(width: 10 * u),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(
                          fontSize: 12.6 * u,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimaryDark,
                          height: 1.3,
                          letterSpacing: -0.2 * u,
                        ),
                      ),
                      SizedBox(height: 4 * u),
                      Text(
                        [
                          item.speaker,
                          item.startedLabel,
                        ].where((e) => e.isNotEmpty).join(' · '),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(
                          fontSize: 9.4 * u,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 8 * u),
                      Wrap(
                        spacing: 6 * u,
                        runSpacing: 6 * u,
                        children: [

                          _Tag(u: u, text: item.category, green: true),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onMore,
                  visualDensity: VisualDensity.compact,
                  icon: Icon(
                    Icons.more_vert_rounded,
                    size: 18 * u,
                    color: AppColors.textBody,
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

// ---------------------------------------------------------------------------
// Upcoming card
// ---------------------------------------------------------------------------

class _UpcomingCard extends StatelessWidget {
  const _UpcomingCard({
    required this.u,
    required this.item,
    required this.width,
    required this.reminded,
    required this.onTap,
    required this.onRemind,
  });

  final double u;
  final WebinarItem item;
  final double width;
  final bool reminded;
  final VoidCallback onTap;
  final VoidCallback onRemind;

  @override
  Widget build(BuildContext context) {
    final colors = item.headerColors.length >= 2
        ? item.headerColors
        : [AppColors.primaryA, AppColors.primaryB];

    return SizedBox(
      width: width,
      child: _CardShell(
        u: u,
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: _Ref.upcomingHeaderH * u,
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: colors,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: -40 * u,
                    top: -30 * u,
                    child: _Ring(size: 130 * u),
                  ),
                  Positioned(
                    right: -10 * u,
                    top: -5 * u,
                    child: _Ring(size: 80 * u),
                  ),
                  Padding(
                    padding: EdgeInsets.all(9 * u),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _DateBadge(
                          u: u,
                          month: item.month,
                          day: item.day,
                        ),
                        const Spacer(),
                        Text(
                          'WEBINAR · ${item.timeLabel}'.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.style(
                            fontSize: 7.6 * u,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.2 * u,
                            color: AppColors.surfaceOverlay85,
                          ),
                        ),
                        SizedBox(height: 2 * u),
                        Text(
                          item.bannerTitle.isNotEmpty
                              ? item.bannerTitle
                              : item.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.style(
                            fontSize: 11.6 * u,
                            fontWeight: FontWeight.w800,
                            color: AppColors.surface,
                            height: 1.15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(10 * u, 10 * u, 10 * u, 10 * u),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 30 * u,
                    child: Text(
                      item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.style(
                        fontSize: 10.8 * u,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimaryDark,
                        height: 1.3,
                      ),
                    ),
                  ),
                  SizedBox(height: 4 * u),
                  Text(
                    [
                      item.speaker,
                      item.durationLabel,
                    ].where((e) => e.isNotEmpty).join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      fontSize: 9 * u,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 10 * u),
                  Row(
                    children: [


                      _RemindButton(
                        u: u,
                        reminded: reminded,
                        onTap: onRemind,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateBadge extends StatelessWidget {
  const _DateBadge({
    required this.u,
    required this.month,
    required this.day,
  });

  final double u;
  final String month;
  final String day;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 7 * u,
        vertical: 3 * u,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(7 * u),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            month,
            style: AppTypography.style(
              fontSize: 6.8 * u,
              fontWeight: FontWeight.w700,
              color: AppColors.textBody,
              height: 1.1,
            ),
          ),
          Text(
            day,
            style: AppTypography.style(
              fontSize: 13.5 * u,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimaryDark,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

class _Ring extends StatelessWidget {
  const _Ring({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.surfaceOverlay10,
          width: 1.2,
        ),
      ),
    );
  }
}

class _RemindButton extends StatelessWidget {
  const _RemindButton({
    required this.u,
    required this.reminded,
    required this.onTap,
  });

  final double u;
  final bool reminded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = reminded ? AppColors.primaryDark : AppColors.surface;

    return Material(
      color: reminded
          ? AppColors.iconBackground
          : AppColors.primaryDark,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 10 * u,
            vertical: 6 * u,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                reminded
                    ? Icons.notifications_active_rounded
                    : Icons.notifications_none_rounded,
                size: 12 * u,
                color: fg,
              ),
              SizedBox(width: 4 * u),
              Text(
                reminded ? 'Reminder set' : 'Remind me',
                style: AppTypography.style(
                  fontSize: 9.4 * u,
                  fontWeight: FontWeight.w700,
                  color: fg,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Recorded card
// ---------------------------------------------------------------------------

class _RecordedCard extends StatelessWidget {
  const _RecordedCard({
    required this.u,
    required this.item,
    required this.onTap,
  });

  final double u;
  final WebinarItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      u: u,
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(9 * u),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10 * u),
              child: SizedBox(
                width: 92 * u,
                height: 64 * u,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _NetImage(url: item.imageUrl, u: u),
                    Center(
                      child: Container(
                        width: 24 * u,
                        height: 24 * u,
                        decoration: BoxDecoration(
                          color: AppColors.textPrimary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: AppColors.surface,
                          size: 15 * u,
                        ),
                      ),
                    ),
                    if (item.durationLabel.isNotEmpty)
                      Positioned(
                        right: 4 * u,
                        bottom: 4 * u,
                        child: _Badge(
                          u: u,
                          color: AppColors.textPrimaryOverlayStrong,
                          child: Text(
                            item.durationLabel,
                            style: _badgeText(u, size: 7.4),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 10 * u),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      fontSize: 10.8 * u,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimaryDark,
                      height: 1.3,
                    ),
                  ),
                  SizedBox(height: 3 * u),
                  Text(
                    [
                      item.speaker,

                    ].where((e) => e.isNotEmpty).join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      fontSize: 9 * u,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 6 * u),
                  Wrap(
                    spacing: 5 * u,
                    runSpacing: 5 * u,
                    children: [

                      _Tag(u: u, text: item.category, green: true),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared components
// ---------------------------------------------------------------------------


class _CardShell extends StatelessWidget {
  const _CardShell({
    required this.u,
    required this.onTap,
    required this.child,
  });

  final double u;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(_Ref.radius * u),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_Ref.radius * u),
        splashColor: AppColors.primary.withValues(alpha: 0.06),
        highlightColor: AppColors.primary.withValues(alpha: 0.03),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(_Ref.radius * u),
            border: Border.all(
              color: AppColors.borderLight,
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}


TextStyle _badgeText(double u, {double size = 8.4}) =>
    AppTypography.style(
      fontSize: size * u,
      fontWeight: FontWeight.w700,
      color: AppColors.surface,
      height: 1.2,
    );

class _Badge extends StatelessWidget {
  const _Badge({
    required this.u,
    required this.color,
    required this.child,
  });

  final double u;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 6 * u,
        vertical: 3 * u,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(5 * u),
      ),
      child: child,
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({
    required this.u,
    required this.text,
    this.green = false,
  });

  final double u;
  final String text;
  final bool green;

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 6 * u,
        vertical: 3 * u,
      ),
      decoration: BoxDecoration(
        color: green
            ? AppColors.iconBackground
            : AppColors.primary,
        borderRadius: BorderRadius.circular(5 * u),
      ),
      child: Text(
        text,
        style: AppTypography.style(
          fontSize: 8.4 * u,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
          height: 1.2,
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.u,
    required this.url,
    required this.name,
  });

  final double u;
  final String url;
  final String name;

  @override
  Widget build(BuildContext context) {
    final size = 34 * u;

    final initials = name
        .replaceAll('Dr. ', '')
        .split(' ')
        .where((e) => e.isNotEmpty)
        .take(2)
        .map((e) => e[0])
        .join();

    Widget fallback() => Container(
      color: AppColors.iconBackground,
      alignment: Alignment.center,
      child: Text(
        initials,
        style: AppTypography.style(
          fontSize: 11 * u,
          fontWeight: FontWeight.w700,
          color: AppColors.primaryDark,
        ),
      ),
    );

    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(1.6 * u),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary,
      ),
      child: Container(
        padding: EdgeInsets.all(1.4 * u),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.surface,
        ),
        child: ClipOval(
          child: url.isEmpty
              ? fallback()
              : Image.network(
            url,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => fallback(),
          ),
        ),
      ),
    );
  }
}

class _NetImage extends StatelessWidget {
  const _NetImage({
    required this.url,
    required this.u,
  });

  final String url;
  final double u;

  @override
  Widget build(BuildContext context) {
    final clean = url.trim();

    Widget fallback() => Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryA,
            AppColors.primaryB,
          ],
        ),
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.ondemand_video_rounded,
        color: AppColors.surface,
        size: 28 * u,
      ),
    );

    if (clean.isEmpty) return fallback();

    if (clean.startsWith('http://') ||
        clean.startsWith('https://')) {
      return Image.network(
        clean,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => fallback(),
        loadingBuilder: (_, child, progress) {
          return progress == null ? child : fallback();
        },
      );
    }

    return Image.asset(
      clean,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => fallback(),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.u,
    required this.text,
  });

  final double u;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 40 * u,
        horizontal: 24 * u,
      ),
      child: Column(
        children: [
          Container(
            width: 60 * u,
            height: 60 * u,
            decoration: BoxDecoration(
              color: AppColors.iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.ondemand_video_rounded,
              color: AppColors.primary,
              size: 28 * u,
            ),
          ),
          SizedBox(height: 12 * u),
          Text(
            text,
            textAlign: TextAlign.center,
            style: AppTypography.style(
              fontSize: 11 * u,
              color: AppColors.textBody,
            ),
          ),
        ],
      ),
    );
  }
}