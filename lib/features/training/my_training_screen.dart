// lib/features/training/my_trainings_screen.dart
//
// My Trainings screen — same design language as the other MBG screens
// (white page, mint accents, flat white cards with a soft border).
//
// Layout:
//   • Header: shared MbgAppHeader (back + "My Trainings" + bell + profile)
//   • Shared MbgHeroBanner: motivational title + short description
//   • Teal summary card: In Progress / Completed / CEUs Earned
//   • "Continue Learning" — compact cards with progress bar,
//     "View details" text action + "Track Status" pill button
//   • "Completed" — slim list rows with a certificate button
//
// Sizes are reference px from a 360-wide design, scaled gently with
// `u = screenWidth / 360` (clamped 0.92–1.08) so text never gets too big.
//
// Data: `_demoTrainings` is sample data, shown when `trainings` is null.
// Pass your API / Riverpod list: MyTrainingsScreen(trainings: list).

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/ask_expert/track_status_screen.dart';
import 'package:mbg_community/features/training/training_program_details_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 360;

  static double screenBottom = 28;

  // Type scale
  static double sectionTitle = 15;
  static double cardTitle = 14;
  static double cardMeta = 12;
  static double overline = 11;
  static double btnFont = 12.5;

  // Shapes
  static double cardRadius = 16;
  static double cardPad = 14;
  static double thumbLg = 60;
  static double thumbSm = 50;
  static double thumbRadius = 12;
  static double cardGap = 12;
}

// ---------------------------------------------------------------------------
// Model + sample data
// ---------------------------------------------------------------------------

enum TrainingType { course, webinar, event }

class MyTraining {
  MyTraining({
    required this.id,
    required this.title,
    required this.type,
    required this.progress, // 0.0 – 1.0
    required this.ceus,
    this.subtitle,
    this.imageUrl = '',
  });

  final String id;
  final String title;
  final TrainingType type;
  final double progress;
  final double ceus;
  final String? subtitle; // e.g. "Module 3 of 5" / "Completed Oct 12"

  /// Network URL (http/https) or asset path (assets/images/...).
  /// Empty = placeholder.
  final String imageUrl;

  bool get isCompleted => progress >= 1.0;
}

// TODO: replace with data from your API / provider.
final List<MyTraining> _demoTrainings = <MyTraining>[
  MyTraining(
    id: '1',
    title: 'Trauma-Informed Care Fundamentals',
    type: TrainingType.course,
    progress: 0.6,
    ceus: 3,
    subtitle: 'Module 3 of 5',
  ),
  MyTraining(
    id: '2',
    title: 'Clinical Documentation Best Practices',
    type: TrainingType.webinar,
    progress: 0.25,
    ceus: 1.5,
    subtitle: '15 of 60 min watched',
    imageUrl: 'assets/images/fn_notes.png',
  ),
  MyTraining(
    id: '3',
    title: 'Ethics in Behavioral Health',
    type: TrainingType.course,
    progress: 1.0,
    ceus: 2,
    subtitle: 'Completed Oct 12, 2026',
  ),
  MyTraining(
    id: '4',
    title: 'Crisis Intervention Workshop',
    type: TrainingType.event,
    progress: 1.0,
    ceus: 4,
    subtitle: 'Completed Sep 28, 2026',
    imageUrl: 'assets/images/fn_deescalation.png',
  ),
];

String _labelFor(TrainingType t) {
  switch (t) {
    case TrainingType.course:
      return 'Course';
    case TrainingType.webinar:
      return 'Webinar';
    case TrainingType.event:
      return 'Event';
  }
}

IconData _iconFor(TrainingType t) {
  switch (t) {
    case TrainingType.course:
      return Icons.school_outlined;
    case TrainingType.webinar:
      return Icons.videocam_outlined;
    case TrainingType.event:
      return Icons.event_outlined;
  }
}

String _ceuText(double v) =>
    v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);

