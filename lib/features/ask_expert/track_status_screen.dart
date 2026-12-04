// lib/features/ask_expert/track_status_screen.dart
//
// Registration / Track Status screen — same design language as My
// Trainings / My Consultations (white page, mint accents, flat white
// cards with a soft border, medium font sizes).
//
// Layout:
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Description + share circle
//   • Event card (image, type, title, date / time / mode)
//   • Current status card (icon, status, progress bar, ID, expected update)
//   • Tracking timeline
//   • Submitted details (+ Edit)
//   • Need help? card
//   • Add to Calendar button + Cancel Registration
//
// Sizes are reference px from a 360-wide design, scaled gently with
// `u = screenWidth / 360` (clamped 0.92–1.08).
//
// Replace the sample data in `RegistrationStatus.sample()` with your
// API / Riverpod provider data.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

/* ----------------------------- MODELS ----------------------------- */

enum StepState { done, current, pending }

class TrackStep {
  final String title;
  final String subtitle;
  final String? dateText;
  final IconData icon;
  final StepState state;

  TrackStep({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.state,
    this.dateText,
  });
}

class RegistrationStatus {
  final String eventType;
  final String eventTitle;
  final String eventImage; // network url or asset path
  final String eventDate;
  final String eventTime;
  final String eventMode;
  final String statusTitle;
  final String registrationId;
  final int currentStep;
  final int totalSteps;
  final String expectedUpdate;
  final List<TrackStep> steps;
  final Map<String, String> details;
  final bool isApproved;

  RegistrationStatus({
    required this.eventType,
    required this.eventTitle,
    required this.eventImage,
    required this.eventDate,
    required this.eventTime,
    required this.eventMode,
    required this.statusTitle,
    required this.registrationId,
    required this.currentStep,
    required this.totalSteps,
    required this.expectedUpdate,
    required this.steps,
    required this.details,
    required this.isApproved,
  });

  factory RegistrationStatus.sample() => RegistrationStatus(
    eventType: 'WEBINAR',
    eventTitle: 'Managing Anxiety in Clinical Practice',
    eventImage:
    'https://images.unsplash.com/photo-1475721027785-f74eccf877e2?w=600',
    eventDate: 'Tue, June 24, 2025',
    eventTime: '11:00 AM – 12:30 PM (EST)',
    eventMode: 'Live Online (Zoom)',
    statusTitle: 'Under Review',
    registrationId: '#MBG-2025-0142',
    currentStep: 2,
    totalSteps: 5,
    expectedUpdate: 'within 48 hrs',
    isApproved: false,
    steps: [
      TrackStep(
        title: 'Form Submitted',
        subtitle: 'Your registration was received successfully.',
        dateText: 'Jun 18, 2025 · 10:24 AM',
        icon: Icons.check,
        state: StepState.done,
      ),
      TrackStep(
        title: 'Under Review',
        subtitle: 'Our team is verifying your professional details.',
        dateText: 'Started Jun 18, 2025 · 2:10 PM',
        icon: Icons.circle,
        state: StepState.current,
      ),
      TrackStep(
        title: 'Registration Approved',
        subtitle: "You'll get a confirmation by email & app notification.",
        icon: Icons.check_circle_outline,
        state: StepState.pending,
      ),
      TrackStep(
        title: 'Zoom Link Shared',
        subtitle: 'Join link unlocks 24 hrs before the session.',
        icon: Icons.videocam_outlined,
        state: StepState.pending,
      ),
      TrackStep(
        title: 'Attended & Certificate',
        subtitle: 'CE certificate issued after attending the session.',
        icon: Icons.workspace_premium_outlined,
        state: StepState.pending,
      ),
    ],
    details: {
      'Full Name': 'Sarah Johnson',
      'Email': 'sarah.j@example.com',
      'Professional Role': 'Licensed Therapist',
      'Organization': 'Hope Wellness Center',
      'Country / Region': 'United States',
    },
  );
}

/* ----------------------------- TOKENS ----------------------------- */

class _Ref {
  static double width = 360;
  static double radius = 16;

  // Page title (app bar ke neeche)
  static double pageTitle = 17;
  static double titleToDesc = 5;
  static double descSize = 13;
  static double sectionTitle = 15;
  static double body = 13;
  static double meta = 12;
  static double overline = 11;
}

/* ----------------------------- SCREEN ----------------------------- */

class TrackStatusScreen extends StatelessWidget {
  final RegistrationStatus data;
  final VoidCallback? onEdit;
  final VoidCallback? onContact;
  final VoidCallback? onAddCalendar;
  final VoidCallback? onCancel;
  final VoidCallback? onShare;

