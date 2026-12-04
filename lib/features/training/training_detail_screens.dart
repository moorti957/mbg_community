// lib/features/training/training_detail_screens.dart
//
// Detail pages opened from the Training feed:
//   • LearningDetailScreen  – Learning Opportunities + CEU
//   • WebinarDetailScreen   – video on top, speaker + description below
// (Events keep using EventDetailsScreen.)

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Shared helpers
// ---------------------------------------------------------------------------

const double _edge = 20;

TextStyle _t(
    double size, {
      FontWeight w = FontWeight.w400,
      Color? c,
      double h = 1.4,
    }) => AppTypography.style(
  fontSize: size,
  fontWeight: w,
  color: c ?? AppColors.textPrimary,
  height: h,
);

void _snack(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

/// Network URL or asset path; falls back to a mint box with an icon.
class _DetailImage extends StatelessWidget {
  const _DetailImage({required this.url, required this.icon});

  final String url;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final u = url.trim();

    Widget fallback() => Container(
      color: AppColors.iconBackground,
      alignment: Alignment.center,
      child: Icon(icon, size: 52, color: AppColors.primary),
    );

    if (u.isEmpty) return fallback();
    if (u.startsWith('http://') || u.startsWith('https://')) {
      return Image.network(
        u,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => fallback(),
        loadingBuilder: (_, child, p) => p == null ? child : fallback(),
      );
    }
    return Image.asset(
      u,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => fallback(),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.padding = const EdgeInsets.all(16)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderLight, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text, {this.icon});

  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: AppColors.primary),
            const SizedBox(width: 8),
          ],
          Expanded(child: Text(text, style: _t(13, w: FontWeight.w800))),
        ],
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(Icons.check_circle, size: 18, color: AppColors.primary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: _t(13.5, c: AppColors.textPrimaryBody, h: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.primary),
          const SizedBox(width: 5),
          Text(label, style: _t(11.5, w: FontWeight.w700, c: AppColors.primary)),
        ],
      ),
    );
  }
}

