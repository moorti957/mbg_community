// lib/features/resources/resources_screen.dart
//
// Resources / Home screen — pixel-matched to the reference screenshot
// (691 px wide). Every size below is a screenshot pixel; at runtime
// `u = screenWidth / 691` converts it to logical px so the layout looks
// identical on every phone.
//
// Layout (top → bottom):
//   • Header: logo (left) + bell & profile circle buttons (right)
//   • 2 x 2 service cards (photo, teal icon + title, description,
//     "Learn More" pill with arrow)
//   • "Upcoming Training" teal banner with curved photo on the right
//   • "My Activity" header (teal bar + "See All") and the activity rows
//
// No bottom navigation bar is built here (it comes from the parent shell).
//
// Images: assets/images/... (same paths as before). A soft placeholder is
// shown until the files exist.

import 'package:flutter/material.dart';
import 'package:mbg_community/features/ask_expert/my_consultations_screen.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/main_navigation.dart';
import 'package:mbg_community/features/ask_expert/ask_expert_form_screen.dart';
import 'package:mbg_community/features/field_notes/my_saved_resources_screen.dart';
import 'package:mbg_community/features/notifications/notifications_screen.dart';
import 'package:mbg_community/features/social_worker/social_worker_screen.dart';
import 'package:mbg_community/features/training/my_training_screen.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 691;

  // Screen padding
  static double screenH = 28;
  static double screenTop = 14;
  static double screenBottom = 40;

  // Header
  static double logoLeft = 12;
  static double logoW = 210;
  static double logoH = 105;
  static double circle = 72;
  static double circleIcon = 34;
  static double circleGap = 17;
  static double headerToCards = 40;

  // Cards
  static double cardGap = 19;
  static double rowGap = 27;
  static double cardH = 396;
  static double cardImgH = 176;
  static double cardRadius = 28;
  static double cardPadL = 22;
  static double cardPadT = 12;
  static double cardPadR = 23;
  static double cardPadB = 15;
  static double iconCircle = 52;
  static double iconGlyph = 27;
  static double iconToTitle = 16;
  static double cardTitle = 24;
  static double titleToDesc = 14;
  static double descLeft = 8;
  static double cardDesc = 20;
  static double cardDescHeight = 1.28;
  static double btnH = 42;
  static double btnArrowCircle = 38;
  static double btnFont = 18;

  // Banner
  static double cardsToBanner = 34;
  static double bannerH = 180;
  static double bannerRadius = 28;
  static double bannerImgW = 233;
  static double bannerLeftPad = 32;
  static double bannerIconBox = 60;
  static double bannerIconGlyph = 38;
  static double bannerIconToDivider = 30;
  static double bannerDividerH = 88;
  static double bannerDividerToText = 25;
  static double bannerLabel = 16;
  static double bannerTitle = 22;
  static double bannerBtnH = 42;
  static double bannerBtnFont = 18;

  // My Activity
  static double bannerToActivity = 36;
  static double activityBarW = 6;
  static double activityBarH = 28;
  static double activityTitle = 28;
  static double activitySeeAll = 20;
  static double activityToList = 20;
  static double rowH = 74;
  static double rowSpacing = 14;
  static double rowRadius = 20;
  static double rowIconLeft = 26;
  static double rowIcon = 32;
  static double rowTextLeft = 20;
  static double rowFont = 21;
  static double rowChevron = 30;
}

class _Img {
  static const String logo = 'assets/images/logo.png';
  static const String resources = 'assets/images/resources.jpg';
  static const String consultation = 'assets/images/consultation.jpg';
  static const String training = 'assets/images/training.jpg';
  static const String expert = 'assets/images/expert_support.jpg';
  static const String upcoming = 'assets/images/upcoming_training.jpg';
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  // Resources / Consultation / Training / Profile khud bottom-bar tabs ki
  // root screens hain. Inhe Home ke Navigator mein push karne se duplicate
  // instance banta tha (bottom bar par "Home" highlighted rehta tha,
  // aur Consultation bina back button ke Home stack mein phans jaata tha).
  // Ab ye seedha apne tab par switch karte hain.
  void _goToTab(BuildContext context, int tab) {
    MainNavigation.switchTo(context, tab);
  }

