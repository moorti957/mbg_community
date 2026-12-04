// lib/features/case_study/practice_situations_screen.dart
//
// Practice Situations list — matches the reference design (315 x 594 px):
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Shared MbgHeroBanner (same banner as every screen)
//   • Search field + teal "Filter" pill
//   • Case cards: photo left, category tag, bold title, text,
//     doc icon | clock "x min read", mint arrow circle
//
// Fonts: Montserrat (sans text) + Playfair Display (serif titles), via
// google_fonts. pubspec.yaml:   google_fonts: ^6.2.1
//
// Spacing: the whole screen sits inside `_Ref.screenH` / `_Ref.screenTop` /
// `_Ref.screenBottom` padding, so no box touches the phone's edges.
// All font sizes are scaled by `fontScale` (+4%).
//
// Every size is a reference px measured from the screenshot. At runtime
// `u = screenWidth / 315` converts them to logical px.

import 'package:flutter/material.dart';
import 'package:mbg_community/features/ask_expert/ask_expert_form_screen.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/case_studies/screen/practice_situation_detail_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 315;

  // Bottom gap (left/right/top padding comes from MbgAppHeader)
  static double screenBottom = 24;

  // Hero → shared MbgHeroBanner (height/radius/overlay wahan fixed hain)
  static double heroPad = 0;

  // Search row
  static double searchH = 28;
  static double searchToFilter = 8;
  static double filterW = 68;
  static double searchIconLeft = 12;
  static double searchIcon = 13;
  static double searchFont = 8.8;
  static double filterFont = 9.6;
  static double filterIcon = 12;
  static double searchToCards = 14;

  // Cards
  static double cardGap = 10;
  static double cardRadius = 11;
  static double cardPad = 6;
  static double imgW = 104;
  static double imgMinH = 86;
  static double imgRadius = 8;
  static double imgToContent = 11;
  static double tagH = 13;
  static double tagHPad = 5;
  static double tagFont = 7;
  static double tagToTitle = 4;
  static double cardTitle = 11.2;
  static double titleToText = 3;
  static double cardText = 10.8;
  static double textToMeta = 6;
  static double cardTexts = 11.8;
  static double metaIcon = 10.5;
  static double metaFont = 7.6;
  static double arrowCircle = 20;
  static double arrowIcon = 13;
}

// Images — put these files in assets/images/practice/ and add the folder
// to pubspec.yaml. Until they exist a soft placeholder is shown.
class _Img {
  static const String hero = 'assets/images/practice/hero.jpg';
  static const String anxiety = 'assets/images/practice/anxiety.jpg';
  static const String youth = 'assets/images/practice/youth.jpg';
  static const String deescalation = 'assets/images/practice/deescalation.jpg';
  static const String treatment = 'assets/images/practice/treatment_plan.jpg';
}

// ---------------------------------------------------------------------------
// Data
// ---------------------------------------------------------------------------

class _Case {
  _Case({
    required this.image,
    required this.tag,
    required this.title,
    required this.text,
    required this.minutes,
  });

  final String image;
  final String tag;
  final String title;
  final String text;
  final int minutes;
}

final List<_Case> _cases = <_Case>[
  _Case(
    image: _Img.anxiety,
    tag: 'Clinical Practice',
    title: 'Managing Anxiety in\nAdult Clients',
    text:
    'A real-world example on assessment,\n'
        'intervention, and best measurable outcomes\nfor anxiety.',
    minutes: 12,
  ),
  _Case(
    image: _Img.youth,
    tag: 'Adolescent Care',
    title: 'Supporting Youth with\nBehavioral Challenges',
    text:
    'A real-world example of a multi-disciplinary\n'
        'approach to improve behavior and engagement.',
    minutes: 15,
  ),
  _Case(
    image: _Img.deescalation,
    tag: 'Risk Management',
    title: 'De-escalation and\nCrisis Prevention',
    text:
    'How proactive strategies reduced risk and\n'
        'improved client safety.',
    minutes: 10,
  ),
  _Case(
    image: _Img.treatment,
    tag: 'Treatment Planning',
    title: 'Building an Effective\nTreatment Plan',
    text:
    'A real-world example on creating, implementing,\n'
        'and monitoring an individualized treatment plan.',
    minutes: 14,
  ),
];

