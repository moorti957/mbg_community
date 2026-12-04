// lib/features/consultation/consultation_detail_screen.dart
//
// Consultation Details:
//   • Header: shared MbgAppHeader (back, title, search + bell + profile)
//   • Top card: icon tile + title
//   • Info card: Topic / Submitted On / Urgency Level / Related Area
//   • Detail Information box + Attachment (PDF with download)
//   • Response card (only if a response exists)
//
// No status pill. Opened from My Consultations on card tap.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/ask_expert/my_consultations_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 360;
  static double screenH = 20;
  static double screenTop = 12;
  static double screenBottom = 28;

  static double cardRadius = 16;
  static double cardPad = 14;
  static double cardGap = 14;

  static double tile = 45;
  static double tileRadius = 12;
  static double tileIcon = 21;
}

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

/// Jun 14, 2025
String _fmtDate(DateTime d) =>
    '${_months[d.month - 1]} ${d.day.toString().padLeft(2, '0')}, ${d.year}';

IconData _categoryIcon(ConsultationCategory c) {
  switch (c) {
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

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class ConsultationDetailScreen extends StatelessWidget {
  const ConsultationDetailScreen({super.key, required this.consultation});

  final MyConsultation consultation;

  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _download(BuildContext context) async {
    final c = consultation;
    final url = c.attachmentUrl.trim();
    if (url.isEmpty) {
      _snack(context, 'File not available');
      return;
    }
    _snack(context, 'Downloading ${c.attachmentName}…');
    try {
      final ok = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && context.mounted) {
        _snack(context, 'Could not open the file');
      }
    } catch (_) {
      if (context.mounted) _snack(context, 'Could not open the file');
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = consultation;
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.08).toDouble();
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    final hasDetails = c.details.trim().isNotEmpty;
    final hasAttachment = c.attachmentName.trim().isNotEmpty;
    final hasResponse = c.response.trim().isNotEmpty;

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
                onSearch: () => _snack(context, 'Search'),
                onBell: () => _snack(context, 'Notifications'),
                onProfile: () => _snack(context, 'Profile'),
              ),
              SizedBox(height: 16 * u),

              // ---------- Top card ----------
              _Card(
                u: u,
                child: Row(
                  children: [
                    _IconTile(u: u, icon: _categoryIcon(c.category)),
                    SizedBox(width: 14 * u),
                    Expanded(
                      child: Text(
                        c.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(
                          fontSize: 12.9 * u,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.25,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: _Ref.cardGap * u),

              // ---------- Info card ----------
              _Card(
                u: u,
                child: Column(
                  children: [
                    _InfoRow(
                      u: u,
                      icon: Icons.layers_outlined,
                      label: 'Topic',
                      value: c.title,
                    ),
                    _RowDivider(u: u),
                    _InfoRow(
                      u: u,
                      icon: Icons.calendar_today_outlined,
                      label: 'Submitted On',
                      value: _fmtDate(c.submittedAt),
                    ),
                    _RowDivider(u: u),
                    _InfoRow(
                      u: u,
                      icon: Icons.bolt_rounded,
                      label: 'Urgency Level',
                      value: c.urgency,
                      asPill: true,
                    ),
                    if (c.relatedArea.trim().isNotEmpty) ...[
                      _RowDivider(u: u),
                      _InfoRow(
                        u: u,
                        icon: Icons.sell_outlined,
                        label: 'Related Area',
                        value: c.relatedArea,
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(height: _Ref.cardGap * u),

              // ---------- Detail information + attachment ----------
              if (hasDetails || hasAttachment) ...[
                _Card(
                  u: u,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (hasDetails) ...[
                        _SectionTitle(
                          u: u,
                          icon: Icons.edit_note_rounded,
                          title: 'Detail Information',
                        ),
                        SizedBox(height: 10 * u),
                        Container(
                          padding: EdgeInsets.all(14 * u),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceMint,
                            borderRadius: BorderRadius.circular(12 * u),
                          ),
                          child: Text(
                            c.details,
                            style: AppTypography.style(
                              fontSize: 11.5 * u,
                              height: 1.5,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                      if (hasDetails && hasAttachment)
                        SizedBox(height: 18 * u),
                      if (hasAttachment) ...[
                        _SectionTitle(
                          u: u,
                          icon: Icons.attach_file_rounded,
                          title: 'Attachment',
                        ),
                        SizedBox(height: 10 * u),
                        _AttachmentRow(
                          u: u,
                          name: c.attachmentName,
                          size: c.attachmentSize,
                          onDownload: () => _download(context),
                        ),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: _Ref.cardGap * u),
              ],

              // ---------- Response ----------
              if (hasResponse) _ResponseCard(u: u, text: c.response),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Pieces
// ---------------------------------------------------------------------------

/// White card with soft shadow (same look as My Consultations cards).
class _Card extends StatelessWidget {
  const _Card({required this.u, required this.child});

  final double u;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(_Ref.cardPad * u),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(_Ref.cardRadius * u),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({required this.u, required this.icon});

  final double u;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _Ref.tile * u,
      height: _Ref.tile * u,
      decoration: BoxDecoration(
        color: AppColors.iconBackground,
        borderRadius: BorderRadius.circular(_Ref.tileRadius * u),
      ),
      child: Icon(icon, size: _Ref.tileIcon * u, color: AppColors.primary),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.u,
    required this.icon,
    required this.label,
    required this.value,
    this.asPill = false,
  });

  final double u;
  final IconData icon;
  final String label;
  final String value;
  final bool asPill;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10 * u),
      child: Row(
        children: [
          Icon(icon, size: 20 * u, color: AppColors.primary),
          SizedBox(width: 12 * u),
          SizedBox(
            width: 104 * u,
            child: Text(
              label,
              maxLines: 1,
              style: AppTypography.style(
                fontSize: 11.5 * u,
                color: AppColors.textBody,
              ),
            ),
          ),
          Text(
            ':',
            style: AppTypography.style(
              fontSize: 11.5 * u,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(width: 12 * u),
          Expanded(
            child: asPill
                ? Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 14 * u,
                  vertical: 5 * u,
                ),
                decoration: BoxDecoration(
                  color: AppColors.iconBackground,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  value,
                  style: AppTypography.style(
                    fontSize: 11.5 * u,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
            )
                : Text(
              value,
              style: AppTypography.style(
                fontSize: 11.5 * u,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RowDivider extends StatelessWidget {
  const _RowDivider({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) =>
      Container(height: 1, color: AppColors.borderLight);
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.u,
    required this.icon,
    required this.title,
  });

  final double u;
  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 24 * u, color: AppColors.primary),
        SizedBox(width: 10 * u),
        Text(
          title,
          style: AppTypography.style(
            fontSize: 11.5 * u,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}

class _AttachmentRow extends StatelessWidget {
  const _AttachmentRow({
    required this.u,
    required this.name,
    required this.size,
    required this.onDownload,
  });

  final double u;
  final String name;
  final String size;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    final label = size.trim().isEmpty ? name : '$name ($size)';

    return Material(
      color: AppColors.surfaceMint,
      borderRadius: BorderRadius.circular(12 * u),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onDownload,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14 * u, vertical: 12 * u),
          child: Row(
            children: [
              _PdfBadge(u: u),
              SizedBox(width: 14 * u),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.style(
                    fontSize: 11.5 * u,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              SizedBox(width: 8 * u),
              Icon(
                Icons.file_download_outlined,
                size: 26 * u,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Document icon with a small red "PDF" badge.
class _PdfBadge extends StatelessWidget {
  const _PdfBadge({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 38 * u,
      height: 42 * u,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Icon(
              Icons.insert_drive_file_outlined,
              size: 30 * u,
              color: const Color(0xFF8E9A96),
            ),
          ),
          Positioned(
            left: -4 * u,
            bottom: 4 * u,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 4 * u, vertical: 2 * u),
              decoration: BoxDecoration(
                color: const Color(0xFFE53935),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Text(
                'PDF',
                style: AppTypography.style(
                  fontSize: 8.5 * u,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  height: 1.1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResponseCard extends StatelessWidget {
  const _ResponseCard({required this.u, required this.text});

  final double u;
  final String text;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);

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
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: AppColors.iconBackground,
            padding: EdgeInsets.symmetric(
              horizontal: _Ref.cardPad * u,
              vertical: 12 * u,
            ),
            child: Row(
              children: [
                Icon(Icons.chat_rounded, size: 20 * u, color: AppColors.primary),
                SizedBox(width: 12 * u),
                Text(
                  'Response',
                  style: AppTypography.style(
                    fontSize: 12 * u,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(_Ref.cardPad * u),
            child: Text(
              text,
              style: AppTypography.style(
                fontSize: 11.5 * u,
                height: 1.55,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}