/// Sticky bottom bar with one main button.
class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.label,
    required this.icon,
    required this.done,
    required this.onTap,
    this.trailing,
  });

  final String label;
  final IconData icon;
  final bool done;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(_edge, 12, _edge, 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.borderLight)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            if (trailing != null) ...[trailing!, const SizedBox(width: 10)],
            Expanded(
              child: Material(
                color: done ? AppColors.iconBackground : AppColors.primary,
                shape: const StadiumBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onTap,
                  child: SizedBox(
                    height: 50,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          icon,
                          size: 15,
                          color: done ? AppColors.primary : Colors.white,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          label,
                          style: _t(
                            12.5,
                            w: FontWeight.w700,
                            c: done ? AppColors.primary : Colors.white,
                            h: 1.1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===========================================================================
// LEARNING OPPORTUNITY / CEU  detail page
// ===========================================================================

class LearningDetailScreen extends StatefulWidget {
  const LearningDetailScreen({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.description,
    this.isCeu = false,
    this.duration = '',
    this.level = '',
    this.creditsLabel = '',
    this.modules = const <String>[],
    this.highlights = const <String>[],
  });

  final String title;
  final String imageUrl;
  final String description;

  /// CEU flavour: different labels + "Claim CEUs" button.
  final bool isCeu;

  final String duration; // e.g. "Self-paced · 6 hrs"
  final String level; // e.g. "Beginner"
  final String creditsLabel; // e.g. "2 CEUs"
  final List<String> modules;
  final List<String> highlights;

  @override
  State<LearningDetailScreen> createState() => _LearningDetailScreenState();
}

class _LearningDetailScreenState extends State<LearningDetailScreen> {
  bool _enrolled = false;

  List<String> get _modules => widget.modules.isNotEmpty
      ? widget.modules
      : const [
    'Introduction and Core Concepts',
    'Applying Skills in Practice',
    'Case Studies and Discussion',
    'Assessment and Next Steps',
  ];

  List<String> get _highlights => widget.highlights.isNotEmpty
      ? widget.highlights
      : const [
    'Build practical, job-ready skills',
    'Learn at your own pace, on any device',
    'Real-world examples from experienced clinicians',
    'Certificate of completion',
  ];

  void _toggleEnroll() {
    setState(() => _enrolled = !_enrolled);
    _snack(
      context,
      _enrolled
          ? (widget.isCeu ? 'CEUs claimed' : 'You are enrolled')
          : 'Enrollment removed',
    );
  }

  @override
  Widget build(BuildContext context) {
    final tag = widget.isCeu ? 'CEU' : 'Learning Opportunity';
    final tagIcon = widget.isCeu
        ? Icons.workspace_premium_outlined
        : Icons.school_outlined;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(_edge, 12, _edge, 12),
                child: MbgAppHeader(
                  title: '',
                  onBell: () => _snack(context, 'Notifications'),
                  onProfile: () => _snack(context, 'Profile'),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(_edge, 4, _edge, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ---------- Cover ----------
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: AspectRatio(
                          aspectRatio: 16 / 10,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              _DetailImage(
                                url: widget.imageUrl,
                                icon: tagIcon,
                              ),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withOpacity(0.35),
                                    ],
                                    stops: const [0.5, 1],
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 12,
                                left: 12,
                                child: _Pill(icon: tagIcon, label: tag),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),

                      // ---------- Title ----------
                      Text(
                        widget.title,
                        style: _t(15, w: FontWeight.w800, h: 1.25),
                      ),

                      const SizedBox(height: 20),

                      // ---------- About ----------
                      _Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _SectionTitle(
                              widget.isCeu ? 'About this CEU' : 'About this program',
                              icon: Icons.info_outline_rounded,
                            ),
                            Text(
                              widget.description,
                              style: _t(
                                11.5,
                                c: AppColors.textPrimaryBody,
                                h: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ---------- What you'll learn ----------
                      _Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _SectionTitle(
                              "What you'll learn",
                              icon: Icons.lightbulb_outline_rounded,
                            ),
                            for (final h in _highlights) _CheckRow(h),
                          ],
                        ),
                      ),

                      // ---------- Curriculum ----------
                      _Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _SectionTitle(
                              widget.isCeu ? 'Session outline' : 'Curriculum',
                              icon: Icons.menu_book_outlined,
                            ),
                            for (var i = 0; i < _modules.length; i++)
                              _ModuleRow(
                                index: i + 1,
                                title: _modules[i],
                                isLast: i == _modules.length - 1,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.iconBackground,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(height: 6),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: _t(13, w: FontWeight.w800, h: 1.1),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: _t(11, c: AppColors.textPrimaryBody, h: 1.1),
          ),
        ],
      ),
    );
  }
}

class _ModuleRow extends StatelessWidget {
  const _ModuleRow({
    required this.index,
    required this.title,
    required this.isLast,
  });

  final int index;
  final String title;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$index',
              style: _t(11, w: FontWeight.w800, c: Colors.white, h: 1),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title, style: _t(11.5, w: FontWeight.w600, h: 1.35)),
          ),
          Icon(
            Icons.lock_open_rounded,
            size: 13,
            color: AppColors.textPrimaryBody,
          ),
        ],
      ),
    );
  }
}

// ===========================================================================
// WEBINAR  detail page (video on top)
// ===========================================================================

class WebinarDetailScreen extends StatefulWidget {
  const WebinarDetailScreen({
    super.key,
    required this.title,
    required this.thumbnailUrl,
    required this.description,
    this.dateLabel = '',
    this.timeLabel = '',
    this.duration = '',
    this.speaker = '',
    this.speakerRole = '',
    this.ceLabel = '',
    this.isLive = true,
    this.highlights = const <String>[],
    this.onPlay,
  });

  final String title;

  /// Used as the video thumbnail.
  final String thumbnailUrl;
  final String description;
  final String dateLabel;
  final String timeLabel;
  final String duration;
  final String speaker;
  final String speakerRole;
  final String ceLabel;
  final bool isLive;
  final List<String> highlights;

  /// Hook your real video player here. Null = snackbar.
  final VoidCallback? onPlay;

  @override
  State<WebinarDetailScreen> createState() => _WebinarDetailScreenState();
}

class _WebinarDetailScreenState extends State<WebinarDetailScreen> {
  bool _registered = false;
  bool _reminder = false;

  List<String> get _highlights => widget.highlights.isNotEmpty
      ? widget.highlights
      : const [
    'Practical strategies you can use right away',
    'Expert insights from experienced clinicians',
    'Live Q&A with the presenter',
    'Downloadable slides and resources',
  ];

  String get _initials {
    final parts = widget.speaker
        .replaceAll('Dr. ', '')
        .split(' ')
        .where((e) => e.isNotEmpty)
        .take(2)
        .map((e) => e[0])
        .join();
    return parts.isEmpty ? '?' : parts;
  }