TextStyle _sans(
    double size, {
      FontWeight w = FontWeight.w400,
      Color? c,
      double h = 1.25,
    }) => AppTypography.style(fontSize: size, fontWeight: w, color: c, height: h);

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class PracticeSituationsScreen extends StatefulWidget {
  final String categoryTitle;

  const PracticeSituationsScreen({super.key, required this.categoryTitle});

  @override
  State<PracticeSituationsScreen> createState() =>
      _PracticeSituationsScreenState();
}

class _PracticeSituationsScreenState extends State<PracticeSituationsScreen> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<_Case> get _visible {
    if (_query.isEmpty) return _cases;
    final q = _query.toLowerCase();
    return _cases
        .where(
          (c) =>
      c.title.toLowerCase().contains(q) ||
          c.tag.toLowerCase().contains(q) ||
          c.text.toLowerCase().contains(q),
    )
        .toList();
  }

  // TODO: wire these to AppRouter.
  void _open(String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(name.replaceAll('\n', ' '))));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.45).toDouble();
    final items = _visible;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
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
                    title: '',
                    onBell: () => _open('Notifications'),
                    onProfile: () => _open('Profile'),
                  ),
                  SizedBox(height: 14 * MbgAppHeader.scale(context)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: _Ref.heroPad * u),
                    // ---------- HERO (shared banner) ----------
                    child: MbgHeroBanner(
                      image: _Img.hero,
                      title: widget.categoryTitle,
                      description:
                      'Real-world examples, insights, and best practices '
                          'from behavioral health scenarios.',
                    ),
                  ),
                  // Banner ke baad same gap jo baaki screens par hai.
                  SizedBox(height: 16 * MbgHeroBanner.scale(context)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: _Ref.heroPad * u),
                    child: Row(
                      children: [
                        Expanded(
                          child: _SearchField(
                            u: u,
                            controller: _search,
                            onChanged: (v) => setState(() => _query = v.trim()),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: _Ref.searchToCards * u),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: _Ref.heroPad * u),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < items.length; i++) ...[
                          if (i > 0) SizedBox(height: _Ref.cardGap * u),
                          _CaseCard(
                            u: u,
                            data: items[i],
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    PracticeSituationDetailScreen(
                                      title: items[i].title.replaceAll(
                                        '\n',
                                        ' ',
                                      ),
                                    ),
                              ),
                            ),
                          ),
                        ],
                        if (items.isEmpty)
                          Padding(
                            padding: EdgeInsets.only(top: 30 * u),
                            child: Text(
                              'No practice situations found.',
                              textAlign: TextAlign.center,
                              style: _sans(10 * u, c: AppColors.primary),
                            ),
                          ),
                      ],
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

// Hero → shared MbgHeroBanner (lib/widgets/mbg_hero_banner.dart)