  TrackStatusScreen({
    super.key,
    RegistrationStatus? data,
    this.onEdit,
    this.onContact,
    this.onAddCalendar,
    this.onCancel,
    this.onShare,
  }) : data = data ?? RegistrationStatus.sample();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.08).toDouble();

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
            // Same page padding as every other screen, so the shared
            // header sits in exactly the same place.
            padding: MbgAppHeader.pagePadding(context),
            children: [
              // ---------- Header (shared, same as every screen) ----------
              MbgAppHeader(
                title: '',
                onBell: () => _snack(context, 'Notifications'),
                onProfile: () => _snack(context, 'Profile'),
              ),
              SizedBox(height: 13 * MbgAppHeader.scale(context)),
              Text(
                'Registration Status',
                style: AppTypography.style(
                  fontSize: _Ref.pageTitle * u,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  height: 1.1,
                  letterSpacing: -0.3 * u,
                ),
              ),
              SizedBox(height: _Ref.titleToDesc * u),

              // ---------- Description + share ----------
              // ---------- Description + share ----------
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      'Follow each step of your registration and get ready '
                          'for the session.',
                      style: AppTypography.style(
                        fontSize: _Ref.descSize * u,
                        height: 1.5,
                        color: AppColors.textBody,
                      ),
                    ),
                  ),
                  if (onShare != null) ...[
                    SizedBox(width: 12 * u),
                    Tooltip(
                      message: 'Share',
                      child: _CircleButton(
                        u: u,
                        icon: Icons.ios_share_rounded,
                        onTap: onShare!,
                      ),
                    ),
                  ],
                ],
              ),
              SizedBox(height: 18 * u),

              _EventCard(u: u, data: data),
              SizedBox(height: 12 * u),
              _StatusCard(u: u, data: data),
              SizedBox(height: 26 * u),

              // ---------- Timeline ----------
              _SectionTitle(u: u, text: 'Tracking Timeline'),
              SizedBox(height: 14 * u),
              _Timeline(u: u, steps: data.steps),
              SizedBox(height: 26 * u),

              // ---------- Details ----------
              Row(
                children: [
                  Expanded(
                    child: _SectionTitle(u: u, text: 'Submitted Details'),
                  ),
                  if (onEdit != null)
                    InkWell(
                      onTap: onEdit,
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6 * u,
                          vertical: 4 * u,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.edit_outlined,
                              size: 15 * u,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: 4 * u),
                            Text(
                              'Edit',
                              style: AppTypography.style(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 12.5 * u,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 12 * u),
              _DetailsCard(u: u, details: data.details),
              SizedBox(height: 12 * u),
              _ContactCard(u: u, onTap: onContact),
              SizedBox(height: 22 * u),

              // ---------- Actions ----------
              _CalendarButton(
                u: u,
                enabled: data.isApproved,
                onTap: onAddCalendar,
              ),
              SizedBox(height: 6 * u),
              Center(
                child: TextButton(
                  onPressed: () => _confirmCancel(context, u),
                  child: Text(
                    'Cancel Registration',
                    style: AppTypography.style(
                      color: AppColors.error,
                      fontWeight: FontWeight.w600,
                      fontSize: 13 * u,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // TODO: wire these to AppRouter.
  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _confirmCancel(BuildContext context, double u) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Cancel registration?',
          style: AppTypography.style(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          'Are you sure you want to cancel your registration for this event?',
          style: AppTypography.style(
            fontSize: 13.5,
            height: 1.45,
            color: AppColors.textBody,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              'Keep it',
              style: AppTypography.style(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textBody,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              onCancel?.call();
            },
            child: Text(
              'Yes, cancel',
              style: AppTypography.style(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ---------------------- SHARE BUTTON (circle) --------------------- */

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.u,
    required this.icon,
    required this.onTap,
  });

  final double u;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final size = 34 * u;
    return Material(
      color: AppColors.primaryBg,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(icon, color: AppColors.primary, size: 18 * u),
        ),
      ),
    );
  }
}

/* --------------------------- EVENT CARD --------------------------- */

class _EventCard extends StatelessWidget {
  const _EventCard({required this.u, required this.data});

  final double u;
  final RegistrationStatus data;

  @override
  Widget build(BuildContext context) {
    final s = 76 * u;
    return Container(
      padding: EdgeInsets.all(12 * u),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(_Ref.radius * u),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12 * u),
            child: SizedBox(
              width: s,
              height: s,
              child: _image(s),
            ),
          ),
          SizedBox(width: 12 * u),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.eventType.toUpperCase(),
                  style: AppTypography.style(
                    color: AppColors.primary,
                    fontSize: _Ref.overline * u,
                    letterSpacing: 0.6,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4 * u),
                Text(
                  data.eventTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.style(
                    color: AppColors.textPrimary,
                    fontSize: 14 * u,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 6 * u),
                _iconLine(Icons.calendar_today_outlined, data.eventDate),
                _iconLine(Icons.schedule_rounded, data.eventTime),
                _iconLine(Icons.videocam_outlined, data.eventMode),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _image(double s) {
    final url = data.eventImage.trim();
    Widget fallback() => Container(
      color: AppColors.primaryBg,
      alignment: Alignment.center,
      child: Icon(
        Icons.event_outlined,
        color: AppColors.primary,
        size: s * 0.4,
      ),
    );
    if (url.isEmpty) return fallback();
    if (url.startsWith('http://') || url.startsWith('https://')) {
      return Image.network(
        url,
        fit: BoxFit.cover,
        loadingBuilder: (c, child, p) => p == null ? child : fallback(),
        errorBuilder: (_, __, ___) => fallback(),
      );
    }
    return Image.asset(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => fallback(),
    );
  }

  Widget _iconLine(IconData icon, String text) => Padding(
    padding: EdgeInsets.only(top: 3 * u),
    child: Row(
      children: [
        Icon(icon, size: 13 * u, color: AppColors.textBody),
        SizedBox(width: 6 * u),
        Expanded(
          child: Text(
            text,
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
  );
}

/* --------------------------- STATUS CARD -------------------------- */

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.u, required this.data});

  final double u;
  final RegistrationStatus data;

  @override
  Widget build(BuildContext context) {
    final total = data.totalSteps <= 0 ? 1 : data.totalSteps;
    final progress = (data.currentStep / total).clamp(0.0, 1.0).toDouble();
    final approved = data.isApproved;
    final h = 6 * u;

    return Container(
      padding: EdgeInsets.all(14 * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(_Ref.radius * u),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40 * u,
                height: 40 * u,
                decoration: BoxDecoration(
                  color: approved ? AppColors.primary : AppColors.surface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  approved
                      ? Icons.check_rounded
                      : Icons.hourglass_top_rounded,
                  color: approved ? AppColors.surface : AppColors.primary,
                  size: 20 * u,
                ),
              ),
              SizedBox(width: 12 * u),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CURRENT STATUS',
                      style: AppTypography.style(
                        fontSize: 10.5 * u,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textBody,
                        letterSpacing: 0.8,
                      ),
                    ),
                    SizedBox(height: 2 * u),
                    Text(
                      data.statusTitle,
                      style: AppTypography.style(
                        fontSize: 17 * u,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 9 * u,
                  vertical: 4 * u,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Step ${data.currentStep} of ${data.totalSteps}',
                  style: AppTypography.style(
                    fontSize: 11 * u,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 14 * u),

          // Progress bar
          Container(
            height: h,
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(h),
            ),
            child: FractionallySizedBox(
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(h),
                ),
              ),
            ),
          ),
          SizedBox(height: 10 * u),

          Row(
            children: [
              Expanded(
                child: Text(
                  'ID ${data.registrationId}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.style(
                    fontSize: 11.5 * u,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              if (!approved) ...[
                Icon(
                  Icons.schedule_rounded,
                  size: 13 * u,
                  color: AppColors.textBody,
                ),
                SizedBox(width: 4 * u),
                Text(
                  'Update ${data.expectedUpdate}',
                  style: AppTypography.style(
                    fontSize: 11.5 * u,
                    color: AppColors.textBody,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/* ---------------------------- TIMELINE ---------------------------- */

class _Timeline extends StatelessWidget {
  const _Timeline({required this.u, required this.steps});

  final double u;
  final List<TrackStep> steps;

  @override
  Widget build(BuildContext context) {
    final rail = 28 * u;
    return Container(
      padding: EdgeInsets.fromLTRB(14 * u, 16 * u, 14 * u, 16 * u),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(_Ref.radius * u),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: List.generate(steps.length, (i) {
          final step = steps[i];
          final isLast = i == steps.length - 1;
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: rail,
                  child: Column(
                    children: [
                      _dot(step, rail),
                      if (!isLast)
                        Expanded(
                          child: Container(
                            width: 2,
                            margin: EdgeInsets.symmetric(vertical: 4 * u),
                            decoration: BoxDecoration(
                              color: step.state == StepState.done
                                  ? AppColors.primary
                                  : AppColors.borderLight,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox(width: 12 * u),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: isLast ? 0 : 18 * u),
                    child: _content(step),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _dot(TrackStep step, double s) {
    switch (step.state) {
      case StepState.done:
        return Container(
          width: s,
          height: s,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.check_rounded, color: AppColors.surface, size: s * 0.55),
        );
      case StepState.current:
        return Container(
          width: s,
          height: s,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primaryBg,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary, width: 2),
          ),
          child: Container(
            width: s * 0.32,
            height: s * 0.32,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
        );
      case StepState.pending:
        return Container(
          width: s,
          height: s,
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.borderLight, width: 1.5),
          ),
          child: Icon(
            step.icon,
            color: AppColors.textBody.withOpacity(0.6),
            size: s * 0.5,
          ),
        );
    }
  }

  Widget _content(TrackStep step) {
    final pending = step.state == StepState.pending;
    final current = step.state == StepState.current;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 4 * u),
        Row(
          children: [
            Flexible(
              child: Text(
                step.title,
                style: AppTypography.style(
                  fontSize: 13.5 * u,
                  fontWeight: FontWeight.w700,
                  color: pending
                      ? AppColors.textBody
                      : AppColors.textPrimary,
                ),
              ),
            ),
            if (current) ...[
              SizedBox(width: 8 * u),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 7 * u,
                  vertical: 2 * u,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryBg,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'In progress',
                  style: AppTypography.style(
                    fontSize: 10 * u,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
        SizedBox(height: 3 * u),
        Text(
          step.subtitle,
          style: AppTypography.style(
            fontSize: _Ref.meta * u,
            color: pending
                ? AppColors.textBody.withOpacity(0.75)
                : AppColors.textBody,
            height: 1.4,
          ),
        ),
        if (step.dateText != null) ...[
          SizedBox(height: 4 * u),
          Text(
            step.dateText!,
            style: AppTypography.style(
              fontSize: 11 * u,
              fontWeight: FontWeight.w500,
              color: current ? AppColors.primary : AppColors.textBody,
            ),
          ),
        ],
      ],
    );
  }
}

/* -------------------------- DETAILS CARD -------------------------- */

class _DetailsCard extends StatelessWidget {
  const _DetailsCard({required this.u, required this.details});

  final double u;
  final Map<String, String> details;

  @override
  Widget build(BuildContext context) {
    final entries = details.entries.toList();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14 * u),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(_Ref.radius * u),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: List.generate(entries.length, (i) {
          final e = entries[i];
          return Container(
            padding: EdgeInsets.symmetric(vertical: 12 * u),
            decoration: BoxDecoration(
              border: i == entries.length - 1
                  ? null
                  : Border(bottom: BorderSide(color: AppColors.borderLight)),
            ),
            child: Row(
              children: [
                Text(
                  e.key,
                  style: AppTypography.style(
                    fontSize: _Ref.meta * u,
                    color: AppColors.textBody,
                  ),
                ),
                SizedBox(width: 12 * u),
                Expanded(
                  child: Text(
                    e.value,
                    textAlign: TextAlign.right,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      fontSize: 12.5 * u,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

/* -------------------------- CONTACT CARD -------------------------- */

class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.u, this.onTap});

  final double u;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceMint,
      borderRadius: BorderRadius.circular(_Ref.radius * u),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_Ref.radius * u),
        child: Padding(
          padding: EdgeInsets.all(12 * u),
          child: Row(
            children: [
              Container(
                width: 38 * u,
                height: 38 * u,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.chat_bubble_outline_rounded,
                  color: AppColors.primary,
                  size: 18 * u,
                ),
              ),
              SizedBox(width: 12 * u),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Need help?',
                      style: AppTypography.style(
                        fontSize: _Ref.body * u,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 2 * u),
                    Text(
                      'Contact our training support team',
                      style: AppTypography.style(
                        fontSize: 11.5 * u,
                        color: AppColors.textBody,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: AppColors.primary,
                size: 20 * u,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ------------------------- CALENDAR BUTTON ------------------------ */

class _CalendarButton extends StatelessWidget {
  const _CalendarButton({
    required this.u,
    required this.enabled,
    this.onTap,
  });

  final double u;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final fg = enabled
        ? AppColors.surface
        : AppColors.primary.withOpacity(0.55);
    return SizedBox(
      height: 46 * u,
      child: Material(
        color: enabled ? AppColors.primary : AppColors.primaryBg,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: enabled ? onTap : null,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.calendar_month_outlined, color: fg, size: 18 * u),
              SizedBox(width: 8 * u),
              Text(
                enabled ? 'Add to Calendar' : 'Add to Calendar after approval',
                style: AppTypography.style(
                  color: fg,
                  fontSize: 13.5 * u,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* -------------------------- SECTION TITLE ------------------------- */

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.u, required this.text});

  final double u;
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTypography.style(
      fontSize: _Ref.sectionTitle * u,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
    ),
  );
}