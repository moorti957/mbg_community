
import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';

/// One right-side circle button for [MbgAppHeader.actions].
class MbgHeaderAction {
  const MbgHeaderAction({
    required this.icon,
    required this.onTap,
    this.tooltip = '',
    this.showDot = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String tooltip;
  final bool showDot;
}

class MbgAppHeader extends StatelessWidget {
  const MbgAppHeader({
    super.key,
    required this.title,
    this.onBack,
    this.onSearch,
    this.onBell,
    this.onProfile,
    this.showBack = true,
    this.showActions = true,
    this.hasUnreadNotifications = false,
    this.actions,
  });

  final String title;

  /// Defaults to Navigator.maybePop.
  final VoidCallback? onBack;
  final VoidCallback? onSearch;
  final VoidCallback? onBell;
  final VoidCallback? onProfile;

  final bool showBack;
  final bool showActions;
  final bool hasUnreadNotifications;

  /// Custom right-side icons.
  /// When set, they replace Search, Bell and Profile.
  final List<MbgHeaderAction>? actions;

  // ---- Shared tokens (reference px, 360-wide design) ----
  static const double refWidth = 360;
  static const double screenH = 18;
  static const double screenTop = 8;
  static const double circle = 34;
  static const double circleIcon = 18;
  static const double circleGap = 10;
  static const double backToTitle = 12;
  static const double titleToIcons = 8;
  static const double titleSize = 16;

  /// Scale factor used by the header.
  static double scale(BuildContext context) =>
      (MediaQuery.sizeOf(context).width / refWidth)
          .clamp(0.92, 1.08)
          .toDouble();

  /// Page padding that lines the content up with the header.
  static EdgeInsets pagePadding(
      BuildContext context, {
        double bottom = 28,
      }) {
    final u = scale(context);
    final inset = MediaQuery.viewPaddingOf(context).bottom;

    return EdgeInsets.fromLTRB(
      screenH * u,
      screenTop * u,
      screenH * u,
      inset + bottom * u,
    );
  }

  @override
  Widget build(BuildContext context) {
    final u = scale(context);

    return Row(
      children: [
        if (showBack) ...[
          _MbgCircleButton(
            u: u,
            icon: Icons.arrow_back_rounded,
            tooltip: 'Back',
            onTap: onBack ?? () => Navigator.of(context).maybePop(),
          ),
          SizedBox(width: backToTitle * u),
        ],

        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.style(
              fontSize: titleSize * u,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              height: 1.15,
            ),
          ),
        ),

        if (showActions && actions != null) ...[
          for (var i = 0; i < actions!.length; i++) ...[
            SizedBox(
              width: (i == 0 ? titleToIcons : circleGap) * u,
            ),
            _MbgCircleButton(
              u: u,
              icon: actions![i].icon,
              tooltip: actions![i].tooltip,
              onTap: actions![i].onTap,
              showDot: actions![i].showDot,
            ),
          ],
        ] else if (showActions) ...[
          SizedBox(width: titleToIcons * u),

          // Search Button
          _MbgCircleButton(
            u: u,
            icon: Icons.search_rounded,
            tooltip: 'Search',
            onTap: onSearch ?? () {},
          ),

          SizedBox(width: circleGap * u),

          // Notification Button
          _MbgCircleButton(
            u: u,
            icon: Icons.notifications_none_rounded,
            tooltip: 'Notifications',
            onTap: onBell ?? () {},
            showDot: hasUnreadNotifications,
          ),

          SizedBox(width: circleGap * u),

          // Profile Button
          _MbgCircleButton(
            u: u,
            icon: Icons.person_outline_rounded,
            tooltip: 'Profile',
            onTap: onProfile ?? () {},
          ),
        ],
      ],
    );
  }
}

class _MbgCircleButton extends StatelessWidget {
  const _MbgCircleButton({
    required this.u,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.showDot = false,
  });

  final double u;
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    final size = MbgAppHeader.circle * u;

    final button = Material(
      color: AppColors.iconBackground,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(
            icon,
            color: AppColors.primary,
            size: MbgAppHeader.circleIcon * u,
          ),
        ),
      ),
    );

    return Tooltip(
      message: tooltip,
      child: !showDot
          ? button
          : Stack(
        clipBehavior: Clip.none,
        children: [
          button,
          Positioned(
            top: size * 0.22,
            right: size * 0.24,
            child: IgnorePointer(
              child: Container(
                width: 7 * u,
                height: 7 * u,
                decoration: BoxDecoration(
                  color: AppColors.error,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.primaryBg,
                    width: 1.2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