// ---------------------------------------------------------------------------
// Search + filter
// ---------------------------------------------------------------------------

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.u,
    required this.controller,
    required this.onChanged,
  });

  final double u;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final h = _Ref.searchH * u;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(h),
      borderSide: BorderSide(color: AppColors.primary, width: 1),
    );
    return SizedBox(
      height: h,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        textAlignVertical: TextAlignVertical.center,
        cursorColor: AppColors.primary,
        style: _sans(_Ref.searchFont * u, c: AppColors.primary, h: 1.2),
        decoration: InputDecoration(
          isCollapsed: true,
          filled: true,
          fillColor: AppColors.white,
          hintText: 'Search practice situations...',
          hintStyle: TextStyle(
            fontSize:  _Ref.searchFont * u,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
            height: 1.2,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 4 * u,
            vertical: (h - _Ref.searchFont * u * 1.2) / 2,
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.only(
              left: _Ref.searchIconLeft * u,
              right: 8 * u,
            ),
            child: Icon(
              Icons.search_rounded,
              color: AppColors.primary,
              size: _Ref.searchIcon * u,
            ),
          ),
          prefixIconConstraints: BoxConstraints(minHeight: h),
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: BorderSide(color: AppColors.primary, width: 1),
          ),
          border: border,
        ),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({required this.u, required this.onTap});

  final double u;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final h = _Ref.searchH * u;
    return Material(
      color: AppColors.primary,
      shape: StadiumBorder(),
      child: InkWell(
        customBorder: StadiumBorder(),
        onTap: onTap,
        child: SizedBox(
          width: _Ref.filterW * u,
          height: h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.filter_alt_outlined,
                color: AppColors.surface,
                size: _Ref.filterIcon * u,
              ),
              SizedBox(width: 4 * u),
              Text(
                'Filter',
                style: _sans(
                  _Ref.filterFont * u,
                  w: FontWeight.w700,
                  c: AppColors.surface,
                  h: 1.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Case card
// ---------------------------------------------------------------------------

class _CaseCard extends StatelessWidget {
  const _CaseCard({required this.u, required this.data, required this.onTap});

  final double u;
  final _Case data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    final pad = _Ref.cardPad * u;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 8 * u,
            offset: Offset(0, 2 * u),
          ),
        ],
      ),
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
            padding: EdgeInsets.all(pad),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(minHeight: _Ref.imgMinH * u),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(_Ref.imgRadius * u),
                      child: SizedBox(
                        width: _Ref.imgW * u,
                        child: _Photo(asset: data.image),
                      ),
                    ),
                  ),
                  SizedBox(width: _Ref.imgToContent * u),
                  Expanded(
                    child: _CardContent(u: u, data: data),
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

class _CardContent extends StatelessWidget {
  const _CardContent({required this.u, required this.data});

  final double u;
  final _Case data;

  // Font sizes yahin se control karo (real rendered size, koi shrinking nahi).
  static final double _titleSize = 12.5;
  static final double _textSize = 9.5;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category tag
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            height: _Ref.tagH * u,
            padding: EdgeInsets.symmetric(horizontal: _Ref.tagHPad * u),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(_Ref.tagH * u),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  data.tag,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize:  _Ref.tagFont * u,
                    fontWeight: FontWeight.w700,
                    color: AppColors.white,
                    height: 1.0,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: _Ref.tagToTitle * u),

        // Title — wraps to 2 lines, no FittedBox shrinking
        Text(
          data.title.replaceAll('\n', ' '),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: _sans(
            _titleSize * u,
            w: FontWeight.w700,
            c: AppColors.primary,
            h: 1.2,
          ),
        ),
        SizedBox(height: _Ref.titleToText * u),

        // Description — wraps to 3 lines
        Text(
          data.text.replaceAll('\n', ' '),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: _sans(
            _textSize * u,
            w: FontWeight.w500,
            c: AppColors.textPrimary,
            h: 1.4,
          ),
        ),
        SizedBox(height: _Ref.textToMeta * u),
        Spacer(),

        // Meta row
        Row(
          children: [
            Icon(
              Icons.article_outlined,
              color: AppColors.primary,
              size: _Ref.metaIcon * u,
            ),
            SizedBox(width: 9 * u),
            Container(width: 1, height: 9 * u, color: AppColors.primary),
            SizedBox(width: 9 * u),
            Icon(
              Icons.access_time_rounded,
              color: AppColors.primary,
              size: _Ref.metaIcon * u,
            ),
            SizedBox(width: 4 * u),
            Text(
              '${data.minutes} min read',
              style: _sans(
                _Ref.metaFont * u,
                w: FontWeight.w600,
                c: AppColors.primary,
                h: 1.0,
              ),
            ),
            Spacer(),
            Container(
              width: _Ref.arrowCircle * u,
              height: _Ref.arrowCircle * u,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.white,
                size: _Ref.arrowIcon * u,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Photo with placeholder
// ---------------------------------------------------------------------------

class _Photo extends StatelessWidget {
  const _Photo({
    required this.asset,
    this.alignment = Alignment.center,
    this.placeholder = AppColors.primary,
  });

  final String asset;
  final Alignment alignment;
  final Color placeholder;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      fit: BoxFit.cover,
      alignment: alignment,
      errorBuilder: (_, __, ___) => Container(
        color: placeholder,
        alignment: Alignment.center,
        child: Icon(
          Icons.image_outlined,
          color: AppColors.primary.withOpacity(0.5),
          size: 24,
        ),
      ),
    );
  }
}