// lib/features/supervisor/supervisor_tools_screen.dart
//
// Supervisor Tools — matches the reference design (306 x 611 px):
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Shared MbgHeroBanner (same banner as every screen)
//   • 6 tool cards: photo left, thin teal divider, serif title, text,
//     mint chevron circle
//
// Fonts: DM Serif Display (titles) + DM Sans (text) via google_fonts
// (pubspec.yaml:  google_fonts: ^6.2.1).
//
// Spacing: the whole screen sits inside `_Ref.screenH` / `_Ref.screenTop` /
// `_Ref.screenBottom` padding, so no box touches the phone's edges.
// All font sizes are scaled by `fontScale` (+4%).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 306` converts them to logical px.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';
import 'package:mbg_community/features/supervisor/supervisor_tool_article_screen.dart';
// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 306;

  // Bottom gap (left/right/top padding comes from MbgAppHeader)
  static double screenBottom = 24;

  // Hero → shared MbgHeroBanner (height/radius/overlay wahan fixed hain)
  static double outer = 0; // extra padding (screen padding is above)

  // Cards
  static double cardH = 66;
  static double cardGap = 10;
  static double cardRadius = 10;
  static double imgInset = 2;
  static double imgW = 92;
  static double imgRadius = 8;
  static double imgToDivider = 11;
  static double dividerH = 38;
  static double dividerToText = 11;
  static double cardTitle = 12.4;
  static double titleToText = 3;
  static double cardText = 7.8;
  static double chevronCircle = 19;
  static double chevronIcon = 12;
  static double chevronRight = 8;
}

// Images — put in assets/images/supervisor/ (folder listed in pubspec.yaml).
class _Img {
  static const String hero = 'assets/images/supervisor/hero.jpg';
  static const String coaching = 'assets/images/supervisor/staff_coaching.jpg';
  static const String templates =
      'assets/images/supervisor/clinical_supervision.jpg';
  static const String qa = 'assets/images/supervisor/qa_review.jpg';
  static const String audit = 'assets/images/supervisor/audit_readiness.jpg';
  static const String docReview =
      'assets/images/supervisor/documentation_review.jpg';
  static const String corrective =
      'assets/images/supervisor/corrective_action.jpg';
}

TextStyle _sans(
    double size, {
      FontWeight w = FontWeight.w400,
      Color? c,
      double h = 1.25,
    }) => AppTypography.style(fontSize: size, fontWeight: w, color: c, height: h);

TextStyle _serifBold(double size, {Color? c, double h = 1.05}) =>
    AppTypography.style(
      fontSize: size,
      fontWeight: FontWeight.w700, // 800 / 900 aur bhi bold
      color: c,
      height: h,
    );
// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

class _Tool {
  _Tool(this.image, this.title, this.text);

  final String image;
  final String title;
  final String text;
}

