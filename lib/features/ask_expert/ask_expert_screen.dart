// lib/features/ask_expert/ask_expert_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/features/ask_expert/ask_expert_form_screen.dart';
import 'package:mbg_community/core/navigation/main_navigation.dart';
import 'package:mbg_community/features/ask_expert/my_consultations_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';

// ============================================================
// SPACING + FONT SCALE (reference px, multiplied by `s`)
// Every box stays this far from the phone's edges.
// ============================================================
// Left/right gap + top gap come from MbgAppHeader (shared app bar).
double _pageBottom = 24; // gap below the last card
double _sectionGap = 16; // gap between sections
double fontScale = 1.04; // all text +4%



// ============================================================
// COLORS — same palette as the Home (Resources) screen
// ============================================================

// ============================================================
//   Headings: Bold 700 · Card titles: SemiBold 600 · Body: Regular 400
// ============================================================

// ============================================================
// SCREEN
// Design reference width = 318  ->  everything scales with `s`
// Layout same as every other screen: shared MbgAppHeader on top, then the
// shared MbgHeroBanner + content, all inset by MbgAppHeader.screenH.
// Text: fontScale (+4%)
// ============================================================
class AskExpertScreen extends StatelessWidget {
  /// Purane callers ke liye rakha hai (MainNavigation `false` bhejta hai).
  /// Back icon ab app bar mein hamesha dikhta hai — `_pop` dekho.
  final bool showBackButton;

  const AskExpertScreen({super.key, this.showBackButton = true});

  /// Back: agar is tab mein peeche koi screen hai to wahan, warna
  /// (Consultation tab ki root screen par) Home tab par — bilkul phone ke
  /// back button jaisa.
  void _pop(BuildContext c) {
    final nav = Navigator.of(c);
    if (nav.canPop()) {
      nav.maybePop();
      return;
    }
    MainNavigation.switchTo(c, MainNavigation.homeTab);
  }

