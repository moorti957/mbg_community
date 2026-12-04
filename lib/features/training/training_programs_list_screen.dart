// lib/features/training/training_programs_list_screen.dart
//
// Training Programs list:
//   Training → Training Programs (this screen) → Training Program Details
//
// One list of every program from `trainingPrograms`:
//   • Registered program → View Details
//                          (or Add to Calendar / Join when link is ready)
//   • Other programs     → View Details
//
// Card layout: image poora left side (full height, category chip image ke
// andar), right side mein title + date + time, aur neeche chhote buttons.
//
// Data comes from `trainingPrograms` (data/training_program_data.dart);
// adding a program there adds a card here. Same design tokens and
// `u = screenWidth / 305` scaling as TrainingScreen.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/events/models/event_model.dart';
import 'package:mbg_community/features/training/training_program_details_screen.dart';
import 'package:mbg_community/features/training/data/training_program_data.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens (same values as TrainingScreen + registration states)
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 305;

  // Header → shared MbgAppHeader (left/right/top padding wahan se aati hai)

  // Title block
  static double headerToTitle = 13;
  static double titleFont = 16;
  static double titleToDesc = 5;
  static double descFont = 10.6;
  static double descToList = 18;

  // Cards
  static double cardGap = 12;
  static double cardRadius = 18; // pehle 11 tha — zyada rounded
  static double cardPad = 11;
  static double cardMinH = 104; // card ki minimum height
  static double boxIcon = 28;
  static double imageW = 80; // image ki width (height card ke hisaab se)
  static double imageRadius = 12;
  static double boxToText = 10;
  static double cardTitle = 11.6;
  static double cardDesc = 9.2;
  static double chipFont = 8.2;
  static double metaFont = 9.6;
  static double metaIcon = 10.5;

  // Buttons (chhote)
  static double btnH = 24;
  static double btnRadius = 30;
  static double btnFont = 9.4;
  static double btnIcon = 11;

  static double bottomPad = 24;
}

// ---------------------------------------------------------------------------
// Registration model (UI) — replace the demo list with your API data.
// ---------------------------------------------------------------------------

enum RegistrationStatus { underReview, approved, joinLinkReady }

class ProgramRegistration {
  ProgramRegistration({
    required this.program,
    required this.registrationId,
    required this.status,
    this.startsAt,
  });

  final EventModel program;
  final String registrationId;
  final RegistrationStatus status;

  /// Session start time (optional, for your Registration Status screen).
  final DateTime? startsAt;
}

extension _RegStatusX on RegistrationStatus {
  String get pillLabel =>
      this == RegistrationStatus.underReview ? 'Under Review' : 'Approved';

  Color get pillFg => this == RegistrationStatus.underReview
      ? AppColors.warning
      : AppColors.primaryText;

  Color get pillBg => this == RegistrationStatus.underReview
      ? AppColors.warningSoft
      : AppColors.primarySoft;

  bool get isComplete => this == RegistrationStatus.joinLinkReady;
}

