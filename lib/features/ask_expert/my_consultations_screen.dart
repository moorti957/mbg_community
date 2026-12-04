// lib/features/consultation/my_consultations_screen.dart
//
// My Consultations — simple card list.
//
// Layout:
//   • Header: shared MbgAppHeader (back, title, search + bell + profile)
//   • Subtitle
//   • Cards: mint icon tile | divider | title + date + description | chevron
//
// No status pills, no tracker, no summary strip.
//
// Sizes are reference px from a 360-wide design, scaled gently with
// `u = screenWidth / 360` (clamped 0.92–1.08).
//
// Data: `_demoConsultations` is sample data, shown when `consultations`
// is null. Pass your API / Riverpod list instead.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/features/consultation/consultation_detail_screen.dart';
// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 360;

  static double screenH = 20;
  static double screenTop = 12;
  static double screenBottom = 28;

  // Card
  static double cardRadius = 16;
  static double cardPadV = 14;
  static double cardPadH = 14;
  static double cardGap = 12;

  // Icon tile
  // Icon tile
  static double tile = 49;
  static double tileRadius = 12;
  static double tileIcon = 20;
}

// ---------------------------------------------------------------------------
// Model + sample data
// ---------------------------------------------------------------------------

enum ConsultationStatus { pending, inReview, responded, closed }

enum ConsultationCategory { question, scenario, riskConcern, program }

class MyConsultation {
  MyConsultation({
    required this.id,
    required this.title,
    required this.category,
    required this.status,
    required this.submittedAt,
    this.description = '',
    this.imageUrl = '',
    this.expertName,
    this.respondedAt,
    this.closedAt,
    this.urgency = 'Standard',
    this.relatedArea = '',
    this.details = '',
    this.response = '',
    this.attachmentName = '',
    this.attachmentSize = '',
    this.attachmentUrl = '',
  });

  final String id; // e.g. MBG-2026-014
  final String title;
  final ConsultationCategory category;
  final ConsultationStatus status;
  final DateTime submittedAt;

  /// One-line text under the date. Empty = default line by status.
  final String description;

  /// Not shown in this design (icon tile is used). Kept so existing
  /// API mapping code keeps compiling.
  final String imageUrl;

  final String? expertName;
  final DateTime? respondedAt;
  final DateTime? closedAt;

  // ---- Details screen ----
  final String urgency; // e.g. Standard / Urgent
  final String relatedArea; // e.g. Clinical Practice
  final String details; // full question / description text
  final String response; // expert response, empty = not shown
  final String attachmentName; // e.g. Case_Summary.pdf, empty = no attachment
  final String attachmentSize; // e.g. 1.2 MB
  final String attachmentUrl; // http(s) link to the file
}

// TODO: replace with data from your API / provider.
const String _dummyPdf =
    'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf';

// TODO: replace with data from your API / provider.
final List<MyConsultation> _demoConsultations = [
  MyConsultation(
    id: 'MBG-2025-021',
    title: 'Clinical Case Consultation',
    category: ConsultationCategory.question,
    status: ConsultationStatus.responded,
    submittedAt: DateTime(2025, 6, 20),
    description: 'Received guidance and next steps.',
    urgency: 'Standard',
    relatedArea: 'Clinical Practice',
    details:
    "I'm seeking guidance on how to support a client experiencing "
        'increased anxiety during treatment sessions.',
    response:
    "Validate the client's experience and explore recent triggers. "
        'Consider incorporating brief grounding techniques at the start of '
        'sessions and monitor changes in symptoms for additional support.',
    attachmentName: 'Case_Summary.pdf',
    attachmentSize: '1.2 MB',
    attachmentUrl: _dummyPdf,
  ),
  MyConsultation(
    id: 'MBG-2025-020',
    title: 'Client Treatment Planning',
    category: ConsultationCategory.scenario,
    status: ConsultationStatus.inReview,
    submittedAt: DateTime(2025, 6, 14),
    description: 'Your request is being reviewed by our team.',
    urgency: 'Standard',
    relatedArea: 'Treatment Planning',
    details:
    'Looking for input on structuring a long-term treatment plan for a '
        'client with co-occurring conditions.',
    attachmentName: 'Treatment_Plan.pdf',
    attachmentSize: '860 KB',
    attachmentUrl: _dummyPdf,
  ),
  MyConsultation(
    id: 'MBG-2025-018',
    title: 'Behavioral Assessment',
    category: ConsultationCategory.riskConcern,
    status: ConsultationStatus.inReview,
    submittedAt: DateTime(2025, 6, 5),
    description: 'A consultation session is scheduled.',
    urgency: 'Urgent',
    relatedArea: 'Assessment',
    details:
    'Need guidance on selecting an appropriate behavioral assessment '
        'tool for an adolescent client.',
  ),
  MyConsultation(
    id: 'MBG-2025-015',
    title: 'Program Development',
    category: ConsultationCategory.program,
    status: ConsultationStatus.closed,
    submittedAt: DateTime(2025, 5, 28),
    description: 'Consultation completed with recommendations.',
    urgency: 'Standard',
    relatedArea: 'Program Management',
    details:
    'Seeking recommendations for developing a new group therapy '
        'program for our clinic.',
    response:
    'Start with a needs assessment, define clear outcomes, and pilot '
        'the program with a small cohort before scaling up.',
    attachmentName: 'Program_Outline.pdf',
    attachmentSize: '2.4 MB',
    attachmentUrl: _dummyPdf,
  ),
];

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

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

/// Jun 05, 2025
String _fmtDate(DateTime d) =>
    '${_months[d.month - 1]} ${d.day.toString().padLeft(2, '0')}, ${d.year}';