  // TODO: wire these to AppRouter.
  void _open(BuildContext context, String name) {
    if (name == 'Resources') {
      _goToTab(context, MainNavigation.resourcesTab);
      return;
    }
    if (name == 'Consultation') {
      _goToTab(context, MainNavigation.consultationTab);
      return;
    }
    if (name == 'Training and CEUs') {
      _goToTab(context, MainNavigation.trainingTab);
      return;
    }
    if (name == 'Expert Support') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => AskExpertFormScreen()),
      );
      return;
    }

    if (name == 'My Trainings') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MyConsultationsScreen()),
      );
      return;
    }

    if (name == 'My Saved Resources') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MySavedResourcesScreen()),
      );
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(name)));
  }

  void _openTraining(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => SocialWorkerScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = width / _Ref.width;
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: Stack(
          children: [
            // Soft mint wave behind the header.
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 360 * u,
              child: CustomPaint(painter: _WavePainter(u: u)),
            ),
            SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                physics: ClampingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  _Ref.screenH * u,
                  _Ref.screenTop * u,
                  _Ref.screenH * u,
                  bottomInset + _Ref.screenBottom * u,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Header(
                      onSearch: () { },
                      u: u,
                      onBell: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NotificationsScreen(),
                          ),
                        );
                      },
                      onProfile: () =>
                          _goToTab(context, MainNavigation.moreTab),
                    ),
                    SizedBox(height: _Ref.headerToCards * u),
                    _CardRow(
                      u: u,
                      left: _ServiceCardData(
                        image: _Img.resources,
                        icon: Icons.handyman_rounded,
                        title: 'Resources',
                        description:
                        'Access practical tools,\n'
                            'guides, templates, and\n'
                            'checklists for daily work.',
                        onTap: () => _open(context, 'Resources'),
                      ),
                      right: _ServiceCardData(
                        image: _Img.consultation,
                        icon: Icons.forum_outlined,
                        title: 'Consultation',
                        description:
                        'Get professional guidance\n'
                            'on clinical questions\nand scenarios.',
                        onTap: () => _open(context, 'Consultation'),
                      ),
                    ),
                    SizedBox(height: _Ref.rowGap * u),
                    _CardRow(
                      u: u,
                      left: _ServiceCardData(
                        image: _Img.training,
                        icon: Icons.groups_rounded,
                        title: 'Training and CEUs',
                        description:
                        'Build your skills and earn\n'
                            'continuing education\nunits (CEUs).',
                        onTap: () => _open(context, 'Training and CEUs'),
                      ),
                      right: _ServiceCardData(
                        image: _Img.expert,
                        icon: Icons.star_rounded,
                        title: 'Expert Support',
                        description:
                        'Connect with experienced\n'
                            'professionals for targeted\n'
                            'insights and guidance.',
                        onTap: () => _open(context, 'Expert Support'),
                      ),
                    ),
                    SizedBox(height: _Ref.cardsToBanner * u),
                    _UpcomingBanner(
                      u: u,
                      onViewSchedule: () => _open(context, 'Schedule'),
                    ),
                    SizedBox(height: _Ref.bannerToActivity * u),
                    _ActivityHeader(
                      u: u,
                      onSeeAll: () => _open(context, 'See All'),
                    ),
                    SizedBox(height: _Ref.activityToList * u),
                    _ActivityRow(
                      u: u,
                      icon: Icons.play_circle_outline_rounded,
                      label: 'Recent Consultations',
                      onTap: () => _open(context, 'My Trainings'),
                    ),

                    SizedBox(height: _Ref.rowSpacing * u),
                    _ActivityRow(
                      u: u,
                      icon: Icons.bookmark_border_rounded,
                      label: 'Saved Resources',
                      onTap: () => _open(context, 'My Saved Resources'),
                    ),

                    SizedBox(height: _Ref.rowSpacing * u),
                    _ActivityRow(
                      u: u,
                      icon: Icons.groups_rounded,
                      label: 'Are You a Social Worker?',
                      onTap: () => _openTraining(context),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Background wave
// ---------------------------------------------------------------------------

class _WavePainter extends CustomPainter {
  _WavePainter({required this.u});

  final double u;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final path = Path()
      ..moveTo(0, 215 * u)
      ..cubicTo(w * 0.30, 250 * u, w * 0.70, 150 * u, w, 195 * u)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [AppColors.wave, AppColors.wave],
      ).createShader(Rect.fromLTWH(0, 150 * u, w, h - 150 * u));
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WavePainter old) => old.u != u;
}

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------


class _Header extends StatelessWidget {
  const _Header({
    required this.u,
    required this.onSearch,
    required this.onBell,
    required this.onProfile,
  });