/// Demo registrations for the first two programs, so their cards show the
/// registered state. Remove when the API is connected.
List<ProgramRegistration> _demoRegistrations(List<EventModel> programs) {
  final list = <ProgramRegistration>[];
  if (programs.isNotEmpty) {
    list.add(
      ProgramRegistration(
        program: programs[0],
        registrationId: 'MBG-0142',
        status: RegistrationStatus.underReview,
      ),
    );
  }
  if (programs.length > 1) {
    list.add(
      ProgramRegistration(
        program: programs[1],
        registrationId: 'MBG-0157',
        status: RegistrationStatus.joinLinkReady,
        startsAt: DateTime.now().add(Duration(days: 6)),
      ),
    );
  }
  return list;
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class TrainingProgramsListScreen extends StatefulWidget {
  const TrainingProgramsListScreen({
    super.key,
    this.programs,
    this.registrations,
  });

  /// Programs to show. If null, `trainingPrograms` from
  /// data/training_program_data.dart is used.
  final List<EventModel>? programs;

  /// User's registrations. If null, demo data is used.
  final List<ProgramRegistration>? registrations;

  @override
  State<TrainingProgramsListScreen> createState() =>
      _TrainingProgramsListScreenState();
}

class _TrainingProgramsListScreenState
    extends State<TrainingProgramsListScreen> {
  /// Passed list, or the shared `trainingPrograms` data.
  List<EventModel> get _programs => widget.programs ?? trainingPrograms;

  late final List<ProgramRegistration> _registrations =
      widget.registrations ?? _demoRegistrations(_programs);

  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _openProgram(EventModel program) {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (_) => TrainingProgramDetailsScreen(event: program),
      ),
    );
  }

  ProgramRegistration? _registrationFor(EventModel program) {
    for (final r in _registrations) {
      if (identical(r.program, program) || r.program.title == program.title) {
        return r;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.25).toDouble();

    final programs = _programs;
    final cards = <Widget>[];
    if (programs.isEmpty) {
      cards.add(_EmptyState(u: u, text: 'No training programs available yet.'));
    } else {
      for (var i = 0; i < programs.length; i++) {
        if (i > 0) cards.add(SizedBox(height: _Ref.cardGap * u));
        final p = programs[i];
        final r = _registrationFor(p);
        if (r == null) {
          cards.add(
            _ProgramCard(u: u, program: p, onTap: () => _openProgram(p)),
          );
        } else {
          cards.add(
            _RegistrationCard(
              u: u,
              reg: r,
              onTap: () => _openProgram(p),
              onAddToCalendar: () => _snack('Added to your calendar'),
              onJoin: () => _snack('Opening Zoom…'),
            ),
          );
        }
      }
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: ListView(
            physics: ClampingScrollPhysics(),
            // Same page padding as every other screen, so the shared
            // app bar sits in exactly the same place.
            padding: MbgAppHeader.pagePadding(
              context,
              bottom: _Ref.bottomPad,
            ),
            children: [
              // ---------- APP BAR (shared, same as every screen) ----------
              // Screen ka naam app bar mein nahi — neeche title block hai.
              MbgAppHeader(
                title: '',
                hasUnreadNotifications: true,
                onBell: () => _snack('Notifications'),
                onProfile: () => _snack('Profile'),
              ),
              SizedBox(height: _Ref.headerToTitle * u),
              Text(
                'Training Programs',
                style: AppTypography.style(
                  fontSize: _Ref.titleFont * u,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  height: 1.1,
                  letterSpacing: -0.3 * u,
                ),
              ),
              SizedBox(height: _Ref.titleToDesc * u),
              Text(
                'Explore structured learning programs designed to '
                    'strengthen your professional skills.',
                style: AppTypography.style(
                  fontSize: _Ref.descFont * u,
                  height: 1.45,
                  color: AppColors.textBody,
                ),
              ),
              SizedBox(height: _Ref.descToList * u),
              ...cards,
            ],
          ),
        ),
      ),
    );
  }
}

// Header → shared MbgAppHeader (lib/widgets/mbg_app_header.dart)

// ---------------------------------------------------------------------------
// Shared card shell + body (image left, content + buttons right)
// ---------------------------------------------------------------------------

class _CardShell extends StatelessWidget {
  const _CardShell({required this.u, required this.onTap, required this.child});

  final double u;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: radius),
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: AppColors.borderLight, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(_Ref.cardPad * u),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Left: full-height image (category chip image ke andar).
/// Right: title, date, time (+ description) aur sabse neeche `actions`.
class _CardBody extends StatelessWidget {
  const _CardBody({
    required this.u,
    required this.program,
    required this.actions,
  });

