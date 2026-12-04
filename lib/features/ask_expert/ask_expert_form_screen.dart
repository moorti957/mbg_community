// lib/features/ask_expert/ask_expert_form_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ============================================================
// COLORS
// ============================================================

// ============================================================
// TYPOGRAPHY
// ============================================================
// Saare text ka size yahin se badhao/ghatao (1.10 = +10%).
double fontScale = 1.10;

// ============================================================
// SCREEN  (design reference width = 318)
// ============================================================
class AskExpertFormScreen extends StatefulWidget {
  final int initialTopic;

  const AskExpertFormScreen({super.key, this.initialTopic = 0});

  @override
  State<AskExpertFormScreen> createState() => _AskExpertFormScreenState();
}

class _AskExpertFormScreenState extends State<AskExpertFormScreen> {
  int _topic = 0;
  int _urgency = 0;
  String? _area;
  final _ctrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _topic = widget.initialTopic;
  }

  static const List<String> _areas = [
    'Clinical Practice',
    'Documentation',
    'Medication',
    'Patient Safety',
    'Other',
  ];

  final _focus = FocusNode();

  @override
  void dispose() {
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  // TODO: wire these to AppRouter.
  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.sizeOf(context).width / 318;
    // Left / right gap shared with MbgAppHeader so everything lines up.
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // ---------- APP BAR (shared, same as every screen) ----------
            Padding(
              padding: MbgAppHeader.pagePadding(
                context,
                bottom: 0,
              ).copyWith(bottom: 0),
              child: MbgAppHeader(
                title: 'Ask an Expert',
                onBell: () => _snack('Notifications'),
                onProfile: () => _snack('Profile'),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                physics: ClampingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(edge, 14 * hu, edge, 14 * s),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _hero(s),
                      SizedBox(height: 8 * s),
                      _form(s),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // HERO BANNER  (x 10–312, h ≈ 84)
  // ----------------------------------------------------------

  Widget _hero(double s) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16 * s),
      child: SizedBox(
        height: 98 * s,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background image
            Image.asset(
              'assets/images/ask_expert_form_hero.png',
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
              errorBuilder: (_, __, ___) =>
                  Container(color: AppColors.primary),
            ),

            // Transparent overlay across the entire banner
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.primary.withValues(alpha: 0.88),
                    AppColors.primary.withValues(alpha: 0.68),
                    AppColors.primary.withValues(alpha: 0.42),
                    AppColors.primary.withValues(alpha: 0.22),
                  ],
                  stops: [0.0, 0.40, 0.72, 1.0],
                ),
              ),
            ),

            // Heading
            // Title
            Positioned(
              left: 18 * s,
              top: 10 * s,
              child: Text(
                'Professional Guidance',
                style: AppTypography.heading(
                  size: 17 * s,
                  color: AppColors.surface,
                  weight: FontWeight.w700,
                ),
              ),
            ),