  void _play() {
    if (widget.onPlay != null) {
      widget.onPlay!();
      return;
    }
    _snack(context, 'Video player will start here once the video is connected.');
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(_edge, 12, _edge, 12),
                child: MbgAppHeader(
                  title: '',
                  onBell: () => _snack(context, 'Notifications'),
                  onProfile: () => _snack(context, 'Profile'),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(_edge, 4, _edge, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ---------- Video player ----------
                      _videoPlayer(),
                      const SizedBox(height: 18),

                      // ---------- Title + meta ----------
                      Text(
                        widget.title,
                        style: _t(15, w: FontWeight.w800, h: 1.25),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 14,
                        runSpacing: 8,
                        children: [
                          if (widget.dateLabel.isNotEmpty)
                            _meta(Icons.calendar_today_outlined, widget.dateLabel),
                          if (widget.timeLabel.isNotEmpty)
                            _meta(Icons.access_time_rounded, widget.timeLabel),

                        ],
                      ),
                      const SizedBox(height: 18),

                      // ---------- Speaker ----------
                      if (widget.speaker.isNotEmpty)
                        _Card(
                          child: Row(
                            children: [
                              Container(
                                width: 48,
                                height: 48,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AppColors.iconBackground,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.primary,
                                    width: 1.6,
                                  ),
                                ),
                                child: Text(
                                  _initials,
                                  style: _t(
                                    15,
                                    w: FontWeight.w800,
                                    c: AppColors.primary,
                                    h: 1,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Presented by',
                                      style: _t(
                                        11.5,
                                        c: AppColors.textPrimaryBody,
                                        h: 1.2,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      widget.speaker,
                                      style: _t(15, w: FontWeight.w800, h: 1.2),
                                    ),
                                    if (widget.speakerRole.isNotEmpty) ...[
                                      const SizedBox(height: 2),
                                      Text(
                                        widget.speakerRole,
                                        style: _t(
                                          12.5,
                                          c: AppColors.textPrimaryBody,
                                          h: 1.3,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                      // ---------- About ----------
                      _Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _SectionTitle(
                              'About this webinar',
                              icon: Icons.info_outline_rounded,
                            ),
                            Text(
                              widget.description,
                              style: _t(
                                13.5,
                                c: AppColors.textPrimaryBody,
                                h: 1.6,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ---------- Key takeaways ----------
                      _Card(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _SectionTitle(
                              'Key takeaways',
                              icon: Icons.lightbulb_outline_rounded,
                            ),
                            for (final h in _highlights) _CheckRow(h),
                          ],
                        ),
                      ),

                      // ---------- Resources ----------
                      _Card(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _SectionTitle(
                              'Resources',
                              icon: Icons.folder_open_rounded,
                            ),
                            _ResourceRow(
                              icon: Icons.slideshow_rounded,
                              label: 'Presentation slides',
                              onTap: () => _snack(context, 'Slides — coming soon'),
                            ),
                            const SizedBox(height: 8),
                            _ResourceRow(
                              icon: Icons.description_outlined,
                              label: 'Session handout (PDF)',
                              onTap: () => _snack(context, 'Handout — coming soon'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  Widget _meta(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: AppColors.primary),
        const SizedBox(width: 6),
        Text(
          text,
          style: _t(12.5, w: FontWeight.w600, c: AppColors.textPrimaryBody, h: 1.2),
        ),
      ],
    );
  }

  Widget _videoPlayer() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _DetailImage(url: widget.thumbnailUrl, icon: Icons.ondemand_video_rounded),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.15),
                    Colors.black.withOpacity(0.45),
                  ],
                ),
              ),
            ),
            // Play button
            // Play button (YouTube style: red rounded rectangle + white triangle)
            Center(
              child: GestureDetector(
                onTap: _play,
                child: Container(
                  width: 68,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF0000),
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.30),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                    size: 36,
                  ),
                ),
              ),
            ),
            // Top-left badge
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: widget.isLive ? Colors.red : Colors.black.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      widget.isLive
                          ? Icons.fiber_manual_record
                          : Icons.ondemand_video_rounded,
                      size: widget.isLive ? 9 : 13,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      widget.isLive ? 'LIVE' : 'WEBINAR',
                      style: _t(
                        11,
                        w: FontWeight.w800,
                        c: Colors.white,
                        h: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Duration badge
            if (widget.duration.isNotEmpty)
              Positioned(
                right: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.75),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    widget.duration,
                    style: _t(11.5, w: FontWeight.w700, c: Colors.white, h: 1),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ResourceRow extends StatelessWidget {
  const _ResourceRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.iconBackground,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              Icon(icon, size: 20, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(label, style: _t(13.5, w: FontWeight.w600, h: 1.2)),
              ),
              Icon(Icons.download_rounded, size: 18, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}