  final double u;
  final EventModel program;
  final Widget actions;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: _Ref.cardMinH * u),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ProgramImage(
              u: u,
              imageUrl: program.imageUrl,
              category: program.category,
            ),
            SizedBox(width: _Ref.boxToText * u),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    program.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      fontSize: _Ref.cardTitle * u,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      height: 1.25,
                      letterSpacing: -0.2 * u,
                    ),
                  ),
                  if (program.dateLabel.isNotEmpty) ...[
                    SizedBox(height: 4 * u),
                    _Meta(
                      u: u,
                      icon: Icons.calendar_today_outlined,
                      text: program.dateLabel,
                    ),
                  ],
                  if (program.timeLabel.isNotEmpty) ...[
                    SizedBox(height: 3 * u),
                    _Meta(
                      u: u,
                      icon: Icons.access_time_rounded,
                      text: program.timeLabel,
                    ),
                  ],
                  if (program.description.isNotEmpty) ...[
                    SizedBox(height: 5 * u),
                    Text(
                      program.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.style(
                        fontSize: _Ref.cardDesc * u,
                        height: 1.4,
                        color: AppColors.textBody,
                      ),
                    ),
                  ],
                  Spacer(),
                  SizedBox(height: 8 * u),
                  SizedBox(
                    width: double.infinity,
                    child: actions,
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
// Program card (not registered)
// ---------------------------------------------------------------------------

class _ProgramCard extends StatelessWidget {
  const _ProgramCard({
    required this.u,
    required this.program,
    required this.onTap,
  });

  final double u;
  final EventModel program;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _CardShell(
      u: u,
      onTap: onTap,
      child: _CardBody(
        u: u,
        program: program,
        actions: _ViewDetailsBtn(
          u: u,
          label: 'View Details',
          onTap: onTap,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Registered program card
// ---------------------------------------------------------------------------

class _RegistrationCard extends StatelessWidget {
  const _RegistrationCard({
    required this.u,
    required this.reg,
    required this.onTap,
    required this.onAddToCalendar,
    required this.onJoin,
  });

  final double u;
  final ProgramRegistration reg;
  final VoidCallback onTap;
  final VoidCallback onAddToCalendar;
  final VoidCallback onJoin;

  String get _joinLabel {
    final cat = reg.program.category.trim();
    return cat.isEmpty ? 'Join Session' : 'Join $cat';
  }


  @override
  Widget build(BuildContext context) {
    final Widget actions = reg.status.isComplete
        ? _JoinBtn(
      u: u,
      label: _joinLabel, // "Join Webinar" / "Join Workshop"
      onTap: onJoin,
    )
        : _ViewDetailsBtn(
      u: u,
      label: 'View Details',
      onTap: onTap,
    );

    return _CardShell(
      u: u,
      onTap: onTap,
      child: _CardBody(u: u, program: reg.program, actions: actions),
    );
  }
}


/// "Join Webinar" button: dark teal pill, text ke baad
/// gol circle ke andar white arrow ("View Details" jaisa).
class _JoinBtn extends StatelessWidget {
  const _JoinBtn({
    required this.u,
    required this.label,
    required this.onTap,
  });

  final double u;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final h = _Ref.btnH * u;
    final circle = h - 8 * u;

    return SizedBox(
      height: h,
      width: double.infinity,
      child: Material(
        color: AppColors.primary,
        shape: StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4 * u),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    softWrap: false,
                    style: AppTypography.style(
                      fontSize: _Ref.btnFont * u,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(width: 6 * u),
                  Container(

                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: _Ref.btnIcon * u,
                      color: AppColors.white, // white arrow
                    ),
                  ),
                ],
              ),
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

class _Chip extends StatelessWidget {
  const _Chip({required this.u, required this.text});

  final double u;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6 * u, vertical: 2.5 * u),
      decoration: BoxDecoration(
        color: AppColors.iconBackground,
        borderRadius: BorderRadius.circular(5 * u),
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTypography.style(
          fontSize: _Ref.chipFont * u,
          fontWeight: FontWeight.w700,
          color: AppColors.primary,
          height: 1.2,
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.u, required this.icon, required this.text});

  final double u;
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: _Ref.metaIcon * u, color: AppColors.textBody),
        SizedBox(width: 4.5 * u),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.style(
              fontSize: _Ref.metaFont * u,
              color: AppColors.textBody,
              fontWeight: FontWeight.w500,
              height: 1.3,
            ),
          ),
        ),
      ],
    );
  }
}

class _OutlineBtn extends StatelessWidget {
  const _OutlineBtn({
    required this.u,
    required this.label,
    required this.onTap,
    this.leading,
    this.trailing,
  });

  final double u;
  final String label;
  final VoidCallback onTap;
  final IconData? leading;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _Ref.btnH * u,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryDark,
          backgroundColor: AppColors.surface,
          side: BorderSide(color: AppColors.primaryDark, width: 1.1 * u),
          padding: EdgeInsets.symmetric(horizontal: 6 * u),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_Ref.btnRadius * u),
          ),
        ),
        child: _BtnLabel(
          u: u,
          label: label,
          leading: leading,
          trailing: trailing,
          color: AppColors.primaryDark,
        ),
      ),
    );
  }
}

class _FilledBtn extends StatelessWidget {
  const _FilledBtn({
    required this.u,
    required this.label,
    required this.onTap,
    this.leading,
    this.trailing,
    this.bg,
    this.fg,
  });

  final double u;
  final String label;
  final VoidCallback onTap;
  final IconData? leading;
  final IconData? trailing;
  final Color? bg; // button ka background
  final Color? fg; // text + icon ka color

  @override
  Widget build(BuildContext context) {
    final background = bg ?? AppColors.primaryDark;
    final foreground = fg ?? AppColors.surface;

    return SizedBox(
      height: _Ref.btnH * u,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          padding: EdgeInsets.symmetric(horizontal: 6 * u),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_Ref.btnRadius * u),
          ),
        ),
        child: _BtnLabel(
          u: u,
          label: label,
          leading: leading,
          trailing: trailing,
          color: foreground,
        ),
      ),
    );
  }
}