  final double u;
  final VoidCallback onSearch;
  final VoidCallback onBell;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(width: _Ref.logoLeft * u),
        SizedBox(
          width: _Ref.logoW * u,
          height: _Ref.logoH * u,
          child: Image.asset(
            _Img.logo,
            fit: BoxFit.contain,
            alignment: Alignment.centerLeft,
            errorBuilder: (_, __, ___) => _LogoFallback(u: u),
          ),
        ),
        Spacer(),
        _CircleButton(
          u: u,
          icon: Icons.search_rounded,
          onTap: onSearch,
        ),
        SizedBox(width: _Ref.circleGap * u),
        _CircleButton(
          u: u,
          icon: Icons.notifications_none_rounded,
          onTap: onBell,
        ),
        SizedBox(width: _Ref.circleGap * u),
        _CircleButton(
          u: u,
          icon: Icons.person_outline_rounded,
          onTap: onProfile,
        ),
      ],
    );
  }
}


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
    final size = _Ref.circle * u;
    return Material(
      color: AppColors.iconBackground,
      shape: CircleBorder(),
      child: InkWell(
        customBorder: CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(
            icon,
            color: AppColors.primary,
            size: _Ref.circleIcon * u,
          ),
        ),
      ),
    );
  }
}

class _LogoFallback extends StatelessWidget {
  const _LogoFallback({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.spa_outlined, color: AppColors.primary, size: 60 * u),
          SizedBox(width: 6 * u),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'MILLS\nBERRY\nGILES PLLC',
                style: AppTypography.style(
                  fontSize: 22 * u,
                  height: 0.95,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                'Behavioral Health Consulting',
                style: AppTypography.style(
                  fontSize: 9 * u,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Service cards
// ---------------------------------------------------------------------------

class _ServiceCardData {
  _ServiceCardData({
    required this.image,
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final String image;
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;
}

class _CardRow extends StatelessWidget {
  const _CardRow({required this.u, required this.left, required this.right});

  final double u;
  final _ServiceCardData left;
  final _ServiceCardData right;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _Ref.cardH * u,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _ServiceCard(u: u, data: left),
          ),
          SizedBox(width: _Ref.cardGap * u),
          Expanded(
            child: _ServiceCard(u: u, data: right),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.u, required this.data});

  final double u;
  final _ServiceCardData data;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.cardRadius * u);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: radius,
        border: Border.all(color: AppColors.borderLight, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.10),
            blurRadius: 24 * u,
            offset: Offset(0, 8 * u),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Material(
          color: AppColors.surface,
          child: InkWell(
            onTap: data.onTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: _Ref.cardImgH * u,
                  child: _Photo(asset: data.image),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      _Ref.cardPadL * u,
                      _Ref.cardPadT * u,
                      _Ref.cardPadR * u,
                      _Ref.cardPadB * u,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Icon circle + title
                        Row(
                          children: [
                            Container(
                              width: _Ref.iconCircle * u,
                              height: _Ref.iconCircle * u,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                data.icon,
                                color: AppColors.surface,
                                size: _Ref.iconGlyph * u,
                              ),
                            ),
                            SizedBox(width: _Ref.iconToTitle * u),
                            Expanded(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    data.title,
                                    maxLines: 1,
                                    softWrap: false,
                                    style: AppTypography.style(
                                      fontSize: _Ref.cardTitle * u,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.textPrimary,
                                      height: 1.15,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: _Ref.titleToDesc * u),

                        // Description
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(left: _Ref.descLeft * u),
                            child: Align(
                              alignment: Alignment.topLeft,
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                alignment: Alignment.topLeft,
                                child: Text(
                                  data.description,
                                  maxLines: 3,
                                  softWrap: false,
                                  style: AppTypography.style(
                                    fontSize: _Ref.cardDesc * u,
                                    height: _Ref.cardDescHeight,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.textBody,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // "Learn More" pill – bottom left
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: _ViewMorePill(u: u),
                        ),
                      ],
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

class _ViewMorePill extends StatelessWidget {
  const _ViewMorePill({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _Ref.btnH * u,
      decoration: ShapeDecoration(
        color: AppColors.border,
        shape: StadiumBorder(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: 10 * u),


          Text(
            'Learn More',
            style: AppTypography.style(
              fontSize: _Ref.btnFont * u,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryDark,
            ),
          ),
          SizedBox(width: 8 * u),
          Container(
            width: _Ref.btnArrowCircle * u,
            height: _Ref.btnArrowCircle * u,
            decoration: BoxDecoration(
              color: AppColors.primaryDark,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              color: AppColors.surface,
              size: 22 * u,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Upcoming Training banner
// ---------------------------------------------------------------------------

class _BannerCurve extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    return Path()
      ..moveTo(w * 0.46, 0)
      ..lineTo(w, 0)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..cubicTo(w * 0.03, h * 0.62, w * 0.52, h * 0.45, w * 0.46, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _UpcomingBanner extends StatelessWidget {
  const _UpcomingBanner({
    required this.u,
    required this.onViewSchedule,
  });

  final double u;
  final VoidCallback onViewSchedule;

  @override
  Widget build(BuildContext context) {
    final imgW = _Ref.bannerImgW * u;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16 * u),
      child: SizedBox(
        height: 168 * u,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background photo
            _Photo(
              asset: _Img.upcoming,
              alignment: Alignment(0.3, 0),
              placeholderColor: AppColors.primary,
            ),

            // Same MASTER HERO BANNER overlay
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.primary.withValues(alpha: 2.98),
                    AppColors.primary.withValues(alpha: 1.68),
                    AppColors.primary.withValues(alpha: 0.82),
                    AppColors.primary.withValues(alpha: 0.72),
                  ],
                  stops: const [0.0, 0.40, 0.72, 1.0],
                ),
              ),
            ),

            // Content - unchanged
            Row(
              children: [
                SizedBox(width: _Ref.bannerLeftPad * u),

                Container(
                  width: _Ref.bannerIconBox * u,
                  height: _Ref.bannerIconBox * u,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14 * u),
                  ),
                  child: Icon(
                    Icons.calendar_month_rounded,
                    color: AppColors.primary,
                    size: _Ref.bannerIconGlyph * u,
                  ),
                ),

                SizedBox(width: _Ref.bannerIconToDivider * u),

                Container(
                  width: 1.5 * u,
                  height: _Ref.bannerDividerH * u,
                  color: AppColors.surface.withOpacity(0.35),
                ),

                SizedBox(width: _Ref.bannerDividerToText * u),

                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'UPCOMING TRAINING',
                          maxLines: 1,
                          softWrap: false,
                          style: AppTypography.style(
                            fontSize: _Ref.bannerLabel * u,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.8 * u,
                            color: AppColors.surface,
                          ),
                        ),

                        SizedBox(height: 4 * u),

                        Text(
                          'Join upcoming live sessions\n'
                              'and grow with expert insights.',
                          maxLines: 2,
                          softWrap: false,
                          style: AppTypography.style(
                            fontSize: _Ref.bannerTitle * u,
                            fontWeight: FontWeight.w700,
                            height: 1.2,
                            color: AppColors.surface,
                          ),
                        ),

                        SizedBox(height: 10 * u),

                        Material(
                          color: AppColors.surface,
                          shape: const StadiumBorder(),
                          child: InkWell(
                            customBorder: const StadiumBorder(),
                            onTap: onViewSchedule,
                            child: Container(
                              height: _Ref.bannerBtnH * u,
                              padding: EdgeInsets.symmetric(
                                horizontal: 20 * u,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'View Schedule',
                                    style: AppTypography.style(
                                      fontSize: _Ref.bannerBtnFont * u,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),

                                  SizedBox(width: 8 * u),

                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 22 * u,
                                    color: AppColors.primaryDark,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(width: 90 * u),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// My Activity
// ---------------------------------------------------------------------------

class _ActivityHeader extends StatelessWidget {
  const _ActivityHeader({required this.u, required this.onSeeAll});

  final double u;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: _Ref.activityBarW * u,
          height: _Ref.activityBarH * u,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(3 * u),
          ),
        ),
        SizedBox(width: 16 * u),
        Text(
          'My Activity',
          style: AppTypography.style(
            fontSize: _Ref.activityTitle * u,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        Spacer(),

      ],
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({
    required this.u,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final double u;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(_Ref.rowRadius * u);
    return Material(
      color: AppColors.surfaceMint,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: SizedBox(
          height: _Ref.rowH * u,
          child: Row(
            children: [
              SizedBox(width: _Ref.rowIconLeft * u),
              Icon(icon, color: AppColors.primary, size: _Ref.rowIcon * u),
              SizedBox(width: _Ref.rowTextLeft * u),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.style(
                    fontSize: _Ref.rowFont * u,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: AppColors.primary,
                size: _Ref.rowChevron * u,
              ),
              SizedBox(width: 18 * u),
            ],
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
  const _Photo({
    required this.asset,
    this.alignment = Alignment.center,
    this.placeholderColor = AppColors.placeholder,
  });

  final String asset;
  final Alignment alignment;
  final Color placeholderColor;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      fit: BoxFit.cover,
      alignment: alignment,
      errorBuilder: (_, __, ___) => Container(
        color: placeholderColor,
        alignment: Alignment.center,
        child: Icon(
          Icons.image_outlined,
          color: AppColors.primary.withOpacity(0.6),
          size: 28,
        ),
      ),
    );
  }
}