final List<_Tool> _tools = <_Tool>[
  _Tool(
    _Img.templates,
    'Clinical Supervision Templates',
    'Ready-to-use templates for effective, consistent supervision.',
  ),
  _Tool(
    _Img.docReview,
    'Documentation Review Checklists',
    'Checklists to review documentation and give clear feedback.',
  ),
  _Tool(
    _Img.coaching,
    'Performance Coaching Guides',
    'Practical guides to coach staff and strengthen performance.',
  ),
  _Tool(
    _Img.qa,
    'Case Consultation Discussion Guides',
    'Structured prompts to guide case consultation conversations.',
  ),
  _Tool(
    _Img.coaching,
    'Trauma-Informed Supervision Resources',
    'Resources to supervise with a trauma-informed approach.',
  ),
  _Tool(
    _Img.templates,
    'Staff Development & Onboarding Tools',
    'Tools to onboard new staff and support ongoing growth.',
  ),
  _Tool(
    _Img.audit,
    'Quality Assurance & Audit Readiness Checklists',
    'Step-by-step checklists to stay compliant and audit-ready.',
  ),
  _Tool(
    _Img.corrective,
    'Difficult Conversation & Corrective Feedback Guides',
    'Guidance for handling hard conversations and giving feedback.',
  ),
  _Tool(
    _Img.docReview,
    'Sample Supervision Agendas & Forms',
    'Sample agendas and forms to plan and document supervision.',
  ),
];

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class SupervisorToolsScreen extends StatelessWidget {
  const SupervisorToolsScreen({super.key});

  // TODO: wire these to AppRouter.
  void _open(BuildContext context, String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(name.replaceAll('\n', ' '))));
  }

  void _openTool(BuildContext context, _Tool tool) {
    final article = SupervisorArticles.byTitle(tool.title);
    if (article == null) {
      _open(context, tool.title);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SupervisorToolArticleScreen(article: article),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.45).toDouble();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: ClampingScrollPhysics(),
            // Same page padding as every other screen, so the shared
            // header sits in exactly the same place.
            padding: MbgAppHeader.pagePadding(
              context,
              bottom: _Ref.screenBottom,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MbgAppHeader(
                  title: 'Supervisor Tools',
                  onBell: () => _open(context, 'Notifications'),
                  onProfile: () => _open(context, 'Profile'),
                ),
                SizedBox(height: 14 * MbgAppHeader.scale(context)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: _Ref.outer * u),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ---------- HERO (shared banner) ----------
                      MbgHeroBanner(
                        image: _Img.hero,
                        title: 'Supervisor\nTools',
                        titleMaxLines: 2,
                        description:
                        'Ready-to-use resources that support staff development, '
                            'clinical oversight, and quality improvement.',
                      ),
                      // Banner ke baad same gap jo baaki screens par hai.
                      SizedBox(height: 16 * MbgHeroBanner.scale(context)),
                      for (var i = 0; i < _tools.length; i++) ...[
                        if (i > 0) SizedBox(height: _Ref.cardGap * u),
                        _ToolCard(
                          u: u,
                          data: _tools[i],
                          onTap: () => _openTool(context, _tools[i]),
                        ),
                      ],
                    ],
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

// Hero → shared MbgHeroBanner (lib/widgets/mbg_hero_banner.dart)

// ---------------------------------------------------------------------------
// Tool card
// ---------------------------------------------------------------------------

class _ToolCard extends StatelessWidget {
  const _ToolCard({required this.u, required this.data, required this.onTap});

  final double u;
  final _Tool data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    final inset = _Ref.imgInset * u;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 6 * u,
            offset: Offset(0, 2 * u),
          ),
        ],
      ),
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(color: AppColors.borderLight, width: 0.9),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: _Ref.cardH * u,
            child: Row(
              children: [
                Padding(
                  padding: EdgeInsets.all(inset),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(_Ref.imgRadius * u),
                    child: SizedBox(
                      width: _Ref.imgW * u,
                      height: _Ref.cardH * u - inset * 2,
                      child: _Photo(asset: data.image),
                    ),
                  ),
                ),
                SizedBox(width: _Ref.imgToDivider * u - inset),
                Container(
                  width: 1.4 * u,
                  height: _Ref.dividerH * u,
                  color: AppColors.primary,
                ),
                SizedBox(width: _Ref.dividerToText * u),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Same fixed size for every title — long ones wrap, never shrink
                      Text(
                        data.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: _Ref.cardTitle * u,
                          color: AppColors.textPrimary,
                          fontWeight:  FontWeight.w800,
                          height: 1.08,
                        ),
                      ),
                      SizedBox(height: _Ref.titleToText * u),
                      Text(
                        data.text,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: _sans(
                          _Ref.cardText * u,
                          w: FontWeight.w500,
                          c: AppColors.textPrimary,
                          h: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 4 * u),
                Container(
                  width: _Ref.chevronCircle * u,
                  height: _Ref.chevronCircle * u,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.white,
                    size: _Ref.chevronIcon * u,
                  ),
                ),
                SizedBox(width: _Ref.chevronRight * u),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Photo with placeholder
// ---------------------------------------------------------------------------

class _Photo extends StatelessWidget {
  const _Photo({required this.asset, this.alignment = Alignment.center});

  final String asset;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      fit: BoxFit.cover,
      alignment: alignment,
      errorBuilder: (_, __, ___) => Container(
        color: AppColors.primary,
        alignment: Alignment.center,
        child: Icon(
          Icons.image_outlined,
          color: AppColors.white.withOpacity(0.5),
          size: 22,
        ),
      ),
    );
  }
}