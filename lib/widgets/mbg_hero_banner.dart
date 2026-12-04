// lib/widgets/mbg_hero_banner.dart
//
// MASTER HERO BANNER — har screen ka top banner yahi widget use kare.
// Design source: Ask Expert Form screen ka `_hero()` (reference banner).
//
// Fixed for every screen (change mat karna):
//   • Height 98 (action button ho to 122), full available width, radius 16
//   • Image BoxFit.cover, aligned centerRight
//   • Left → right primary overlay (0.88 → 0.68 → 0.42 → 0.22)
//     = left side gehra, right side halka
//   • Title  : left 18, top 10, white, w700
//   • Desc   : left 18, top 42, width 218, size 8.8, height 1.3, white
//
// Sirf ye screen ke hisaab se badlega: image, title, description,
// aur optional `trailing` (jaise Field Notes ka bookmark button).
//
// Optional:
//   • action         — description ke neeche bottom-left mein button
//                      (jaise Events ka "Create Event"). Diya ho to banner
//                      ki height 122 ho jaati hai.
//   • bannerHeight   — height khud set karni ho to (ref px).
//   • imageWidget    — network image ya custom loader (asset ki jagah)
//   • titleMaxLines  — 2 do to lamba title wrap hoga
//   • trailingReserve— trailing kitni jagah leta hai (ref px)
//   • imageAlignment — photo ka kaunsa hissa dikhe (default centerRight)
//
// Sizes reference px hain (design width 318), `s = screenWidth / 318`.

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';

class MbgHeroBanner extends StatelessWidget {
  const MbgHeroBanner({
    super.key,
    this.image,
    this.imageWidget,
    required this.title,
    required this.description,
    this.trailing,
    this.action,
    this.bannerHeight,
    this.trailingReserve = 50,
    this.titleMaxLines = 1,
    this.imageAlignment = Alignment.centerRight,
  }) : assert(image != null || imageWidget != null,
  'MbgHeroBanner needs an image or an imageWidget');

  /// Asset path, e.g. 'assets/images/field_notes_hero.png'
  final String? image;

  /// Custom image (network etc.). Diya ho to `image` ignore hota hai.
  final Widget? imageWidget;

  final String title;
  final String description;

  /// Optional widget top-right corner mein (button/icon).
  final Widget? trailing;

  /// Optional button/widget bottom-left mein, description ke neeche.
  /// Diya ho to default height 122 hoti hai.
  final Widget? action;

  /// Banner height (ref px). Null ho to: action ke saath 122, warna 98.
  final double? bannerHeight;

  /// Trailing ki width (ref px). Title itni jagah chhod ke rukta hai.
  final double trailingReserve;

  /// 1 = reference behaviour (single line, scale down if long).
  /// 2 = long dynamic titles wrap to 2 lines.
  final int titleMaxLines;

  /// Asset image ka focus point (BoxFit.cover ke saath).
  final Alignment imageAlignment;

  // ---- Design tokens (reference px) ----
  static const double refWidth = 318;
  static const double height = 98;
  static const double heightWithAction = 122;
  static const double radius = 16;
  static const double contentLeft = 18;
  static const double titleTop = 10;
  static const double titleSize = 15;
  static const double descTop = 42;
  static const double descWidth = 218;
  static const double descSize = 8.8;
  static const double trailingInset = 14;
  static const double actionBottom = 10;

  static double scale(BuildContext context) =>
      MediaQuery.sizeOf(context).width / refWidth;

  TextStyle _titleStyle(double s) => AppTypography.heading(
    size: titleSize * s,
    color: AppColors.surface,
    weight: FontWeight.w700,
  );

  TextStyle _descStyle(double s) => AppTypography.style(
    size: descSize * s,
    color: AppColors.surface,
    height: 1.3,
  );

  @override
  Widget build(BuildContext context) {
    final s = scale(context);
    final titleRight =
        (trailing != null ? trailingInset + trailingReserve : contentLeft) * s;
    final h = bannerHeight ?? (action != null ? heightWithAction : height);

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius * s),
      child: SizedBox(
        height: h * s,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background image
            imageWidget ??
                Image.asset(
                  image!,
                  fit: BoxFit.cover,
                  alignment: imageAlignment,
                  errorBuilder: (_, __, ___) =>
                      Container(color: AppColors.primary),
                ),

            // Overlay across the entire banner (dark left → soft right)
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.primary.withValues(alpha: 0.98),
                    AppColors.primary.withValues(alpha: 0.78),
                    AppColors.primary.withValues(alpha: 0.52),
                    AppColors.primary.withValues(alpha: 0.32),
                  ],
                  stops: const [0.0, 0.40, 0.72, 1.0],
                ),
              ),
            ),

            if (titleMaxLines <= 1) ...[
              // ---- Reference layout (fixed positions) ----
              Positioned(
                left: contentLeft * s,
                top: titleTop * s,
                right: titleRight,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    title,
                    maxLines: 1,
                    softWrap: false,
                    style: _titleStyle(s),
                  ),
                ),
              ),
              Positioned(
                left: contentLeft * s,
                top: descTop * s,
                width: descWidth * s,
                child: Text(
                  description,
                  // action ho to 2 lines, taaki button se overlap na ho
                  maxLines: action != null ? 2 : 3,
                  overflow: TextOverflow.ellipsis,
                  style: _descStyle(s),
                ),
              ),
            ] else
            // ---- Wrapping title (dynamic content) ----
              Positioned(
                left: contentLeft * s,
                top: titleTop * s,
                right: titleRight,
                bottom: 0,
                child: LayoutBuilder(
                  builder: (context, box) {
                    final scaler = MediaQuery.textScalerOf(context);
                    final tp = TextPainter(
                      text: TextSpan(text: title, style: _titleStyle(s)),
                      textDirection: TextDirection.ltr,
                      textScaler: scaler,
                      maxLines: titleMaxLines,
                    )..layout(maxWidth: box.maxWidth);
                    final lineH = tp.preferredLineHeight;
                    final lines =
                    tp.computeLineMetrics().length.clamp(1, titleMaxLines);
                    tp.dispose();

                    final gap = ((descTop - titleTop) * s - lineH)
                        .clamp(2 * s, 40 * s);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: titleMaxLines,
                          overflow: TextOverflow.ellipsis,
                          style: _titleStyle(s),
                        ),
                        SizedBox(height: gap.toDouble()),
                        SizedBox(
                          width: descWidth * s,
                          child: Text(
                            description,
                            maxLines: lines > 1 ? 2 : (action != null ? 2 : 3),
                            overflow: TextOverflow.ellipsis,
                            style: _descStyle(s),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

            if (trailing != null)
              Positioned(
                right: trailingInset * s,
                top: trailingInset * s,
                child: trailing!,
              ),

            // ---- Action button (bottom-left) ----
            if (action != null)
              Positioned(
                left: contentLeft * s,
                bottom: actionBottom * s,
                child: action!,
              ),
          ],
        ),
      ),
    );
  }
}