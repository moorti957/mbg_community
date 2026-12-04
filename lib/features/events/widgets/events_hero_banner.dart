// lib/features/events/widgets/events_hero_banner.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';

import '../../../core/navigation/app_router.dart';
import '../../../core/network/auth_storage.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';

class EventsHeroBanner extends StatefulWidget {
  final VoidCallback onCreateEvent;
  final bool hasUnreadNotifications;

  /// Back button dikhana hai ya nahi (default: true)
  final bool showBack;
  final bool showActions;

  /// Custom back action. Null ho to Navigator.maybePop use hoga.
  final VoidCallback? onBack;

  const EventsHeroBanner({
    super.key,
    required this.onCreateEvent,
    this.hasUnreadNotifications = true,
    this.showBack = true,
    this.showActions = true,
    this.onBack,
  });

  @override
  State<EventsHeroBanner> createState() => _EventsHeroBannerState();
}

class _EventsHeroBannerState extends State<EventsHeroBanner> {
  late final Future<String?> _userNameFuture;

  @override
  void initState() {
    super.initState();
    _userNameFuture = AuthStorage.getUserName();
  }

  String _getInitials(String? name) {
    final trimmedName = name?.trim() ?? '';
    if (trimmedName.isEmpty) return 'U';

    final parts = trimmedName
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();

    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return parts.first.substring(0, 1).toUpperCase();
  }

  void _handleBack(BuildContext context) {
    if (widget.onBack != null) {
      widget.onBack!();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.of(context).padding.top;

    return SizedBox(
      height: 260 + topInset,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background image — sharp, clear, no blur
          Positioned.fill(
            child: Image.asset(
              'assets/images/events_hero_banner.png',
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (context, error, stackTrace) {
                return ColoredBox(color: AppColors.background);
              },
            ),
          ),

          // Soft white gradient only on left side (behind text)
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      AppColors.surface.withOpacity(0.97),
                      AppColors.surface.withOpacity(0.90),
                      AppColors.surface.withOpacity(0.68),
                      AppColors.surface.withOpacity(0.20),
                      Colors.transparent,
                    ],
                    stops: [0.0, 0.30, 0.48, 0.65, 0.82],
                  ),
                ),
              ),
            ),
          ),

          // Header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: _buildBrandHeader(context),
              ),
            ),
          ),

          // Hero content
          Positioned(
            left: 20,
            right: 20,
            top: topInset + 45,
            bottom: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 2),
                Text(
                  'Learn. Connect.\nMake an Impact.',
                  style: AppTypography.style().copyWith(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
                SizedBox(height: 5),
                SizedBox(
                  width: 250,
                  child: Text(
                    'Live and virtual events to grow your knowledge, '
                    'network with peers, and strengthen communities.',
                    style: AppTypography.style().copyWith(
                      fontSize: 13.0, // Font size increased
                      height: 1.45,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                SizedBox(height: 16),
                GestureDetector(
                  onTap: widget.onCreateEvent,
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.calendar_month_outlined,
                          size: 16,
                          color: AppColors.textOnPrimary,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Create Event',
                          style: AppTypography.style(size: 14),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBrandHeader(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ---------- BACK BUTTON ----------
        if (widget.showBack) ...[
          GestureDetector(
            onTap: () => _handleBack(context),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.mint,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surface, width: 2),
              ),
              child: Icon(
                Icons.arrow_back,
                size: 18,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SizedBox(width: 10),
        ],

        Spacer(),
        if (widget.showActions) ...[
          // ---------- NOTIFICATIONS ----------
          GestureDetector(
            onTap: () => AppRouter.navigateToNotifications(context),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 40,
              height: 40,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.notifications_none_rounded,
                    size: 24,
                    color: AppColors.textPrimary,
                  ),
                  if (widget.hasUnreadNotifications)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppColors.notificationDotRed,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(width: 8),

          // ---------- PROFILE AVATAR ----------
          GestureDetector(
            onTap: () => AppRouter.navigateToMyProfile(context),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.mint,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surface, width: 2),
              ),
              child: FutureBuilder<String?>(
                future: _userNameFuture,
                builder: (context, snapshot) {
                  final userName = snapshot.data ?? '';
                  return Text(
                    _getInitials(userName),
                    style: AppTypography.style(size: 14),
                  );
                },
              ),
            ),
          ),
        ],
      ],
    );
  }
}
