// lib/features/ask_expert/consultation_history_screen.dart
//
// Consultation History screen.
//
// Layout:
//   • Shared MbgAppHeader (back + "Consultation History" + bell + profile)
//   • Shared MbgHeroBanner (same banner as every screen)
//   • Teal overview card — total count, status distribution bar, legend
//   • Search field (focus-aware border)
//   • Status filter chips with live counts
//   • Requests grouped by month
//   • Consultation cards — topic, status, title, meta, urgency meter,
//     progress tracker (open requests) or expert reply (answered ones)
//
// Colour: the palette is single-hue (primary + neutrals), so statuses are
// told apart by *treatment* (outline → tint → solid → muted) instead of
// new colours. This keeps the screen consistent with the rest of the app.
//
// Sizes scale gently with `u = screenWidth / 360` (clamped 0.92–1.15).
//
// Data: `_demoConsultations` is sample data. Replace it with your API /
// Riverpod provider — the UI only needs a List<Consultation>.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 360;

  // Radii
  static double radiusLg = 16;
  static double radius = 12;
  static double radiusSm = 9;

  // Type scale
  static double section = 15.5;
  static double cardTitle = 15;
  static double cardBody = 13;
  static double meta = 12;
  static double chip = 11.5;
  static double overline = 10.5;
}

// ---------------------------------------------------------------------------
// Model + sample data
// ---------------------------------------------------------------------------

enum ConsultTopic { question, scenario, risk }

enum ConsultStatus { pending, inReview, answered, closed }

enum ConsultUrgency { standard, high, urgent }

class Consultation {
  Consultation({
    required this.id,
    required this.topic,
    required this.title,
    required this.submittedOn,
    required this.status,
    required this.urgency,
    this.area,
    this.expertName,
    this.replyPreview,
  });

  final String id;
  final ConsultTopic topic;
  final String title;
  final DateTime submittedOn;
  final ConsultStatus status;
  final ConsultUrgency urgency;
  final String? area; // Related Area from the form
  final String? expertName;
  final String? replyPreview;
}

// TODO: replace with data from your API / provider.
final _demoConsultations = <Consultation>[
  Consultation(
    id: 'C-1048',
    topic: ConsultTopic.risk,
    title: 'Client expressed passive safety concerns during session',
    submittedOn: DateTime(2026, 11, 12),
    status: ConsultStatus.inReview,
    urgency: ConsultUrgency.urgent,
    area: 'Patient Safety',
  ),
  Consultation(
    id: 'C-1041',
    topic: ConsultTopic.question,
    title: 'Best practice for documenting missed appointments',
    submittedOn: DateTime(2026, 11, 8),
    status: ConsultStatus.answered,
    urgency: ConsultUrgency.standard,
    area: 'Documentation',
    expertName: 'Dr. Mills',
    replyPreview:
    'Document the missed session the same day, note outreach attempts, '
        'and record the follow-up plan in the client chart.',
  ),
  Consultation(
    id: 'C-1036',
    topic: ConsultTopic.scenario,
    title: 'Family conflict affecting adolescent treatment plan',
    submittedOn: DateTime(2026, 11, 3),
    status: ConsultStatus.pending,
    urgency: ConsultUrgency.high,
    area: 'Clinical Practice',
  ),
  Consultation(
    id: 'C-1022',
    topic: ConsultTopic.question,
    title: 'Medication side-effect reporting process',
    submittedOn: DateTime(2026, 10, 21),
    status: ConsultStatus.closed,
    urgency: ConsultUrgency.standard,
    area: 'Medication',
    expertName: 'Dr. Giles',
    replyPreview:
    'Use the incident form and notify the prescriber within '
        '24 hours. Resolved.',
  ),
];

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

IconData _topicIcon(ConsultTopic t) {
  switch (t) {
    case ConsultTopic.question:
      return Icons.help_outline_rounded;
    case ConsultTopic.scenario:
      return Icons.assignment_outlined;
    case ConsultTopic.risk:
      return Icons.gpp_maybe_outlined;
  }
}

String _topicLabel(ConsultTopic t) {
  switch (t) {
    case ConsultTopic.question:
      return 'Question';
    case ConsultTopic.scenario:
      return 'Client Scenario';
    case ConsultTopic.risk:
      return 'Risk Concern';
  }
}

