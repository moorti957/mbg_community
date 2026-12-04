import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/navigation/app_router.dart';

// ============================================================
// RESOURCE HUB DESIGN TOKENS
// ============================================================

class RH {
  RH._();

  static const Color textPrimary = AppColors.textPrimary;
  static Color eyebrowBg = AppColors.primary;
  static Color background = AppColors.surface;
  static Color mint = AppColors.primary;

  // Pastel accents (same family as Profile screen icon tiles)
  static Color accentTeal = AppColors.primaryGreen;
  static Color accentAmber = AppColors.primary;
  static Color accentPurple = AppColors.primary;
  static Color accentBlue = AppColors.primary;
  static Color accentOrange = AppColors.primary;
  static Color accentPink = AppColors.primary;

  static Color get border => AppColors.loginInputBorder.withOpacity(0.3);
  static Color get secondary => AppColors.mediumGray;

  /// Headings — Marcellus
  static TextStyle heading(double size, {Color color = textPrimary}) {
    return AppTypography.style(
      fontSize: size,
      color: color,
      fontWeight: FontWeight.w400,
      height: 1.25,
    );
  }

  /// Body — Inter Tight
  static TextStyle body(
    double size, {
    Color color = textPrimary,
    FontWeight weight = FontWeight.w400,
    double height = 1.45,
    double letterSpacing = 0,
  }) {
    return AppTypography.style(
      fontSize: size,
      color: color,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static List<BoxShadow> get softShadow => [
    BoxShadow(
      color: AppColors.textPrimary.withOpacity(0.04),
      blurRadius: 14.0,
      offset: Offset(0, 4),
    ),
  ];
}

// ============================================================
// SCAFFOLD WITH PREMIUM HEADER
// ============================================================

class RHScaffold extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget body;

  /// Hub uses AppRouter.goBack; sub-screens pushed with Navigator pop.
  final bool useAppRouterBack;

  const RHScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.body,
    this.useAppRouterBack = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: RH.background,
        body: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
                child: Row(
                  children: [
                    RHBackButton(
                      onTap: () {
                        if (useAppRouterBack) {
                          AppRouter.goBack(context);
                        } else {
                          Navigator.of(context).maybePop();
                        }
                      },
                    ),
                    SizedBox(width: 12.0),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            title,
                            style: RH.heading(26.0),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 2.0),
                          Text(
                            subtitle,
                            style: RH.body(13.0, color: RH.secondary),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }
}

class RHBackButton extends StatelessWidget {
  final VoidCallback onTap;
  const RHBackButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: CircleBorder(side: BorderSide(color: RH.border)),
      child: InkWell(
        customBorder: CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 40.0,
          height: 40.0,
          child: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: RH.textPrimary,
            size: 17.0,
          ),
        ),
      ),
    );
  }
}

// ============================================================
// SMALL BUILDING BLOCKS
// ============================================================

class RHEyebrow extends StatelessWidget {
  final String text;
  const RHEyebrow(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      decoration: BoxDecoration(
        color: RH.eyebrowBg,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: AppColors.primaryGreen.withOpacity(0.15)),
      ),
      child: Text(
        text.toUpperCase(),
        style: RH.body(
          10.5,
          color: AppColors.primaryGreen,
          weight: FontWeight.w600,
          letterSpacing: 0.8,
          height: 1.2,
        ),
      ),
    );
  }
}

class RHIconTile extends StatelessWidget {
  final IconData icon;
  final Color accent;
  final double size;

  const RHIconTile({
    super.key,
    required this.icon,
    required this.accent,
    this.size = 48.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: accent.withOpacity(0.12),
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Icon(icon, color: accent, size: size * 0.48),
    );
  }
}

/// Soft decorative circles used on mint hero cards.
class RHDecorCircles extends StatelessWidget {
  const RHDecorCircles({super.key});

  @override
  Widget build(BuildContext context) {
    Widget circle(double s, double o) => Container(
      width: s,
      height: s,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primaryGreen.withOpacity(o),
      ),
    );
    return Stack(
      children: [
        Positioned(right: -50.0, top: -40.0, child: circle(150.0, 0.06)),
        Positioned(right: -20.0, bottom: -60.0, child: circle(130.0, 0.08)),
      ],
    );
  }
}

/// Mint hero card with eyebrow, title and description.
class RHHeroCard extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String description;
  final IconData icon;

  const RHHeroCard({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18.0),
      child: Container(
        decoration: BoxDecoration(
          color: RH.mint,
          borderRadius: BorderRadius.circular(18.0),
          border: Border.all(color: AppColors.primaryGreen.withOpacity(0.12)),
        ),
        child: Stack(
          children: [
            Positioned.fill(child: RHDecorCircles()),
            Padding(
              padding: EdgeInsets.all(18.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RHEyebrow(eyebrow),
                        SizedBox(height: 12.0),
                        Text(title, style: RH.heading(21.0)),
                        SizedBox(height: 8.0),
                        Text(
                          description,
                          style: RH.body(13.5, color: RH.secondary),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 12.0),
                  Container(
                    width: 52.0,
                    height: 52.0,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16.0),
                      boxShadow: RH.softShadow,
                    ),
                    child: Icon(
                      icon,
                      color: AppColors.primaryGreen,
                      size: 26.0,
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
}

/// White rounded card with soft shadow + optional tap.
class RHCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  const RHCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16.0),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: RH.border),
        boxShadow: RH.softShadow,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.0),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.0),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

// ============================================================
// SHARED INFO-SCREEN LAYOUT
// ============================================================

class InfoSection {
  final IconData icon;
  final Color accent;
  final String title;
  final String body;

  InfoSection({
    required this.icon,
    required this.accent,
    required this.title,
    required this.body,
  });
}

class RHInfoBody extends StatelessWidget {
  final String heroEyebrow;
  final String heroTitle;
  final String heroDescription;
  final IconData heroIcon;
  final String sectionsLabel;
  final List<InfoSection> sections;
  final String closingNote;

  const RHInfoBody({
    super.key,
    required this.heroEyebrow,
    required this.heroTitle,
    required this.heroDescription,
    required this.heroIcon,
    required this.sectionsLabel,
    required this.sections,
    required this.closingNote,
  });

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return ListView(
      padding: EdgeInsets.fromLTRB(16.0, 0, 16.0, 24.0 + bottomInset),
      children: [
        RHHeroCard(
          eyebrow: heroEyebrow,
          title: heroTitle,
          description: heroDescription,
          icon: heroIcon,
        ),
        SizedBox(height: 22.0),
        Padding(
          padding: EdgeInsets.only(left: 2.0, bottom: 10.0),
          child: Text(sectionsLabel, style: RH.heading(18.0)),
        ),
        for (var i = 0; i < sections.length; i++) ...[
          if (i > 0) SizedBox(height: 12.0),
          RHCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RHIconTile(
                  icon: sections[i].icon,
                  accent: sections[i].accent,
                  size: 44.0,
                ),
                SizedBox(width: 14.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(sections[i].title, style: RH.heading(16.0)),
                      SizedBox(height: 4.0),
                      Text(
                        sections[i].body,
                        style: RH.body(13.0, color: RH.secondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
        SizedBox(height: 20.0),
        Container(
          padding: EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: RH.eyebrowBg,
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(color: AppColors.primaryGreen.withOpacity(0.15)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.favorite_outline_rounded,
                color: AppColors.primaryGreen,
                size: 20.0,
              ),
              SizedBox(width: 10.0),
              Expanded(
                child: Text(
                  closingNote,
                  style: RH.body(13.0, color: RH.textPrimary),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
