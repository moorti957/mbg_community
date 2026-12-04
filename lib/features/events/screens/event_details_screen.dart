// lib/features/events/screens/event_details_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/features/events/models/event_model.dart';
import 'package:mbg_community/features/events/screens/register_event_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';

/// Horizontal page margin used by the banner, info strip, tabs, cards and
/// footer. Set in build() to the shared MbgAppHeader gap so everything
/// lines up with the header.
double _pageMargin = 16.0;

/// Gap above the first box (banner) and below the last one.
double _pageTop = 14.0;
double _pageBottom = 18.0;

/// All text on this screen is 4% bigger (applies to AppTypography styles
/// too, and still respects the user's own system font-size setting).
double fontScale = 1.04;

/// Below this content width the two overview cards stack vertically.
/// Normal phones (360–430 px wide) stay side-by-side like the reference.
double _twoColumnMinWidth = 300.0;

class EventDetailsScreen extends StatefulWidget {
  final EventModel event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  late EventModel _event;
  int _selectedTab = 0;
  final List<String> _tabs = [
    'Overview',
    'Speakers',
    'Agenda',
    'Resources',
    'FAQs',
  ];

  @override
  void initState() {
    super.initState();
    _event = widget.event;
  }

  // ---------- Bookmark ----------
  void _toggleBookmark() {
    setState(() {
      _event = _event.copyWith(isBookmarked: !_event.isBookmarked);
    });
  }

  static final String _heroFallbackAsset = 'assets/images/event_banner.jpg';

  /// Network image if a URL is set; falls back to a local asset,
  /// and finally to a plain navy box.
  Widget _heroImage() {
    Widget assetImage() => Image.asset(
      _heroFallbackAsset,
      fit: BoxFit.cover,
      alignment: Alignment.centerRight,
      errorBuilder: (_, __, ___) => ColoredBox(color: AppColors.navy),
    );

    final url = _event.imageUrl.trim();
    if (url.isEmpty) return assetImage();

    // Asset path (network URL nahi) ho to seedha asset se load karo
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      return Image.asset(
        url,
        fit: BoxFit.cover,
        alignment: Alignment.centerRight,
        errorBuilder: (_, __, ___) => assetImage(),
      );
    }