String _statusLabel(ConsultStatus s) {
  switch (s) {
    case ConsultStatus.pending:
      return 'Pending';
    case ConsultStatus.inReview:
      return 'In Review';
    case ConsultStatus.answered:
      return 'Answered';
    case ConsultStatus.closed:
      return 'Closed';
  }
}

/// Same tonal steps, but in white — for the teal overview card.
Color _statusToneOnTeal(ConsultStatus s) {
  switch (s) {
    case ConsultStatus.pending:
      return AppColors.surface.withOpacity(0.35);
    case ConsultStatus.inReview:
      return AppColors.surface.withOpacity(0.65);
    case ConsultStatus.answered:
      return AppColors.surface;
    case ConsultStatus.closed:
      return AppColors.surface.withOpacity(0.18);
  }
}

/// Visible teal border used on cards, search box and chips.
Color get _border => AppColors.primary.withOpacity(0.22);

/// Left accent stripe colour per status (single hue, different strength).
Color _statusAccent(ConsultStatus s) {
  switch (s) {
    case ConsultStatus.pending:
      return AppColors.primary.withOpacity(0.35);
    case ConsultStatus.inReview:
      return AppColors.primary.withOpacity(0.7);
    case ConsultStatus.answered:
      return AppColors.primary;
    case ConsultStatus.closed:
      return AppColors.textBody.withOpacity(0.35);
  }
}

/// Soft shadow so white cards lift off the mint page background.
List<BoxShadow> _cardShadow(double u) => [
  BoxShadow(
    color: AppColors.primary.withOpacity(0.08),
    blurRadius: 18 * u,
    offset: Offset(0, 6 * u),
  ),
];

String _urgencyLabel(ConsultUrgency u) {
  switch (u) {
    case ConsultUrgency.standard:
      return 'Standard';
    case ConsultUrgency.high:
      return 'High';
    case ConsultUrgency.urgent:
      return 'Urgent';
  }
}

int _urgencyLevel(ConsultUrgency u) {
  switch (u) {
    case ConsultUrgency.standard:
      return 1;
    case ConsultUrgency.high:
      return 2;
    case ConsultUrgency.urgent:
      return 3;
  }
}

bool _isOpen(ConsultStatus s) =>
    s == ConsultStatus.pending || s == ConsultStatus.inReview;

const List<String> _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

const List<String> _monthsFull = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

String _date(DateTime d) => '${_months[d.month - 1]} ${d.day}, ${d.year}';

String _monthYear(DateTime d) => '${_monthsFull[d.month - 1]} ${d.year}';

String _ago(DateTime d) {
  final now = DateTime.now();
  final days = DateTime(now.year, now.month, now.day)
      .difference(DateTime(d.year, d.month, d.day))
      .inDays;
  if (days <= 0) return 'today';
  if (days == 1) return 'yesterday';
  if (days < 7) return '$days days ago';
  if (days < 30) {
    final w = days ~/ 7;
    return w == 1 ? '1 week ago' : '$w weeks ago';
  }
  if (days < 365) {
    final m = days ~/ 30;
    return m == 1 ? '1 month ago' : '$m months ago';
  }
  final y = days ~/ 365;
  return y == 1 ? '1 year ago' : '$y years ago';
}