extension _CategoryX on ConsultationCategory {
  IconData get icon {
    switch (this) {
      case ConsultationCategory.question:
        return Icons.contact_support_outlined;
      case ConsultationCategory.scenario:
        return Icons.assignment_outlined;
      case ConsultationCategory.riskConcern:
        return Icons.gpp_maybe_outlined;
      case ConsultationCategory.program:
        return Icons.groups_2_outlined;
    }
  }
}

extension _StatusX on ConsultationStatus {
  bool get isDone =>
      this == ConsultationStatus.responded || this == ConsultationStatus.closed;

  /// Default one-line text when `description` is empty.
  String get defaultLine {
    switch (this) {
      case ConsultationStatus.pending:
        return 'Your request has been submitted.';
      case ConsultationStatus.inReview:
        return 'Your request is being reviewed by our team.';
      case ConsultationStatus.responded:
        return 'Received guidance and next steps.';
      case ConsultationStatus.closed:
        return 'Consultation completed with recommendations.';
    }
  }
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class MyConsultationsScreen extends StatefulWidget {
  const MyConsultationsScreen({
    super.key,
    this.consultations,
    this.onViewResponse,
    this.onViewDetails,
  });

  /// If null, demo data is used.
  final List<MyConsultation>? consultations;

  /// Wire these to your router (e.g. ConsultationDetailScreen).
  /// Tap on a Responded / Closed card → onViewResponse,
  /// any other card → onViewDetails.
  final void Function(BuildContext context, MyConsultation c)? onViewResponse;
  final void Function(BuildContext context, MyConsultation c)? onViewDetails;

  @override
  State<MyConsultationsScreen> createState() => _MyConsultationsScreenState();
}

class _MyConsultationsScreenState extends State<MyConsultationsScreen> {
  List<MyConsultation> get _all => widget.consultations ?? _demoConsultations;

  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _onCardTap(MyConsultation c) {
    final cb = c.status.isDone ? widget.onViewResponse : widget.onViewDetails;
    if (cb != null) {
      cb(context, c);
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ConsultationDetailScreen(consultation: c),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.08).toDouble();
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    final list = _all;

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
              _Ref.screenH,
              _Ref.screenTop,
              _Ref.screenH,
              bottomInset + _Ref.screenBottom,
            ),
            children: [
              MbgAppHeader(
                title: '',
                showBack: true,
                showActions: true,
                onSearch: () => _snack('Search'),
                onBell: () => _snack('Notifications'),
                onProfile: () => _snack('Profile'),
              ),
              SizedBox(height: 14 * u),
              Text(
                'My Consultations',
                style: AppTypography.style(
                  fontSize: 18 * u,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                  height: 1.45,
                ),
              ),
              SizedBox(height: 10 * u),

              // ---------- Subtitle ----------
              Text(
                'View all your consultation requests and their details.',
                style: AppTypography.style(
                  fontSize: 13 * u,
                  height: 1.45,
                  color: AppColors.textBody,
                ),
              ),
              SizedBox(height: 18 * u),

              // ---------- List ----------
              if (list.isEmpty)
                _EmptyState(
                  u: u,
                  text: "You haven't submitted any consultation requests yet.",
                )
              else
                for (var i = 0; i < list.length; i++) ...[
                  if (i > 0) SizedBox(height: _Ref.cardGap * u),
                  _ConsultationCard(
                    u: u,
                    c: list[i],
                    onTap: () => _onCardTap(list[i]),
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
// Consultation card
// ---------------------------------------------------------------------------

class _ConsultationCard extends StatelessWidget {
  const _ConsultationCard({
    required this.u,
    required this.c,
    required this.onTap,
  });

  final double u;
  final MyConsultation c;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    final line =
    c.description.trim().isEmpty ? c.status.defaultLine : c.description;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: _Ref.cardPadH * u,
              vertical: _Ref.cardPadV * u,
            ),
            child: Row(
              children: [
                // ---------- Icon tile ----------
                Container(
                  width: _Ref.tile * u,
                  height: _Ref.tile * u,
                  decoration: BoxDecoration(
                    color: AppColors.iconBackground,
                    borderRadius: BorderRadius.circular(_Ref.tileRadius * u),
                  ),
                  child: Icon(
                    c.category.icon,
                    size: _Ref.tileIcon * u,
                    color: AppColors.primary,
                  ),
                ),

                // ---------- Vertical divider ----------
                Container(
                  width: 1,
                  height: 62 * u,
                  margin: EdgeInsets.symmetric(horizontal: 12 * u),
                  color: AppColors.borderLight,
                ),

                // ---------- Text ----------
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(
                          fontSize: 12 * u,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.25,
                        ),
                      ),
                      SizedBox(height: 6 * u),
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today_outlined,
                            size: 14 * u,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 8 * u),
                          Text(
                            _fmtDate(c.submittedAt),
                            style: AppTypography.style(
                              fontSize: 10.5 * u,
                              color: AppColors.textBody,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 5 * u),
                      Text(
                        line,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(
                          fontSize: 10 * u,
                          height: 1.35,
                          color: AppColors.textBody,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 8 * u),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 24 * u,
                  color: AppColors.primary,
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
// Empty state
// ---------------------------------------------------------------------------

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.u, required this.text});

  final double u;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 32 * u, horizontal: 20 * u),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_Ref.cardRadius * u),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Column(
        children: [
          Container(
            width: 52 * u,
            height: 52 * u,
            decoration: BoxDecoration(
              color: AppColors.iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.forum_outlined,
              color: AppColors.primary,
              size: 24 * u,
            ),
          ),
          SizedBox(height: 12 * u),
          Text(
            text,
            textAlign: TextAlign.center,
            style: AppTypography.style(
              fontSize: 13 * u,
              color: AppColors.textBody,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}