    // Network URL
    return Image.network(
      url,
      fit: BoxFit.cover,
      alignment: Alignment.centerRight,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return ColoredBox(
          color: AppColors.paleMint,
          child: Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        );
      },
      errorBuilder: (_, __, ___) => assetImage(),
    );
  }

  // ---------- Share ----------
  void _handleShare() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Share — coming soon')));
  }

  // ---------- Register ----------
  Future<void> _handleRegister() async {
    if (_event.isRegistered) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('You are already registered.')));
      return;
    }

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => RegisterEventScreen(event: _event)),
    );

    if (result == true && mounted) {
      setState(() {
        _event = _event.copyWith(isRegistered: true);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Registered successfully'),
          backgroundColor: AppColors.teal,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    // Same left / right gap as the shared MbgAppHeader.
    final hu = MbgAppHeader.scale(context);
    _pageMargin = MbgAppHeader.screenH * hu;

    // +4% text size for everything on this screen.
    final mq = MediaQuery.of(context);
    final systemScale = mq.textScaler.scale(14) / 14;

    return MediaQuery(
      data: mq.copyWith(textScaler: TextScaler.linear(systemScale)),
      child: Scaffold(
        backgroundColor: AppColors.eventBackground,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // ---------- Header (shared, same as every screen) ----------
              ColoredBox(
                color: AppColors.surface,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    _pageMargin,
                    MbgAppHeader.screenTop * hu,
                    _pageMargin,
                    12 * hu,
                  ),
                  child: MbgAppHeader(
                    title: '',
                    onBack: () => AppRouter.goBack(context),
                    onBell: () => AppRouter.navigateToNotifications(context),
                    onProfile: () => AppRouter.navigateToMyProfile(context),
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildHeroBanner(),
                      _buildInfoStrip(),
                      _buildTabs(),
                      SizedBox(height: 12),
                      _buildTabContent(),
                      // Gap above the fixed footer so the last card
                      // never touches it.
                      SizedBox(height: _pageBottom),
                    ],
                  ),
                ),
              ),
              _buildRegisterFooter(),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // HERO BANNER — shared MbgHeroBanner (same design on every screen).
  // Image: network → asset fallback → navy (via _heroImage()).
  // Bookmark + Share sit top-right; category pill sits just below.
  // =====================================================
  Widget _buildHeroBanner() {
    // Bookmark + Share = 34 + 8 + 34 logical px. Banner ref px mein
    // chahiye, taaki title in buttons ke neeche na jaaye.
    final bs = MbgHeroBanner.scale(context);
    final actionsReserve = (34 + 8 + 34) / bs + 6;

    return Padding(
      padding: EdgeInsets.fromLTRB(_pageMargin, _pageTop, _pageMargin, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MbgHeroBanner(
            imageWidget: _heroImage(),
            title: _event.title,
            description: _event.description,
            // Event titles lambe hote hain — 2 lines tak wrap honge.
            titleMaxLines: 2,
            trailingReserve: actionsReserve,

          ),

          // Category pill (pehle banner ke andar tha; standard banner mein
          // sirf title + description hote hain, isliye ab neeche).

        ],
      ),
    );
  }

  // =====================================================
  // INFO STRIP — date | time | format, below the banner
  // =====================================================
  Widget _buildInfoStrip() {
    return Container(
      margin: EdgeInsets.fromLTRB(_pageMargin, 10, _pageMargin, 10),
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.loginInputBorder, width: 1),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: _infoItem(Icons.calendar_today_outlined, _event.dateLabel),
            ),
            _stripDivider(),
            Expanded(child: _infoItem(Icons.access_time, _event.timeLabel)),


          ],
        ),
      ),
    );
  }

  Widget _stripDivider() {
    return VerticalDivider(
      width: 10,
      thickness: 1,
      indent: 2,
      endIndent: 2,
      color: AppColors.loginInputBorder,
    );
  }

  Widget _infoItem(IconData icon, String title, {String? subtitle}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: AppColors.teal),
          SizedBox(width: 6),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.style().copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppColors.navy,
                    height: 1.25,
                  ),
                ),
                if (subtitle != null && subtitle.isNotEmpty) ...[
                  SizedBox(height: 1),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style().copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // TABS — evenly spaced, teal underline on the active tab
  // =====================================================

  Widget _buildTabs() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: _pageMargin),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.loginInputBorder, width: 1),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_tabs.length, (i) {
            final active = i == _selectedTab;

            return InkWell(
              onTap: () => setState(() => _selectedTab = i),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: active ? AppColors.teal : Colors.transparent,
                      width: 3,
                    ),
                  ),
                ),
                child: Text(
                  _tabs[i],
                  maxLines: 1,
                  style: AppTypography.style(active: active).copyWith(
                    fontSize: 13,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w600,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // =====================================================
  // TAB CONTENT
  // =====================================================
  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 1:
        return _buildSpeakersTab();
      case 2:
        return _buildAgendaTab();
      case 3:
        return _buildResourcesTab();
      case 4:
        return _buildFaqTab();
      default:
        return _buildOverviewTab();
    }
  }

  // =====================================================
  // OVERVIEW TAB
  // =====================================================
  Widget _buildOverviewTab() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: _pageMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'About This Event',
                  style: AppTypography.style().copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  _event.longDescription ?? _event.description,
                  style: AppTypography.style().copyWith(
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                if (_event.learningObjectives.isNotEmpty) ...[
                  SizedBox(height: 12),
                  _buildObjectivesPanel(),
                ],
              ],
            ),
          ),

          // Stacked: top → bottom, full width
          _buildEventDetailsCard(),
          _buildWhoShouldAttendCard(),
        ],
      ),
    );
  }

  Widget _buildObjectivesPanel() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.eventPanelMint,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.track_changes, size: 16, color: AppColors.teal),
              SizedBox(width: 6),
              Text(
                'Learning Objectives',
                style: AppTypography.style().copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          ..._event.learningObjectives.map(
                (o) => Padding(
              padding: EdgeInsets.only(bottom: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 4,
                    height: 4,
                    margin: EdgeInsets.only(top: 6, left: 4, right: 8),
                    decoration: BoxDecoration(
                      color: AppColors.teal,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      o,
                      style: AppTypography.style().copyWith(
                        fontSize: 13,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventDetailsCard() {
    return _buildCard(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Event Details',
            style: AppTypography.style().copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 10),
          _detailRow(Icons.calendar_today_outlined, 'Date', _event.dateLabel),
          _detailRow(Icons.access_time, 'Time', _event.timeLabel),
          _detailRow(
            Icons.videocam_outlined,
            'Format',
            _event.platformDetail ?? _event.location,
          ),
          _detailRow(
            Icons.local_offer_outlined,
            'Cost',
            _event.costLabel ?? 'Free',
          ),
          _detailRow(
            Icons.workspace_premium_outlined,
            'Certificate',
            _event.certificateLabel ?? 'Provided',
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _detailRow(
      IconData icon,
      String label,
      String value, {
        bool isLast = false,
      }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(icon, size: 18, color: AppColors.navy),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.style().copyWith(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  value,
                  style: AppTypography.style().copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhoShouldAttendCard() {
    return _buildCard(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Who Should Attend?',
            style: AppTypography.style().copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 1),
                child: Icon(
                  Icons.groups_outlined,
                  size: 16,
                  color: AppColors.teal,
                ),
              ),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Behavioral health professionals including social workers, counselors, therapists, case managers, and clinical supervisors.',
                  style: AppTypography.style().copyWith(
                    fontSize: 13,
                    height: 1.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.eventPanelMint,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _PanelTitle('Why Attend?', icon: Icons.lightbulb_outline),
                SizedBox(height: 8),
                _CheckBullet('Practical, real-world strategies'),
                _CheckBullet('Expert insights from experienced clinicians'),
                _CheckBullet('Opportunities for live Q&A'),
                _CheckBullet('Earn a certificate of completion'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // SPEAKERS TAB
  // =====================================================
  Widget _buildSpeakersTab() {
    final speakers = _event.speakers;
    if (speakers.isEmpty) {
      return _emptyState('Speakers to be announced.');
    }
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: _pageMargin),
      child: Column(
        children: speakers.map((s) {
          return _buildCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.eventPanelMint,
                  backgroundImage:
                  (s.imageUrl != null && s.imageUrl!.isNotEmpty)
                      ? NetworkImage(s.imageUrl!)
                      : null,
                  child: (s.imageUrl == null || s.imageUrl!.isEmpty)
                      ? Icon(Icons.person, color: AppColors.teal)
                      : null,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.name, style: AppTypography.style(size: 14)),
                      SizedBox(height: 2),
                      Text(s.role, style: AppTypography.style(size: 14)),
                      if (s.bio != null) ...[
                        SizedBox(height: 6),
                        Text(s.bio!, style: AppTypography.style(size: 14)),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // =====================================================
  // AGENDA TAB
  // =====================================================
  Widget _buildAgendaTab() {
    final agenda = _event.agenda;
    if (agenda.isEmpty) {
      return _emptyState('Agenda coming soon.');
    }
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: _pageMargin),
      child: _buildCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: agenda.map((a) {
            return Padding(
              padding: EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 90,
                    child: Text(a.time, style: AppTypography.style(size: 14)),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(a.title, style: AppTypography.style(size: 14)),
                        if (a.description != null) ...[
                          SizedBox(height: 2),
                          Text(
                            a.description!,
                            style: AppTypography.style(size: 14),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // =====================================================
  // RESOURCES TAB
  // =====================================================
  Widget _buildResourcesTab() {
    final resources = _event.resources;
    if (resources.isEmpty) {
      return _emptyState('Resources will be shared during the event.');
    }
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: _pageMargin),
      child: Column(
        children: resources.map((r) {
          return _buildCard(
            child: Row(
              children: [
                Icon(
                  Icons.insert_drive_file_outlined,
                  color: AppColors.teal,
                  size: 24,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.title, style: AppTypography.style(size: 14)),
                      if (r.description != null) ...[
                        SizedBox(height: 2),
                        Text(
                          r.description!,
                          style: AppTypography.style(size: 14),
                        ),
                      ],
                    ],
                  ),
                ),
                Icon(Icons.download, size: 16, color: AppColors.muted),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  // =====================================================
  // FAQ TAB
  // =====================================================
  Widget _buildFaqTab() {
    final faqs = _event.faqs;
    if (faqs.isEmpty) {
      return _emptyState('No FAQs available.');
    }
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: _pageMargin),
      child: _buildCard(
        child: Column(
          children: faqs.map((f) {
            return Theme(
              data: Theme.of(
                context,
              ).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                childrenPadding: EdgeInsets.only(bottom: 8),
                iconColor: AppColors.teal,
                collapsedIconColor: AppColors.muted,
                title: Text(f.question, style: AppTypography.style(size: 14)),
                children: [
                  Text(f.answer, style: AppTypography.style(size: 14)),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // =====================================================
  // SHARED HELPERS
  // =====================================================
  Widget _buildCard({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(14),
  }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 10),
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.loginInputBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimaryOverlayFaint,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _emptyState(String msg) {
    return Padding(
      padding: EdgeInsets.all(40),
      child: Center(
        child: Text(
          msg,
          textAlign: TextAlign.center,
          style: AppTypography.style(size: 14, color: AppColors.muted),
        ),
      ),
    );
  }

  // =====================================================
  // REGISTER FOOTER — fixed below the scroll view
  // =====================================================
  Widget _buildRegisterFooter() {
    final isRegistered = _event.isRegistered;

    return Container(
      padding: EdgeInsets.fromLTRB(_pageMargin, 12, _pageMargin, 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.loginInputBorder, width: 1),
        ),
      ),
      // Keeps the button above Android's navigation buttons.
      child: SafeArea(
        top: false,
        child: Material(
          color: isRegistered ? AppColors.registeredInactive : AppColors.teal,
          shape: StadiumBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: isRegistered ? null : _handleRegister,
            child: SizedBox(
              height: 48,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isRegistered ? 'Registered' : 'Register for Training',
                    style: AppTypography.style(size: 14, color:  AppColors.surface),
                  ),
                  if (!isRegistered) ...[
                    SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 12,
                      color: AppColors.surface,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================
// Small reusable widgets
// =====================================================

/// White round button on the hero image (bookmark / share).
class _HeroIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool active;

  const _HeroIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: active
            ? AppColors.primary
            : AppColors.surface.withOpacity(0.92),
        shape: const CircleBorder(),
        elevation: 0,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 34,
            height: 34,
            child: Icon(
              icon,
              size: 18,
              color: active ? AppColors.surface : AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
class _PanelTitle extends StatelessWidget {
  final String text;
  final IconData? icon;
  const _PanelTitle(this.text, {this.icon});

  @override
  Widget build(BuildContext context) {
    final label = Text(
      text,
      style: AppTypography.style().copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w700,
      ),
    );
    if (icon == null) return label;
    return Row(
      children: [
        Icon(icon, size: 15, color: AppColors.teal),
        SizedBox(width: 6),
        Flexible(child: label),
      ],
    );
  }
}

class _CheckBullet extends StatelessWidget {
  final String text;
  const _CheckBullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(Icons.check, size: 12, color: AppColors.teal),
          ),
          SizedBox(width: 6),
          Expanded(child: Text(text, style: AppTypography.style(size: 14))),
        ],
      ),
    );
  }
}