/// "Dr. Mills" → "M", "Sarah Giles" → "SG"
String _initials(String name) {
  final parts = name
      .split(RegExp(r'\s+'))
      .where((p) => p.isNotEmpty && !p.endsWith('.'))
      .toList();
  if (parts.isEmpty) return name.isNotEmpty ? name[0].toUpperCase() : '?';
  return parts.take(2).map((p) => p[0].toUpperCase()).join();
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class ConsultationHistoryScreen extends StatefulWidget {
  const ConsultationHistoryScreen({super.key, this.consultations});

  /// Pass real data here. If null, sample data is shown.
  final List<Consultation>? consultations;

  @override
  State<ConsultationHistoryScreen> createState() =>
      _ConsultationHistoryScreenState();
}

class _ConsultationHistoryScreenState extends State<ConsultationHistoryScreen> {
  ConsultStatus? _filter; // null = All
  String _query = '';
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<Consultation> get _all => widget.consultations ?? _demoConsultations;

  List<Consultation> get _visible {
    final q = _query.trim().toLowerCase();
    final list = _all.where((c) {
      final statusOk = _filter == null || c.status == _filter;
      final queryOk =
          q.isEmpty ||
              c.title.toLowerCase().contains(q) ||
              c.id.toLowerCase().contains(q) ||
              (c.area ?? '').toLowerCase().contains(q);
      return statusOk && queryOk;
    }).toList();
    list.sort((a, b) => b.submittedOn.compareTo(a.submittedOn));
    return list;
  }

  bool get _hasActiveFilter => _filter != null || _query.trim().isNotEmpty;

  void _resetFilters() {
    _searchCtrl.clear();
    FocusScope.of(context).unfocus();
    setState(() {
      _filter = null;
      _query = '';
    });
  }

  // TODO: wire these to AppRouter.
  void _open(String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(name)));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.15).toDouble();

    final all = _all;
    final visible = _visible;

    final counts = <ConsultStatus, int>{
      for (final s in ConsultStatus.values)
        s: all.where((c) => c.status == s).length,
    };
    final urgentOpen = all
        .where((c) => c.urgency == ConsultUrgency.urgent && _isOpen(c.status))
        .length;

    // Group by month (list is already sorted newest first; map keeps order)
    final groups = <String, List<Consultation>>{};
    for (final c in visible) {
      groups.putIfAbsent(_monthYear(c.submittedOn), () => []).add(c);
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        // Halka mint page background — white cards ab alag dikhte hain.
        backgroundColor: AppColors.backgroundSoft,
        body: SafeArea(
          bottom: false,
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            behavior: HitTestBehavior.translucent,
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              // Same page padding as every other screen.
              padding: MbgAppHeader.pagePadding(context, bottom: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ---------- APP BAR (shared, same as every screen) ----------
                  MbgAppHeader(
                    title: '',
                    onBack: () => Navigator.of(context).maybePop(),
                    onBell: () => _open('Notifications'),
                    onProfile: () => _open('Profile'),
                  ),
                  SizedBox(height: 14 * MbgAppHeader.scale(context)),


                  MbgHeroBanner(
                    image: 'assets/images/consultation.jpg',
                    imageAlignment: Alignment(0.4, -0.7),
                    title: 'Consultation History',
                    description:
                    'Follow every request from submission to expert '
                        'reply, all in one place.',
                  ),
                  SizedBox(height: 16 * u),

                  // ---------- Overview ----------
                  _OverviewCard(u: u, counts: counts, urgentOpen: urgentOpen),
                  SizedBox(height: 24 * u),

                  // ---------- Search ----------
                  _SearchBox(
                    u: u,
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() => _query = v),
                    onClear: () {
                      _searchCtrl.clear();
                      setState(() => _query = '');
                    },
                  ),
                  SizedBox(height: 12 * u),

                  // ---------- Filter chips ----------
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    clipBehavior: Clip.none,
                    child: Row(
                      children: [
                        _FilterChip(
                          u: u,
                          label: 'All',
                          count: all.length,
                          selected: _filter == null,
                          onTap: () => setState(() => _filter = null),
                        ),
                        for (final s in ConsultStatus.values) ...[
                          SizedBox(width: 8 * u),
                          _FilterChip(
                            u: u,
                            label: _statusLabel(s),
                            count: counts[s] ?? 0,
                            selected: _filter == s,
                            onTap: () => setState(() => _filter = s),
                          ),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(height: 26 * u),

                  // ---------- Section heading ----------
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Teal accent bar — same as Home "My Activity".
                      Container(
                        width: 4 * u,
                        height: 18 * u,
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(2 * u),
                        ),
                      ),
                      SizedBox(width: 8 * u),
                      Text(
                        _filter == null
                            ? 'Your Requests'
                            : '${_statusLabel(_filter!)} Requests',
                        style: AppTypography.style(
                          fontSize: _Ref.section * u,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const Spacer(),
                      if (_hasActiveFilter)
                        _TextAction(
                          u: u,
                          label: 'Clear filters',
                          onTap: _resetFilters,
                        ),
                    ],
                  ),
                  SizedBox(height: 14 * u),

                  // ---------- List ----------
                  if (visible.isEmpty)
                    _EmptyState(
                      u: u,
                      canReset: _hasActiveFilter,
                      onReset: _resetFilters,
                    )
                  else
                    ..._buildGroups(u, groups),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildGroups(double u, Map<String, List<Consultation>> groups) {
    final out = <Widget>[];
    var first = true;
    groups.forEach((month, items) {
      if (!first) out.add(SizedBox(height: 22 * u));
      first = false;
      out.add(_MonthHeader(u: u, label: month, count: items.length));
      out.add(SizedBox(height: 12 * u));
      for (var i = 0; i < items.length; i++) {
        if (i > 0) out.add(SizedBox(height: 12 * u));
        final c = items[i];
        out.add(
          _ConsultationCard(u: u, item: c, onTap: () => _open('Open ${c.id}')),
        );
      }
    });
    return out;
  }
}

// Header → shared MbgAppHeader (lib/widgets/mbg_app_header.dart)

// ---------------------------------------------------------------------------
// Overview card
// ---------------------------------------------------------------------------

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
    required this.u,
    required this.counts,
    required this.urgentOpen,
  });

  final double u;
  final Map<ConsultStatus, int> counts;
  final int urgentOpen;

  @override
  Widget build(BuildContext context) {
    final total = counts.values.fold<int>(0, (a, b) => a + b);
    final open =
        (counts[ConsultStatus.pending] ?? 0) +
            (counts[ConsultStatus.inReview] ?? 0);

    return Container(
      padding: EdgeInsets.fromLTRB(16 * u, 16 * u, 16 * u, 16 * u),
      decoration: BoxDecoration(
        // Teal card — same family as the banner overlay.
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, AppColors.primary],
        ),
        borderRadius: BorderRadius.circular(_Ref.radiusLg * u),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.25),
            blurRadius: 16 * u,
            offset: Offset(0, 6 * u),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'OVERVIEW',
                      style: AppTypography.style(
                        fontSize: _Ref.overline * u,
                        fontWeight: FontWeight.w700,
                        color: AppColors.surface.withOpacity(0.8),
                      ).copyWith(letterSpacing: 0.9),
                    ),
                    SizedBox(height: 6 * u),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '$total',
                            style: AppTypography.style(
                              fontSize: 28 * u,
                              fontWeight: FontWeight.w700,
                              color: AppColors.surface,
                              height: 1.0,
                            ),
                          ),
                          TextSpan(
                            text: total == 1 ? '  request' : '  requests',
                            style: AppTypography.style(
                              fontSize: 13 * u,
                              fontWeight: FontWeight.w500,
                              color: AppColors.surface.withOpacity(0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 4 * u),
                    Text(
                      open == 0
                          ? 'Nothing awaiting a response'
                          : '$open awaiting expert response',
                      style: AppTypography.style(
                        fontSize: _Ref.meta * u,
                        color: AppColors.surface.withOpacity(0.85),
                      ),
                    ),
                  ],
                ),
              ),
              if (urgentOpen > 0) ...[
                SizedBox(width: 10 * u),
                _AttentionTag(u: u, count: urgentOpen),
              ],
            ],
          ),
          SizedBox(height: 16 * u),
          _DistributionBar(u: u, counts: counts, total: total),
          SizedBox(height: 14 * u),
          Row(
            children: [
              for (final s in ConsultStatus.values)
                Expanded(
                  child: _LegendItem(
                    u: u,
                    color: _statusToneOnTeal(s),
                    count: counts[s] ?? 0,
                    label: _statusLabel(s),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AttentionTag extends StatelessWidget {
  const _AttentionTag({required this.u, required this.count});

  final double u;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9 * u, vertical: 5 * u),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.priority_high_rounded,
            size: 13 * u,
            color: AppColors.primary,
          ),
          SizedBox(width: 3 * u),
          Text(
            '$count urgent open',
            style: AppTypography.style(
              fontSize: _Ref.chip * u,
              fontWeight: FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _DistributionBar extends StatelessWidget {
  const _DistributionBar({
    required this.u,
    required this.counts,
    required this.total,
  });

  final double u;
  final Map<ConsultStatus, int> counts;
  final int total;

  @override
  Widget build(BuildContext context) {
    final h = 8 * u;
    if (total == 0) {
      return Container(
        height: h,
        decoration: BoxDecoration(
          color: AppColors.surface.withOpacity(0.18),
          borderRadius: BorderRadius.circular(h),
        ),
      );
    }

    final present = ConsultStatus.values
        .where((s) => (counts[s] ?? 0) > 0)
        .toList();

    return SizedBox(
      height: h,
      child: Row(
        children: [
          for (var i = 0; i < present.length; i++)
            Expanded(
              flex: counts[present[i]]!,
              child: Container(
                margin: EdgeInsets.only(
                  right: i == present.length - 1 ? 0 : 3 * u,
                ),
                decoration: BoxDecoration(
                  color: _statusToneOnTeal(present[i]),
                  borderRadius: BorderRadius.circular(h),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.u,
    required this.color,
    required this.count,
    required this.label,
  });

  final double u;
  final Color color;
  final int count;
  final String label;

  @override
  Widget build(BuildContext context) {
    final dot = 7 * u;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: dot,
              height: dot,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            SizedBox(width: 6 * u),
            Text(
              '$count',
              style: AppTypography.style(
                fontSize: 15 * u,
                fontWeight: FontWeight.w700,
                color: AppColors.surface,
                height: 1.1,
              ),
            ),
          ],
        ),
        SizedBox(height: 2 * u),
        Padding(
          padding: EdgeInsets.only(left: dot + 6 * u),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.style(
              fontSize: 11 * u,
              fontWeight: FontWeight.w500,
              color: AppColors.surface.withOpacity(0.85),
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Search + filters
// ---------------------------------------------------------------------------

class _SearchBox extends StatefulWidget {
  const _SearchBox({
    required this.u,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  final double u;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  State<_SearchBox> createState() => _SearchBoxState();
}

class _SearchBoxState extends State<_SearchBox> {
  final _focus = FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (_focused != _focus.hasFocus) {
        setState(() => _focused = _focus.hasFocus);
      }
    });
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final u = widget.u;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      height: 46 * u,
      padding: EdgeInsets.only(left: 14 * u, right: 6 * u),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(_Ref.radius * u),
        border: Border.all(
          color: _focused ? AppColors.primary : _border,
          width: _focused ? 1.4 : 1.2,
        ),
        boxShadow: _cardShadow(u),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search_rounded,
            color: _focused ? AppColors.primary : AppColors.textBody,
            size: 20 * u,
          ),
          SizedBox(width: 10 * u),
          Expanded(
            child: TextField(
              controller: widget.controller,
              focusNode: _focus,
              onChanged: widget.onChanged,
              textInputAction: TextInputAction.search,
              cursorColor: AppColors.primary,
              style: AppTypography.style(
                fontSize: 13.5 * u,
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                hintText: 'Search by title, ID or area',
                hintStyle: AppTypography.style(
                  fontSize: 13.5 * u,
                  color: AppColors.textBody.withOpacity(0.75),
                ),
              ),
            ),
          ),
          if (widget.controller.text.isNotEmpty)
            InkResponse(
              onTap: widget.onClear,
              radius: 18 * u,
              child: Padding(
                padding: EdgeInsets.all(8 * u),
                child: Container(
                  width: 18 * u,
                  height: 18 * u,
                  decoration: BoxDecoration(
                    color: AppColors.textBody.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.close_rounded,
                    color: AppColors.textBody,
                    size: 12 * u,
                  ),
                ),
              ),
            )
          else
            SizedBox(width: 8 * u),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.u,
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final double u;
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? AppColors.surface : AppColors.textPrimary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      decoration: ShapeDecoration(
        color: selected ? AppColors.primary : AppColors.surface,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected ? AppColors.primary : _border,
            width: 1.2,
          ),
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.fromLTRB(14 * u, 8 * u, 8 * u, 8 * u),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: AppTypography.style(
                    fontSize: 12.5 * u,
                    fontWeight: FontWeight.w600,
                    color: fg,
                  ),
                ),
                SizedBox(width: 7 * u),
                Container(
                  constraints: BoxConstraints(minWidth: 20 * u),
                  padding: EdgeInsets.symmetric(
                    horizontal: 6 * u,
                    vertical: 1.5 * u,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? AppColors.surface.withOpacity(0.22)
                        : AppColors.primaryBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$count',
                    textAlign: TextAlign.center,
                    style: AppTypography.style(
                      fontSize: 11 * u,
                      fontWeight: FontWeight.w700,
                      color: selected ? AppColors.surface : AppColors.primary,
                    ),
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

class _TextAction extends StatelessWidget {
  const _TextAction({
    required this.u,
    required this.label,
    required this.onTap,
  });

  final double u;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4 * u, vertical: 4 * u),
        child: Text(
          label,
          style: AppTypography.style(
            fontSize: 12.5 * u,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Month header
// ---------------------------------------------------------------------------

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({
    required this.u,
    required this.label,
    required this.count,
  });

  final double u;
  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label.toUpperCase(),
          style: AppTypography.style(
            fontSize: _Ref.overline * u,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ).copyWith(letterSpacing: 0.9),
        ),
        SizedBox(width: 10 * u),
        Expanded(child: Container(height: 1, color: _border)),
        SizedBox(width: 10 * u),
        Text(
          '$count',
          style: AppTypography.style(
            fontSize: _Ref.overline * u,
            fontWeight: FontWeight.w700,
            color: AppColors.textBody,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Consultation card
// ---------------------------------------------------------------------------

class _ConsultationCard extends StatelessWidget {
  const _ConsultationCard({
    required this.u,
    required this.item,
    required this.onTap,
  });

  final double u;
  final Consultation item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = item;

    Widget? detail;
    if (c.replyPreview != null) {
      detail = _ReplyPreview(u: u, expertName: c.expertName, text: c.replyPreview!);
    } else if (_isOpen(c.status)) {
      detail = _ProgressTrack(u: u, status: c.status);
    }

    final stripe = 5 * u;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_Ref.radiusLg * u),
        boxShadow: _cardShadow(u),
      ),
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_Ref.radiusLg * u),
          // Visible teal border (pehle bahut halka grey tha).
          side: BorderSide(color: _border, width: 1.2),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(left: stripe),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // ---------- Header band (mint) ----------
                    Container(
                      padding: EdgeInsets.fromLTRB(12 * u, 10 * u, 12 * u, 10 * u),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceMint,
                        border: Border(
                          bottom: BorderSide(color: _border),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 30 * u,
                            height: 30 * u,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius:
                              BorderRadius.circular(_Ref.radiusSm * u),
                            ),
                            child: Icon(
                              _topicIcon(c.topic),
                              color: AppColors.surface,
                              size: 16 * u,
                            ),
                          ),
                          SizedBox(width: 10 * u),
                          Expanded(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: _topicLabel(c.topic),
                                    style: AppTypography.style(
                                      fontSize: _Ref.meta * u,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  TextSpan(
                                    text: '   ${c.id}',
                                    style: AppTypography.style(
                                      fontSize: _Ref.meta * u,
                                      fontWeight: FontWeight.w500,
                                      color: AppColors.textBody,
                                    ),
                                  ),
                                ],
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(width: 8 * u),
                          _StatusPill(u: u, status: c.status),
                        ],
                      ),
                    ),

                    // ---------- Body ----------
                    Padding(
                      padding: EdgeInsets.fromLTRB(12 * u, 12 * u, 12 * u, 14 * u),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            c.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.style(
                              fontSize: _Ref.cardTitle * u,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                              height: 1.35,
                            ),
                          ),
                          SizedBox(height: 10 * u),
                          Wrap(
                            spacing: 14 * u,
                            runSpacing: 6 * u,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              _MetaItem(
                                u: u,
                                icon: Icons.calendar_today_outlined,
                                text: _date(c.submittedOn),
                              ),
                              if (c.area != null)
                                _MetaItem(
                                  u: u,
                                  icon: Icons.label_outline_rounded,
                                  text: c.area!,
                                ),
                              _UrgencyMeter(u: u, urgency: c.urgency),
                            ],
                          ),
                          if (detail != null) ...[
                            SizedBox(height: 14 * u),
                            detail,
                          ],
                        ],
                      ),
                    ),

                    // ---------- Footer band (light teal) ----------
                    Container(
                      padding: EdgeInsets.fromLTRB(12 * u, 10 * u, 8 * u, 10 * u),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBg,
                        border: Border(top: BorderSide(color: _border)),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.schedule_rounded,
                            size: 14 * u,
                            color: AppColors.textBody,
                          ),
                          SizedBox(width: 5 * u),
                          Expanded(
                            child: Text(
                              'Submitted ${_ago(c.submittedOn)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.style(
                                fontSize: _Ref.meta * u,
                                color: AppColors.textBody,
                              ),
                            ),
                          ),
                          Text(
                            'View details',
                            style: AppTypography.style(
                              fontSize: 12.5 * u,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(width: 2 * u),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: AppColors.primary,
                            size: 18 * u,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ---------- Status colour stripe (left edge) ----------
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: stripe,
                child: ColoredBox(color: _statusAccent(c.status)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({required this.u, required this.icon, required this.text});

  final double u;
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13.5 * u, color: AppColors.textBody.withOpacity(0.8)),
        SizedBox(width: 5 * u),
        Text(
          text,
          style: AppTypography.style(
            fontSize: _Ref.meta * u,
            color: AppColors.textBody,
          ),
        ),
      ],
    );
  }
}

/// Status is distinguished by treatment, not by new colours:
/// Pending = outline · In Review = tint · Answered = solid · Closed = muted.
class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.u, required this.status});

  final double u;
  final ConsultStatus status;

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    Color? border;
    bool check = false;

    switch (status) {
      case ConsultStatus.pending:
        bg = AppColors.surface;
        fg = AppColors.primary;
        border = AppColors.primary.withOpacity(0.45);
        break;
      case ConsultStatus.inReview:
        bg = AppColors.primaryBg;
        fg = AppColors.primary;
        break;
      case ConsultStatus.answered:
        bg = AppColors.primary;
        fg = AppColors.surface;
        check = true;
        break;
      case ConsultStatus.closed:
        bg = AppColors.textBody.withOpacity(0.08);
        fg = AppColors.textBody;
        check = true;
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9 * u, vertical: 4 * u),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: border != null ? Border.all(color: border) : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (check)
            Icon(Icons.check_rounded, size: 12 * u, color: fg)
          else
            Container(
              width: 6 * u,
              height: 6 * u,
              decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
            ),
          SizedBox(width: 5 * u),
          Text(
            _statusLabel(status),
            style: AppTypography.style(
              fontSize: _Ref.chip * u,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

/// Three ascending bars, filled by urgency level.
class _UrgencyMeter extends StatelessWidget {
  const _UrgencyMeter({required this.u, required this.urgency});

  final double u;
  final ConsultUrgency urgency;

  @override
  Widget build(BuildContext context) {
    final level = _urgencyLevel(urgency);
    final active = level >= 2 ? AppColors.primary : AppColors.textBody;
    final heights = [5.0, 8.0, 11.0];

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 11 * u,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < 3; i++) ...[
                if (i > 0) SizedBox(width: 2 * u),
                Container(
                  width: 3 * u,
                  height: heights[i] * u,
                  decoration: BoxDecoration(
                    color: i < level ? active : AppColors.borderLight,
                    borderRadius: BorderRadius.circular(1.5 * u),
                  ),
                ),
              ],
            ],
          ),
        ),
        SizedBox(width: 6 * u),
        Text(
          _urgencyLabel(urgency),
          style: AppTypography.style(
            fontSize: _Ref.meta * u,
            fontWeight: level == 3
                ? FontWeight.w700
                : level == 2
                ? FontWeight.w600
                : FontWeight.w400,
            color: level >= 2 ? AppColors.primary : AppColors.textBody,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Card detail blocks
// ---------------------------------------------------------------------------

class _ProgressTrack extends StatelessWidget {
  const _ProgressTrack({required this.u, required this.status});

  final double u;
  final ConsultStatus status;

  int get _step => status == ConsultStatus.inReview ? 1 : 0;

  @override
  Widget build(BuildContext context) {
    final step = _step;
    const labels = ['Submitted', 'In Review', 'Answered'];

    return Container(
      padding: EdgeInsets.fromLTRB(12 * u, 12 * u, 12 * u, 11 * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(_Ref.radius * u),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            step == 1
                ? 'An expert is reviewing your request'
                : 'Waiting to be assigned to an expert',
            style: AppTypography.style(
              fontSize: 12.5 * u,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 12 * u),
          Row(
            children: [
              _dot(0, step),
              Expanded(child: _line(0, step)),
              _dot(1, step),
              Expanded(child: _line(1, step)),
              _dot(2, step),
            ],
          ),
          SizedBox(height: 7 * u),
          Row(
            children: [
              for (var i = 0; i < 3; i++)
                Expanded(
                  child: Text(
                    labels[i],
                    textAlign: i == 0
                        ? TextAlign.left
                        : i == 1
                        ? TextAlign.center
                        : TextAlign.right,
                    style: AppTypography.style(
                      fontSize: 11 * u,
                      fontWeight: i <= step ? FontWeight.w600 : FontWeight.w500,
                      color: i <= step
                          ? AppColors.textPrimary
                          : AppColors.textBody,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dot(int i, int step) {
    final box = 14 * u;
    Widget inner;
    if (i < step) {
      inner = Container(
        width: 8 * u,
        height: 8 * u,
        decoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
      );
    } else if (i == step) {
      inner = Container(
        width: box,
        height: box,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.18),
          shape: BoxShape.circle,
        ),
        child: Container(
          width: 8 * u,
          height: 8 * u,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
        ),
      );
    } else {
      inner = Container(
        width: 8 * u,
        height: 8 * u,
        decoration: BoxDecoration(
          color: AppColors.surface,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.textBody.withOpacity(0.35), width: 1.4),
        ),
      );
    }
    return SizedBox(width: box, height: box, child: Center(child: inner));
  }

  Widget _line(int i, int step) => Container(
    height: 2,
    margin: EdgeInsets.symmetric(horizontal: 4 * u),
    decoration: BoxDecoration(
      color: i < step
          ? AppColors.primary
          : AppColors.textBody.withOpacity(0.18),
      borderRadius: BorderRadius.circular(2),
    ),
  );
}

class _ReplyPreview extends StatelessWidget {
  const _ReplyPreview({
    required this.u,
    required this.expertName,
    required this.text,
  });

  final double u;
  final String? expertName;
  final String text;

  @override
  Widget build(BuildContext context) {
    final avatar = 24 * u;
    return Container(
      padding: EdgeInsets.fromLTRB(12 * u, 11 * u, 12 * u, 12 * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(_Ref.radius * u),
        border: Border.all(color: _border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: avatar,
                height: avatar,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: expertName != null
                    ? Text(
                  _initials(expertName!),
                  style: AppTypography.style(
                    fontSize: 10.5 * u,
                    fontWeight: FontWeight.w700,
                    color: AppColors.surface,
                  ),
                )
                    : Icon(
                  Icons.forum_outlined,
                  size: 13 * u,
                  color: AppColors.surface,
                ),
              ),
              SizedBox(width: 8 * u),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: expertName ?? 'Expert',
                        style: AppTypography.style(
                          fontSize: _Ref.meta * u,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      TextSpan(
                        text: '  replied',
                        style: AppTypography.style(
                          fontSize: _Ref.meta * u,
                          color: AppColors.textBody,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 8 * u),
          Text(
            text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.style(
              fontSize: _Ref.cardBody * u,
              color: AppColors.textBody,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Empty state
// ---------------------------------------------------------------------------

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.u,
    required this.canReset,
    required this.onReset,
  });

  final double u;
  final bool canReset;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 32 * u, horizontal: 24 * u),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(_Ref.radiusLg * u),
        border: Border.all(color: _border, width: 1.2),
      ),
      child: Column(
        children: [
          Container(
            width: 54 * u,
            height: 54 * u,
            decoration: BoxDecoration(
              color: AppColors.primaryBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              canReset ? Icons.search_off_rounded : Icons.inbox_outlined,
              color: AppColors.primary,
              size: 26 * u,
            ),
          ),
          SizedBox(height: 14 * u),
          Text(
            canReset ? 'No matching requests' : 'No consultations yet',
            style: AppTypography.style(
              fontSize: 15 * u,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 6 * u),
          Text(
            canReset
                ? 'Try another status or a different search term.'
                : 'Requests you submit to our experts will appear here.',
            textAlign: TextAlign.center,
            style: AppTypography.style(
              fontSize: 13 * u,
              color: AppColors.textBody,
              height: 1.45,
            ),
          ),
          if (canReset) ...[
            SizedBox(height: 18 * u),
            Material(
              color: AppColors.surface,
              shape: StadiumBorder(side: BorderSide(color: AppColors.primary)),
              child: InkWell(
                customBorder: const StadiumBorder(),
                onTap: onReset,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 18 * u,
                    vertical: 9 * u,
                  ),
                  child: Text(
                    'Clear filters',
                    style: AppTypography.style(
                      fontSize: 12.5 * u,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}