  void _push(BuildContext c, String where) {
    // 👉 यहाँ अपने actual routes लगाएँ, जैसे:
    // Navigator.of(c).pushNamed('/question-submit');
    ScaffoldMessenger.of(c).showSnackBar(
      SnackBar(
        content: Text('Navigate → $where'),
        duration: Duration(milliseconds: 900),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.sizeOf(context).width / 318;

    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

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
              // ---------- APP BAR (shared, same as every screen) ----------
              // Screen ka naam app bar mein nahi — banner mein hai.
              Padding(
                padding: MbgAppHeader.pagePadding(
                  context,
                  bottom: 0,
                ).copyWith(bottom: 0),
                child: MbgAppHeader(
                  title: 'Ask an Expert',
                  onBack: () => _push(context, 'Ask an Expert'),
                  onBell: () => _push(context, 'Notifications'),
                  onProfile: () => _push(context, 'Profile'),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  physics: ClampingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    edge,
                    14 * hu,
                    edge,
                    MediaQuery.viewPaddingOf(context).bottom + _pageBottom * s,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ---------- HERO (shared banner) ----------
                      MbgHeroBanner(
                        image: 'assets/images/ask_expert_hero.png',
                        title: 'Professional Guidance',
                        description:
                        'Discuss challenges and receive practical guidance from experts.',
                      ),
                      SizedBox(height: _sectionGap * s),

                      // ---------- CATEGORY CARDS (2 visible, horizontal scroll) ----------
                      // Naya card add karna ho to bas is list mein ek item
                      // aur jod do – woh scroll karke dikhega.
                      _CategoryGrid(
                        s: s,
                        items: [
                          // Question
                          _CategoryItem(
                            image: 'assets/images/cat_question.png',
                            title: 'Question',
                            description:
                            'Submit a clinical or professional practice-related question.',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AskExpertFormScreen(initialTopic: 0),
                                ),
                              );
                            },
                          ),

                          // Scenario
                          _CategoryItem(
                            image: 'assets/images/cat_scenario.png',
                            title: 'Scenario',
                            description:
                            'Describe a challenging situation and request guidance.',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AskExpertFormScreen(initialTopic: 1),
                                ),
                              );
                            },
                          ),

                          // Risk Concern
                          _CategoryItem(
                            image: 'assets/images/cat_risk.png',
                            title: 'Risk Concern',
                            description:
                            'Seek professional guidance regarding a potential safety or risk-related issue.',
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AskExpertFormScreen(initialTopic: 2),
                                ),
                              );
                            },
                          ),
                        ],
                      ),

                      // ---------- RECEIVE SUPPORT ----------
                      SizedBox(height: _sectionGap * s),
                      _ReceiveSupportCard(
                        s: s,
                        onSupervisor: () => _push(context, 'Supervisor Feedback'),
                        onPeer: () => _push(context, 'Peer Consultation'),
                        onExpert: () => _push(context, 'Expert Guidance'),
                      ),

                      // ---------- MY CONSULTATIONS ----------
                      SizedBox(height: _sectionGap * s),
                      _MyConsultationsCard(
                        s: s,
                        onTrackStatus: () => _push(context, 'My Consultations'),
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

// 1. HERO BANNER → shared MbgHeroBanner (lib/widgets/mbg_hero_banner.dart)
// 1b. APP BAR    → shared MbgAppHeader  (lib/widgets/mbg_app_header.dart)

// ============================================================
// 2. CATEGORY CARDS  (2 visible + horizontal scroll, min height 180, image 85)
// ============================================================
class _CategoryItem {
  final String image;
  final String title;
  final String description;
  final VoidCallback onTap;

  _CategoryItem({
    required this.image,
    required this.title,
    required this.description,
    required this.onTap,
  });
}

/// Ek row mein exactly 2 cards dikhte hain, baaki cards ke liye
/// horizontal swipe. Saare cards sabse lambe card jitne oonche hote hain,
/// isliye description kabhi kat-ti nahi.
class _CategoryGrid extends StatelessWidget {
  final double s;
  final List<_CategoryItem> items;

  const _CategoryGrid({required this.s, required this.items});

  @override
  Widget build(BuildContext context) {
    final gap = 7 * s;

    return LayoutBuilder(
      builder: (context, box) {
        // Exactly 2 cards visible (floor => 3rd card jhaankta nahi)
        final cardW = ((box.maxWidth - gap) / 2).floorToDouble();

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: BouncingScrollPhysics(),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) SizedBox(width: gap),
                  SizedBox(
                    width: cardW,
                    child: _CategoryCard(
                      s: s,
                      image: items[i].image,
                      title: items[i].title,
                      description: items[i].description,
                      onTap: items[i].onTap,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final double s;
  final String image;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.s,
    required this.image,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(13 * s);

    return Container(
      constraints: BoxConstraints(minHeight: 180 * s),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: r,
        border: Border.all(color: AppColors.surfaceMintBorder, width: 1),
      ),
      child: ClipRRect(
        borderRadius: r,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 85 * s,
                      width: double.infinity,
                      child: Image.asset(
                        image,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            Container(color: AppColors.placeholderDark),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.fromLTRB(8 * s, 7 * s, 6 * s, 0),
                      child: Text(
                        title,
                        style: AppTypography.style(
                          size: 12.2 * s,
                          weight: FontWeight.w600,
                          height: 1.2,
                        ),
                      ),
                    ),
                    // Full description – the card grows, text is never cut.
                    // Bottom padding keeps it clear of the Learn More pill.
                    Padding(
                      padding: EdgeInsets.fromLTRB(8 * s, 4 * s, 8 * s, 34 * s),
                      child: Text(
                        description,
                        softWrap: true,
                        style: AppTypography.style(
                          size: 10 * s,
                          color: AppColors.textBody,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
                // "Learn More" pill – bottom left, arrow first
                // (same style as Home & Field Notes cards).

                Positioned(
                  left: 8 * s,
                  bottom: 8 * s,
                  child: _ViewMorePill(u: s),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}


class _ViewMorePill extends StatelessWidget {
  const _ViewMorePill({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        3 * u,
        2 * u,
        2 * u,
        2 * u,
      ),
      decoration: BoxDecoration(
        color: AppColors.border,
        borderRadius: BorderRadius.circular(30 * u),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 5 * u),
          Text(
            'Learn More',
            style: AppTypography.style(
              fontSize: 9 * u,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDark,
            ),
          ),
          SizedBox(width: 6 * u),
          Container(
            width: 17 * u,
            height: 17 * u,
            decoration: BoxDecoration(
              color: AppColors.primaryDark,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              size: 12 * u,
              color: AppColors.surface,
            ),
          ),
        ],
      ),
    );
  }
}


// ============================================================
// 3. RECEIVE SUPPORT  (min height 152 – grows with the text)
// ============================================================
class _ReceiveSupportCard extends StatelessWidget {
  final double s;
  final VoidCallback onSupervisor;
  final VoidCallback onPeer;
  final VoidCallback onExpert;

  const _ReceiveSupportCard({
    required this.s,
    required this.onSupervisor,
    required this.onPeer,
    required this.onExpert,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 152 * s),
      padding: EdgeInsets.fromLTRB(6 * s, 9 * s, 6 * s, 10 * s),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(14 * s),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: 34 * s),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 6 * s),
              child: Row(
                children: [
                  Icon(
                    Icons.groups_rounded,
                    color: AppColors.surface,
                    size: 28 * s,
                  ),
                  Container(
                    width: 1,
                    height: 28 * s,
                    margin: EdgeInsets.symmetric(horizontal: 9 * s),
                    color: AppColors.surface.withOpacity(0.55),
                  ),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Receive Support',
                          style: AppTypography.style(
                            size: 16 * s,
                            color: AppColors.surface,
                            weight: FontWeight.w700,
                            height: 1.15,
                          ),
                        ),
                        SizedBox(height: 3 * s),
                        Text(
                          'Get the right level of insight and perspective.',
                          style: AppTypography.style(
                            size: 8.8 * s,
                            color: AppColors.surface,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10 * s),
          // Tiles
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _SupportOption(
                    s: s,
                    image: 'assets/images/sup_supervisor.png',
                    label: 'Supervisor\nFeedback',
                    onTap: onSupervisor,
                  ),
                ),
                _Separator(s: s),
                Expanded(
                  child: _SupportOption(
                    s: s,
                    image: 'assets/images/sup_peer.png',
                    label: 'Peer\nConsultation',
                    onTap: onPeer,
                  ),
                ),
                _Separator(s: s),
                Expanded(
                  child: _SupportOption(
                    s: s,
                    image: 'assets/images/sup_expert.png',
                    label: 'Expert\nGuidance',
                    onTap: onExpert,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Separator extends StatelessWidget {
  final double s;
  const _Separator({required this.s});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      margin: EdgeInsets.symmetric(vertical: 3 * s),
      color: AppColors.surface.withOpacity(0.55),
    );
  }
}

class _SupportOption extends StatelessWidget {
  final double s;
  final String image;
  final String label;
  final VoidCallback onTap;

  const _SupportOption({
    required this.s,
    required this.image,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4 * s),
        child: Column(
          children: [
            Container(
              height: 54 * s,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(9 * s),
                border: Border.all(
                  color: AppColors.surface.withOpacity(0.9),
                  width: 1.5,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7.5 * s),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(color: AppColors.primary),
                ),
              ),
            ),
            SizedBox(height: 6 * s),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppTypography.style(
                size: 9.8 * s,
                color: AppColors.surface,
                weight: FontWeight.w600,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// 4. MY CONSULTATIONS  (min height 62)
// ============================================================
class _MyConsultationsCard extends StatelessWidget {
  final double s;
  final VoidCallback onTrackStatus;
  const _MyConsultationsCard({required this.s, required this.onTrackStatus});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 62 * s),
      padding: EdgeInsets.symmetric(horizontal: 9 * s, vertical: 8 * s),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(13 * s),
        border: Border.all(color: AppColors.surfaceMintBorder, width: 1),
      ),
      child: Row(
        children: [
          // Folder icon box
          Container(
            width: 40 * s,
            height: 40 * s,
            decoration: BoxDecoration(
              color: AppColors.iconBackground,
              borderRadius: BorderRadius.circular(10 * s),
            ),
            child: Icon(
              Icons.folder_outlined,
              color: AppColors.primary,
              size: 24 * s,
            ),
          ),
          // Divider
          Container(
            width: 1,
            height: 34 * s,
            margin: EdgeInsets.symmetric(horizontal: 12 * s),
            color: AppColors.textPrimary.withOpacity(0.35),
          ),
          // Text
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'My Consultations',
                  style: AppTypography.style(
                    size: 11.5 * s,
                    weight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 2 * s),
                Text(
                  'View your submitted requests and responses.',
                  style: AppTypography.style(
                    size: 9 * s,
                    color: AppColors.textBody,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 6 * s),
          // Track Status
          Material(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(30),
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyConsultationsScreen(),
                  ),
                );
              },
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 8 * s,
                  vertical: 6 * s,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'view',
                      style: AppTypography.style(
                        size: 11 * s,
                        color: AppColors.surface,
                        weight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 5 * s),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 13 * s,
                      color: AppColors.surface,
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
}