/// Soft shadow so the white cards lift off the mint page background.
List<BoxShadow> _cardShadow(double u) => [
  BoxShadow(
    color: AppColors.primary.withOpacity(0.08),
    blurRadius: 18 * u,
    offset: Offset(0, 6 * u),
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class MyTrainingsScreen extends StatelessWidget {
  const MyTrainingsScreen({super.key, this.trainings});

  /// Pass real data here. If null, sample data is shown.
  final List<MyTraining>? trainings;

  // TODO: wire these to AppRouter.
  void _open(BuildContext context, String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(name)));
  }

  void _openDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TrainingProgramDetailsScreen()),
    );
  }

  void _openTrackStatus(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TrackStatusScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.08).toDouble();

    final all = trainings ?? _demoTrainings;
    final inProgress = all.where((t) => !t.isCompleted).toList();
    final completed = all.where((t) => t.isCompleted).toList();
    final ceusEarned = completed.fold<double>(0, (sum, t) => sum + t.ceus);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        // Halka mint page background — white cards ab alag dikhte hain.
        backgroundColor: AppColors.backgroundSoft,
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: MbgAppHeader.pagePadding(
              context,
              bottom: _Ref.screenBottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MbgAppHeader(
                  title: '',
                  onBell: () => _open(context, 'Notifications'),
                  onProfile: () => _open(context, 'Profile'),
                ),
                SizedBox(height: 14 * MbgAppHeader.scale(context)),

                // ---------- HERO (shared banner, same as every screen) ----------
                MbgHeroBanner(
                  image: 'assets/images/training.jpg',
                  // Photo ka upar wala hissa dikhe — chehre na katein.
                  imageAlignment: Alignment(0.4, -0.85),
                  title: 'Keep Learning, Keep Growing',
                  description:
                  'Track your progress, finish what you started and '
                      'earn CEUs along the way.',
                ),
                SizedBox(height: 16 * u),

                // ---------- Summary ----------
                _SummaryStrip(
                  u: u,
                  inProgress: inProgress.length,
                  completed: completed.length,
                  ceus: ceusEarned,
                ),
                SizedBox(height: 26 * u),

                // ---------- Continue Learning ----------
                _SectionHeader(
                  u: u,
                  text: 'Continue Learning',
                  count: inProgress.length,
                ),
                SizedBox(height: 12 * u),
                if (inProgress.isEmpty)
                  _EmptyCard(
                    u: u,
                    text:
                    'No trainings in progress. Browse Training to '
                        'get started.',
                  )
                else
                  for (var i = 0; i < inProgress.length; i++) ...[
                    if (i > 0) SizedBox(height: _Ref.cardGap * u),
                    _InProgressCard(
                      u: u,
                      training: inProgress[i],
                      onDetails: () => _openDetails(context),
                      onTrack: () => _openTrackStatus(context),
                    ),
                  ],
                SizedBox(height: 28 * u),

                // ---------- Completed ----------
                _SectionHeader(
                  u: u,
                  text: 'Completed',
                  count: completed.length,
                ),
                SizedBox(height: 12 * u),
                if (completed.isEmpty)
                  _EmptyCard(
                    u: u,
                    text:
                    'Completed trainings and certificates will '
                        'appear here.',
                  )
                else
                  for (var i = 0; i < completed.length; i++) ...[
                    if (i > 0) SizedBox(height: 10 * u),
                    _CompletedRow(
                      u: u,
                      training: completed[i],
                      onTap: () => _open(context, completed[i].title),
                      onCertificate: () => _open(
                        context,
                        'Certificate: ${completed[i].title}',
                      ),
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

// ---------------------------------------------------------------------------
// Summary strip
// ---------------------------------------------------------------------------

class _SummaryStrip extends StatelessWidget {
  const _SummaryStrip({
    required this.u,
    required this.inProgress,
    required this.completed,
    required this.ceus,
  });

  final double u;
  final int inProgress;
  final int completed;
  final double ceus;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 14 * u),
      decoration: BoxDecoration(
        // Teal card — same family as the banner overlay.
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, AppColors.primary],
        ),
        borderRadius: BorderRadius.circular(16 * u),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.25),
            blurRadius: 16 * u,
            offset: Offset(0, 6 * u),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            _stat(Icons.play_circle_outline_rounded, '$inProgress',
                'In Progress'),
            _divider(),
            _stat(Icons.check_circle_outline_rounded, '$completed',
                'Completed'),
            _divider(),
            _stat(Icons.workspace_premium_outlined, _ceuText(ceus),
                'CEUs Earned'),
          ],
        ),
      ),
    );
  }

  Widget _divider() => Container(
    width: 1,
    margin: EdgeInsets.symmetric(vertical: 6 * u),
    color: AppColors.surface.withOpacity(0.25),
  );

  Widget _stat(IconData icon, String value, String label) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 30 * u,
            height: 30 * u,
            decoration: BoxDecoration(
              color: AppColors.surface.withOpacity(0.18),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 17 * u, color: AppColors.surface),
          ),
          SizedBox(height: 6 * u),
          Text(
            value,
            style: AppTypography.style(
              fontSize: 18 * u,
              fontWeight: FontWeight.w700,
              color: AppColors.surface,
              height: 1.1,
            ),
          ),
          SizedBox(height: 2 * u),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.style(
              fontSize: 11 * u,
              fontWeight: FontWeight.w500,
              color: AppColors.surface.withOpacity(0.85),
            ),
          ),
        ],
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
    required this.text,
    required this.count,
  });

  final double u;
  final String text;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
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
          text,
          style: AppTypography.style(
            fontSize: _Ref.sectionTitle * u,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(width: 8 * u),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 7 * u, vertical: 1.5 * u),
          decoration: BoxDecoration(
            color: AppColors.primaryBg,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$count',
            style: AppTypography.style(
              fontSize: 11 * u,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// In-progress card
// ---------------------------------------------------------------------------

class _InProgressCard extends StatelessWidget {
  const _InProgressCard({
    required this.u,
    required this.training,
    required this.onDetails,
    required this.onTrack,
  });

  final double u;
  final MyTraining training;
  final VoidCallback onDetails;
  final VoidCallback onTrack;

  @override
  Widget build(BuildContext context) {
    final t = training;
    final p = t.progress.clamp(0.0, 1.0).toDouble();
    final pct = (p * 100).round();

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_Ref.cardRadius * u),
        boxShadow: _cardShadow(u),
      ),
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_Ref.cardRadius * u),
          side: BorderSide(color: AppColors.borderLight),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onDetails,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              _Ref.cardPad * u,
              _Ref.cardPad * u,
              _Ref.cardPad * u,
              10 * u,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Image + info
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _TrainingImage(
                      u: u,
                      size: _Ref.thumbLg * u,
                      imageUrl: t.imageUrl,
                      fallbackIcon: _iconFor(t.type),
                    ),
                    SizedBox(width: 12 * u),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Overline(u: u, type: t.type, ceus: t.ceus),
                          SizedBox(height: 4 * u),
                          Text(
                            t.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.style(
                              fontSize: _Ref.cardTitle * u,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                              height: 1.3,
                            ),
                          ),
                          if (t.subtitle != null) ...[
                            SizedBox(height: 3 * u),
                            Text(
                              t.subtitle!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.style(
                                fontSize: _Ref.cardMeta * u,
                                color: AppColors.textBody,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14 * u),

                // Progress
                Row(
                  children: [
                    Expanded(child: _ProgressBar(u: u, value: p)),
                    SizedBox(width: 10 * u),
                    Text(
                      '$pct%',
                      style: AppTypography.style(
                        fontSize: _Ref.cardMeta * u,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12 * u),
                Container(height: 1, color: AppColors.borderLight),
                SizedBox(height: 8 * u),

                // Actions
                Row(
                  children: [
                    _TextAction(u: u, label: 'View details', onTap: onDetails),
                    const Spacer(),
                    _PillButton(
                      u: u,
                      label: 'Track Status',
                      icon: Icons.arrow_forward_rounded,
                      onTap: onTrack,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Completed row
// ---------------------------------------------------------------------------

class _CompletedRow extends StatelessWidget {
  const _CompletedRow({
    required this.u,
    required this.training,
    required this.onTap,
    required this.onCertificate,
  });

  final double u;
  final MyTraining training;
  final VoidCallback onTap;
  final VoidCallback onCertificate;

  @override
  Widget build(BuildContext context) {
    final t = training;
    final meta = [
      if (t.subtitle != null) t.subtitle!,
      '${_ceuText(t.ceus)} CEUs',
    ].join('  ·  ');

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_Ref.cardRadius * u),
        boxShadow: _cardShadow(u),
      ),
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_Ref.cardRadius * u),
          side: BorderSide(color: AppColors.borderLight),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(12 * u),
            child: Row(
              children: [
                _TrainingImage(
                  u: u,
                  size: _Ref.thumbSm * u,
                  imageUrl: t.imageUrl,
                  fallbackIcon: _iconFor(t.type),
                ),
                SizedBox(width: 12 * u),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(
                          fontSize: _Ref.cardTitle * u,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.3,
                        ),
                      ),
                      SizedBox(height: 4 * u),
                      Row(
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 13 * u,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 5 * u),
                          Expanded(
                            child: Text(
                              meta,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.style(
                                fontSize: 11.5 * u,
                                color: AppColors.textBody,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10 * u),
                Tooltip(
                  message: 'Certificate',
                  child: Material(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10 * u),
                    child: InkWell(
                      onTap: onCertificate,
                      borderRadius: BorderRadius.circular(10 * u),
                      child: SizedBox(
                        width: 38 * u,
                        height: 38 * u,
                        child: Icon(
                          Icons.workspace_premium_outlined,
                          color: AppColors.surface,
                          size: 20 * u,
                        ),
                      ),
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

// ---------------------------------------------------------------------------
// Small pieces
// ---------------------------------------------------------------------------

/// "COURSE · 3 CEUs" line above the card title.
class _Overline extends StatelessWidget {
  const _Overline({required this.u, required this.type, required this.ceus});

  final double u;
  final TrainingType type;
  final double ceus;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: _labelFor(type).toUpperCase(),
            style: AppTypography.style(
              fontSize: _Ref.overline * u,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
              letterSpacing: 0.6,
            ),
          ),
          TextSpan(
            text: '   ${_ceuText(ceus)} CEUs',
            style: AppTypography.style(
              fontSize: _Ref.overline * u,
              fontWeight: FontWeight.w500,
              color: AppColors.textBody,
            ),
          ),
        ],
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.u, required this.value});

  final double u;
  final double value;

  @override
  Widget build(BuildContext context) {
    final h = 6 * u;
    return Container(
      height: h,
      decoration: BoxDecoration(
        color: AppColors.primaryBg,
        borderRadius: BorderRadius.circular(h),
      ),
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(
        widthFactor: value,
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(h),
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
        padding: EdgeInsets.symmetric(horizontal: 4 * u, vertical: 8 * u),
        child: Text(
          label,
          style: AppTypography.style(
            fontSize: _Ref.btnFont * u,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.u,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final double u;
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16 * u, vertical: 9 * u),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: AppTypography.style(
                  fontSize: _Ref.btnFont * u,
                  fontWeight: FontWeight.w600,
                  color: AppColors.surface,
                ),
              ),
              SizedBox(width: 6 * u),
              Icon(icon, size: 15 * u, color: AppColors.surface),
            ],
          ),
        ),
      ),
    );
  }
}

/// Training thumbnail: network (http/https) or asset path, BoxFit.cover,
/// rounded corners. Empty or failed image → mint placeholder with icon.
class _TrainingImage extends StatelessWidget {
  const _TrainingImage({
    required this.u,
    required this.size,
    required this.imageUrl,
    required this.fallbackIcon,
  });

  final double u;
  final double size;
  final String imageUrl;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final cacheW = (size * MediaQuery.devicePixelRatioOf(context)).round();
    final url = imageUrl.trim();

    Widget placeholder() => Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: AppColors.primaryBg,
      child: Icon(fallbackIcon, color: AppColors.primary, size: size * 0.38),
    );

    final Widget image;
    if (url.isEmpty) {
      image = placeholder();
    } else if (url.startsWith('http://') || url.startsWith('https://')) {
      image = Image.network(
        url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        cacheWidth: cacheW,
        loadingBuilder: (context, child, progress) =>
        progress == null ? child : placeholder(),
        errorBuilder: (context, error, stack) => placeholder(),
      );
    } else {
      image = Image.asset(
        url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        cacheWidth: cacheW,
        errorBuilder: (context, error, stack) => placeholder(),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(_Ref.thumbRadius * u),
      child: SizedBox(width: size, height: size, child: image),
    );
  }
}

// ---------------------------------------------------------------------------
// Empty state
// ---------------------------------------------------------------------------

class _EmptyCard extends StatelessWidget {
  const _EmptyCard({required this.u, required this.text});

  final double u;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16 * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(_Ref.cardRadius * u),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: AppColors.primary,
            size: 20 * u,
          ),
          SizedBox(width: 10 * u),
          Expanded(
            child: Text(
              text,
              style: AppTypography.style(
                fontSize: 13 * u,
                color: AppColors.textBody,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}