// Description
            Positioned(
              left: 18 * s,
              top: 42 * s,
              width: 168 * s,
              child: Text(
                'Share your question or concern and get support from experienced professionals.',
                style: AppTypography.style(
                  size: 8.8 * s,
                  color: AppColors.surface,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  // ----------------------------------------------------------
  // FORM CONTAINER
  // ----------------------------------------------------------
  Widget _form(double s) {
    return Container(
      padding: EdgeInsets.fromLTRB(12 * s, 10 * s, 10 * s, 14 * s),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16 * s),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Consultation Request',
            style: AppTypography.style(
              size: 15 * s,
              color: AppColors.primary,
              weight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 12 * s),

          // ----- Topic -----
          _label(s, 'Consultation Topic', required: true),
          SizedBox(height: 6 * s),
          _topicOption(
            s,
            i: 0,
            icon: Icons.help_outline_rounded,
            title: 'Ask a Question',
            desc:
            'Submit a clinical or professional practice-related question.',
          ),
          SizedBox(height: 5 * s),
          _topicOption(
            s,
            i: 1,
            icon: Icons.assignment_outlined,
            title: 'Submit a Client Scenario',
            desc:
            'Describe a challenging situation and request guidance on possible next steps.',
          ),
          SizedBox(height: 5 * s),
          _topicOption(
            s,
            i: 2,
            icon: Icons.gpp_maybe_outlined,
            title: 'Request Support for a Risk Concern',
            desc:
            'Seek professional guidance regarding a potential safety or risk-related concern.',
          ),
          SizedBox(height: 16 * s),

          // ----- Details -----
          _label(s, 'Your Question / Details', required: true),
          SizedBox(height: 6 * s),
          GestureDetector(
            // Box mein kahin bhi tap karo, keyboard khul jaayega
            onTap: () => _focus.requestFocus(),
            behavior: HitTestBehavior.opaque,
            child: Container(
              constraints: BoxConstraints(minHeight: 80 * s),
              decoration: _box(s, 7),
              padding: EdgeInsets.symmetric(
                horizontal: 12 * s,
                vertical: 10 * s,
              ),
              child: TextField(
                controller: _ctrl,
                focusNode: _focus,
                maxLength: 1000,
                minLines: 3,
                maxLines: 6,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                textAlignVertical: TextAlignVertical.top,
                onChanged: (_) => setState(() {}),
                cursorColor: AppColors.primary,
                // Typed text ka style (font + dark color)
                style: AppTypography.style(
                  size: 10.4 * s,
                  color: AppColors.textPrimary,
                  height: 1.4,
                ),

                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  counterText: '',
                  contentPadding: EdgeInsets.zero,
                  hintText:
                  'Type your question or provide details about your consultation request...',
                  hintMaxLines: 3,
                  hintStyle: AppTypography.style(
                    size: 10 * s,
                    color: AppColors.textBody,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: 4 * s),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: EdgeInsets.only(right: 2 * s),
              child: Text(
                '${_ctrl.text.length} / 1,000',
                style: AppTypography.style(
                  size: 8.6 * s,
                  color: AppColors.textBody,
                ),
              ),
            ),
          ),
          SizedBox(height: 10 * s),

          // ----- Related Area -----
          _label(s, 'Related Area', optional: true),
          SizedBox(height: 6 * s),
          Container(
            height: 32 * s,
            decoration: _box(s, 6),
            padding: EdgeInsets.symmetric(horizontal: 9 * s),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: _area,
                icon: Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 17 * s,
                  color: AppColors.textPrimary,
                ),
                hint: Text(
                  'Select a topic',
                  style: AppTypography.style(size: 10 * s),
                ),
                style: AppTypography.style(size: 10 * s),
                items: _areas
                    .map(
                      (e) => DropdownMenuItem<String>(value: e, child: Text(e)),
                )
                    .toList(),
                onChanged: (v) => setState(() => _area = v),
              ),
            ),
          ),
          SizedBox(height: 14 * s),

          // ----- Urgency -----
          _label(s, 'Urgency Level', required: true),
          SizedBox(height: 7 * s),
          Row(
            children: [
              Expanded(child: _urgencyOption(s, 0, 'Standard')),
              SizedBox(width: 6 * s),
              Expanded(child: _urgencyOption(s, 1, 'High')),
              SizedBox(width: 6 * s),
              Expanded(child: _urgencyOption(s, 2, 'Urgent')),
            ],
          ),
          SizedBox(height: 17 * s),

          // ----- Files -----
          _label(s, 'Additional Files', optional: true),
          SizedBox(height: 7 * s),
          CustomPaint(
            // Dashed rounded border, like the reference
            painter: _DashedBorderPainter(
              color: AppColors.primary,
              radius: 10 * s,
              strokeWidth: 1,
              dash: 4 * s,
              gap: 3 * s,
            ),
            child: Container(
              height: 54 * s,
              padding: EdgeInsets.symmetric(horizontal: 12 * s),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(10 * s),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.cloud_upload_outlined,
                    size: 27 * s,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 10 * s),

                  // Thin dashed vertical divider
                  CustomPaint(
                    size: Size(1, 26 * s),
                    painter: _DashedLinePainter(
                      color: AppColors.primary,
                      dash: 3 * s,
                      gap: 2.5 * s,
                    ),
                  ),
                  SizedBox(width: 10 * s),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text.rich(
                            TextSpan(
                              style: AppTypography.style(
                                size: 8.8 * s,
                                color: AppColors.primary,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Upload file(s) ',
                                  style: AppTypography.style(
                                    size: 10.7 * s,
                                    color: AppColors.textPrimary,
                                    weight: FontWeight.w900,
                                  ),
                                ),
                                TextSpan(text: '(PDF, DOC, JPG, PNG)'),
                              ],
                            ),
                            maxLines: 1,
                          ),
                        ),
                        SizedBox(height: 3 * s),
                        Text(
                          'Max 5 MB per file · Up to 3 files',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.style(
                            size: 8.4 * s,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8 * s),

                  // Browse Files — green pill, white bold text
                  Material(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(9 * s),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(9 * s),
                      onTap: () {
                        // TODO: file picker
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 11 * s,
                          vertical: 7 * s,
                        ),
                        child: Text(
                          'Browse Files',
                          style: AppTypography.style(
                            size: 9 * s,
                            color: AppColors.surface,
                            weight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16 * s),

          // ----- Submit -----
          Material(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(9 * s),
            child: InkWell(
              borderRadius: BorderRadius.circular(9 * s),
              onTap: () {
                // TODO: submit
              },
              child: SizedBox(
                height: 38 * s,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.send_outlined,
                      size: 15 * s,
                      color: AppColors.surface,
                    ),
                    SizedBox(width: 9 * s),
                    Text(
                      'Submit',
                      style: AppTypography.style(
                        size: 13.5 * s,
                        color: AppColors.surface,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // HELPERS
  // ----------------------------------------------------------
  BoxDecoration _box(double s, double r) => BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(r * s),
    border: Border.all(color: AppColors.border, width: 1),
  );

  Widget _label(
      double s,
      String t, {
        bool required = false,
        bool optional = false,
      }) {
    return Text.rich(
      TextSpan(
        style: AppTypography.style(size: 10.8 * s, weight: FontWeight.w700),
        children: [
          TextSpan(text: t),
          if (optional)
            TextSpan(
              text: ' (Optional)',
              style: AppTypography.style(
                size: 10.8 * s,
                weight: FontWeight.w700,
              ),
            ),
          if (required)
            TextSpan(
              text: ' *',
              style: AppTypography.style(
                size: 10.8 * s,
                color: AppColors.primary,
                weight: FontWeight.w700,
              ),
            ),
        ],
      ),
    );
  }

  Widget _radio(double s, bool on) {
    return Container(
      width: 15 * s,
      height: 15 * s,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.surface,
        border: Border.all(
          color: on ? AppColors.primary : AppColors.primary,
          width: 1.3,
        ),
      ),
      child: on
          ? Center(
        child: Container(
          width: 8 * s,
          height: 8 * s,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
        ),
      )
          : null,
    );
  }

  Widget _topicOption(
      double s, {
        required int i,
        required IconData icon,
        required String title,
        required String desc,
      }) {
    final on = _topic == i;
    return GestureDetector(
      onTap: () => setState(() => _topic = i),
      child: Container(
        constraints: BoxConstraints(minHeight: 52 * s),
        padding: EdgeInsets.symmetric(horizontal: 8 * s, vertical: 7 * s),
        decoration: BoxDecoration(
          color: on ? AppColors.background : AppColors.surface,
          borderRadius: BorderRadius.circular(8 * s),
          border: Border.all(
            color: on ? AppColors.primary : AppColors.border,
            width: on ? 1.2 : 1,
          ),
        ),
        child: Row(
          children: [
            _radio(s, on),
            SizedBox(width: 14 * s),
            Icon(icon, size: 22 * s, color: AppColors.primary),
            SizedBox(width: 11 * s),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      size: 9.5 * s,
                      weight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 1 * s),
                  Text(
                    desc,
                    style: AppTypography.style(
                      size: 8.9 * s,
                      color: AppColors.textBody,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _urgencyOption(double s, int i, String label) {
    final on = _urgency == i;
    return GestureDetector(
      onTap: () => setState(() => _urgency = i),
      child: Container(
        height: 30 * s,
        decoration: BoxDecoration(
          color: on ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(8 * s),
          border: Border.all(
            color: on ? AppColors.primary : AppColors.border,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 12 * s,
              height: 12 * s,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surface,
                  border: Border.all(
                    color: on ? AppColors.primary : AppColors.primary,
                    width: 1.2,
                  ),
                ),
                child: on
                    ? Center(
                  child: Container(
                    width: 6 * s,
                    height: 6 * s,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                )
                    : null,
              ),
            ),
            SizedBox(width: 6 * s),
            Text(
              label,
              style: AppTypography.style(
                size: 9.6 * s,
                color: on ? AppColors.surface : AppColors.textPrimary,
                weight: on ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Dashed rounded-rectangle border.
class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({
    required this.color,
    required this.radius,
    this.strokeWidth = 1,
    this.dash = 4,
    this.gap = 3,
  });

  final Color color;
  final double radius;
  final double strokeWidth;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final rect = Offset.zero & size;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          rect.deflate(strokeWidth / 2),
          Radius.circular(radius),
        ),
      );

    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        final end = (d + dash).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(d, end), paint);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter old) =>
      old.color != color ||
          old.radius != radius ||
          old.dash != dash ||
          old.gap != gap ||
          old.strokeWidth != strokeWidth;
}

/// Vertical dashed line (fills the painter's height).
class _DashedLinePainter extends CustomPainter {
  _DashedLinePainter({required this.color, this.dash = 3, this.gap = 2.5});

  final Color color;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.width;
    final x = size.width / 2;
    var y = 0.0;
    while (y < size.height) {
      final end = (y + dash).clamp(0.0, size.height);
      canvas.drawLine(Offset(x, y), Offset(x, end), paint);
      y += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter old) =>
      old.color != color || old.dash != dash || old.gap != gap;
}