class _BtnLabel extends StatelessWidget {
  const _BtnLabel({
    required this.u,
    required this.label,
    required this.color,
    this.leading,
    this.trailing,
  });

  final double u;
  final String label;
  final Color color;
  final IconData? leading;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[
            Icon(leading, size: _Ref.btnIcon * u, color: color),
            SizedBox(width: 4 * u),
          ],
          Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: AppTypography.style(
              fontSize: _Ref.btnFont * u,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          if (trailing != null) ...[
            SizedBox(width: 4 * u),
            Icon(trailing, size: _Ref.btnIcon * u, color: color),
          ],
        ],
      ),
    );
  }
}

/// Program image — card ki poori height tak failti hai (width fixed).
/// Category chip image ke upar (top-left) lagta hai. Same `imageUrl` jo
/// details screen mein top par dikhta hai. Network URL (http/https) ya
/// asset path dono chalte hain. Image na ho ya load fail ho to mint icon
/// box dikhta hai (broken image nahi).
class _ProgramImage extends StatelessWidget {
  const _ProgramImage({
    required this.u,
    required this.imageUrl,
    required this.category,
  });

  final double u;
  final String imageUrl;
  final String category;

  @override
  Widget build(BuildContext context) {
    final w = _Ref.imageW * u;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final cacheW = (w * dpr).round();
    final url = imageUrl.trim();

    Widget fallback() => _IconBox(u: u);

    final Widget image;
    if (url.isEmpty) {
      image = fallback();
    } else if (url.startsWith('http://') || url.startsWith('https://')) {
      image = Image.network(
        url,
        fit: BoxFit.cover,
        cacheWidth: cacheW,
        errorBuilder: (_, __, ___) => fallback(),
        loadingBuilder: (context, child, progress) =>
        progress == null ? child : fallback(),
      );
    } else {
      image = Image.asset(
        url,
        fit: BoxFit.cover,
        cacheWidth: cacheW,
        errorBuilder: (_, __, ___) => fallback(),
      );
    }

    return SizedBox(
      width: w,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_Ref.imageRadius * u),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(child: image),
            if (category.isNotEmpty)
              Positioned(
                left: 5 * u,
                top: 5 * u,
                right: 5 * u,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: _Chip(u: u, text: category),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// The original mint gradient box + graduation-cap icon, used as fallback.
class _IconBox extends StatelessWidget {
  const _IconBox({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.primaryBg),
      child: _ProgramIcon(size: _Ref.boxIcon * u * 1.2),
    );
  }
}

/// Same graduation-cap icon (with gold tassel) as the Training Programs card.
class _ProgramIcon extends StatelessWidget {
  const _ProgramIcon({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(Icons.school_outlined, color: AppColors.primary, size: size),
          Positioned(
            right: size * 0.08,
            bottom: size * 0.12,
            child: Container(
              width: size * 0.07,
              height: size * 0.16,
              decoration: BoxDecoration(
                color: AppColors.warning,
                borderRadius: BorderRadius.circular(size),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.u,
    required this.text,
    this.actionLabel,
    this.onAction,
  });

  final double u;
  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 40 * u),
      child: Column(
        children: [
          Container(
            width: 64 * u,
            height: 64 * u,
            decoration: BoxDecoration(
              color: AppColors.iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.school_outlined,
              color: AppColors.primary,
              size: 30 * u,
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
          if (actionLabel != null && onAction != null) ...[
            SizedBox(height: 12 * u),
            SizedBox(
              width: 160 * u,
              child: _OutlineBtn(u: u, label: actionLabel!, onTap: onAction!),
            ),
          ],
        ],
      ),
    );
  }
}

/// "View Details" button — Field Notes ke "Learn More" jaisa:
/// mint background, teal text, dark circle ke andar white arrow.
class _ViewDetailsBtn extends StatelessWidget {
  const _ViewDetailsBtn({
    required this.u,
    required this.label,
    required this.onTap,
  });

  final double u;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final h = _Ref.btnH * u;
    final circle = h - 6 * u;

    return SizedBox(
      height: h,
      width: double.infinity,
      child: Material(
        color: AppColors.primaryLight, // mint background
        shape: StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 3 * u),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    softWrap: false,
                    style: AppTypography.style(
                      fontSize: _Ref.btnFont * u,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white, // teal text
                    ),
                  ),
                  SizedBox(width: 6 * u),
                  Container(

                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: _Ref.btnIcon * u,
                      color: AppColors.surface, // white arrow
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}