// lib/features/notifications/notifications_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

class NotificationsScreen extends StatefulWidget {
  /// When true (default), shows a back arrow in the header.
  /// Set to false when this screen is displayed as a root tab
  /// from bottom navigation (no back stack).
  final bool showBackButton;

  const NotificationsScreen({super.key, this.showBackButton = true});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final List<NotificationItem> _notifications = _mockNotifications();

  int get _unreadCount => _notifications.where((n) => !n.isRead).length;

  // TODO: API se data aaye to isko replace kar dena.
  List<NotificationItem> _mockNotifications() => [
    NotificationItem(
      id: '1',
      title: 'New Webinar Added',
      description: 'Trauma-Informed Care in Action on May 20 at 10:00 AM',
      icon: Icons.video_library_outlined,
      iconColor: AppColors.notifWebinarFg,
      iconBackground: AppColors.notifWebinarBg,
      isRead: false,
      time: '2 hours ago',
    ),
    NotificationItem(
      id: '2',
      title: 'New Resources',
      description: '5 new resources added to the Resource Hub.',
      icon: Icons.folder_open_outlined,
      iconColor: AppColors.notifResourceFg,
      iconBackground: AppColors.notifResourceBg,
      isRead: false,
      time: '5 hours ago',
    ),
    NotificationItem(
      id: '3',
      title: 'New Case Vignette',
      description: 'A new case vignette has been added to the library.',
      icon: Icons.description_outlined,
      iconColor: AppColors.notifVignetteFg,
      iconBackground: AppColors.notifVignetteBg,
      isRead: false,
      time: 'Yesterday',
    ),
    NotificationItem(
      id: '4',
      title: 'Poll Reminder',
      description: "Don't forget to share your input in the active poll.",
      icon: Icons.poll_outlined,
      iconColor: AppColors.notifPollFg,
      iconBackground: AppColors.notifPollBg,
      isRead: true,
      time: '2 days ago',
    ),
    NotificationItem(
      id: '5',
      title: 'Event Reminder',
      description: 'Monthly Supervision Group starts in 1 hour.',
      icon: Icons.event_outlined,
      iconColor: AppColors.notifEventFg,
      iconBackground: AppColors.notifEventBg,
      isRead: true,
      time: '3 days ago',
    ),
  ];

  // ============================================
  // ACTIONS
  // ============================================

  void _markAllAsRead() {
    if (_unreadCount == 0) return;

    setState(() {
      for (final n in _notifications) {
        n.isRead = true;
      }
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('All notifications marked as read'),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          duration: Duration(milliseconds: 1500),
        ),
      );
  }

  void _handleNotificationTap(NotificationItem notification) {
    setState(() => notification.isRead = true);

    // TODO: yaha notification ke type ke hisaab se screen kholo.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Opening: ${notification.title}'),
          backgroundColor: AppColors.primary,
          behavior: SnackBarBehavior.floating,
          duration: Duration(milliseconds: 1200),
        ),
      );
  }

  void _goBack() {
    // Kisi bhi tarah push kiya ho (Navigator / AppRouter), ye safe hai.
    Navigator.of(context).maybePop();
  }

  // ============================================
  // DESIGN HELPERS (same family as My Trainings / Consultation History)
  // ============================================

  Color get _border => AppColors.primary.withValues(alpha: 0.18);

  List<BoxShadow> get _cardShadow => [
    BoxShadow(
      color: AppColors.primary.withValues(alpha: 0.08),
      blurRadius: 18,
      offset: Offset(0, 6),
    ),
  ];

  // ============================================
  // BUILD
  // ============================================

  @override
  Widget build(BuildContext context) {
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        // Halka mint page background — white cards alag dikhte hain.
        backgroundColor: AppColors.backgroundSoft,
        body: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ---------- APP BAR (shared, same as every screen) ----------
              Padding(
                padding: MbgAppHeader.pagePadding(context, bottom: 0)
                    .copyWith(bottom: 14 * hu),
                child: MbgAppHeader(
                  title: 'Notifications',
                  showBack: widget.showBackButton,
                  showActions: false,
                  onBack: _goBack,
                ),
              ),
              Expanded(child: _buildNotificationsList(edge)),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================
  // SUMMARY CARD — unread count + Mark all as read
  // ============================================

  Widget _buildSummaryCard() {
    final hasUnread = _unreadCount > 0;

    return Container(
      padding: EdgeInsets.fromLTRB(16, 14, 14, 14),
      decoration: BoxDecoration(
        // Teal card — same as other screens' overview cards.
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, AppColors.primary],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.surface.withValues(alpha: 0.18),
              shape: BoxShape.circle,
            ),
            child: Icon(
              hasUnread
                  ? Icons.notifications_active_outlined
                  : Icons.notifications_none_rounded,
              color: AppColors.surface,
              size: 22,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  hasUnread
                      ? '$_unreadCount unread'
                      : "You're all caught up",
                  style: AppTypography.style(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.surface,
                    height: 1.15,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  hasUnread
                      ? 'New updates since your last visit'
                      : 'No new notifications right now',
                  style: AppTypography.style(
                    fontSize: 12,
                    color: AppColors.surface.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8),
          // Mark all as read — sab read ho to faded + disabled
          AnimatedOpacity(
            duration: Duration(milliseconds: 200),
            opacity: hasUnread ? 1 : 0.5,
            child: Material(
              color: AppColors.surface,
              shape: StadiumBorder(),
              child: InkWell(
                customBorder: StadiumBorder(),
                onTap: hasUnread ? _markAllAsRead : null,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.done_all_rounded,
                        size: 15,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Mark all read',
                        style: AppTypography.style(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String text) {
    return Row(
      children: [
        // Teal accent bar — same as Home "My Activity".
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        SizedBox(width: 8),
        Text(
          text,
          style: AppTypography.style(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
      ],
    );
  }

  // ============================================
  // NOTIFICATIONS LIST
  // ============================================

  Widget _buildNotificationsList(double edge) {
    final bottom = MediaQuery.viewPaddingOf(context).bottom + 24;

    if (_notifications.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: 32, horizontal: 24),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _border, width: 1.2),
              boxShadow: _cardShadow,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.notifications_off_outlined,
                    color: AppColors.primary,
                    size: 26,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'No notifications',
                  style: AppTypography.style(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "You're all caught up!",
                  style: AppTypography.style(
                    fontSize: 13,
                    color: AppColors.textBody,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final unread = _notifications.where((n) => !n.isRead).toList();
    final earlier = _notifications.where((n) => n.isRead).toList();

    final children = <Widget>[
      _buildSummaryCard(),
      if (unread.isNotEmpty) ...[
        SizedBox(height: 22),
        _sectionHeader('New'),
        SizedBox(height: 12),
        for (var i = 0; i < unread.length; i++) ...[
          if (i > 0) SizedBox(height: 10),
          _buildNotificationItem(unread[i]),
        ],
      ],
      if (earlier.isNotEmpty) ...[
        SizedBox(height: 22),
        _sectionHeader('Earlier'),
        SizedBox(height: 12),
        for (var i = 0; i < earlier.length; i++) ...[
          if (i > 0) SizedBox(height: 10),
          _buildNotificationItem(earlier[i]),
        ],
      ],
    ];

    return ListView(
      physics: ClampingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(edge, 0, edge, bottom),
      children: children,
    );
  }

  // ============================================
  // NOTIFICATION ITEM  (card style)
  // ============================================

  Widget _buildNotificationItem(NotificationItem notification) {
    final unread = !notification.isRead;
    final radius = BorderRadius.circular(14);
    const stripe = 4.0;

    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: radius, boxShadow: _cardShadow),
      child: Material(
        color: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: unread
                ? AppColors.primary.withValues(alpha: 0.45)
                : _border,
            width: 1.2,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _handleNotificationTap(notification),
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(12 + stripe, 12, 12, 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: notification.iconBackground,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        notification.icon,
                        color: notification.iconColor,
                        size: 22,
                      ),
                    ),
                    SizedBox(width: 12),

                    // Content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  notification.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.style(
                                    fontSize: 14,
                                    fontWeight: unread
                                        ? FontWeight.w700
                                        : FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              if (unread) ...[
                                SizedBox(width: 8),
                                Container(
                                  margin: EdgeInsets.only(top: 5),
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          SizedBox(height: 4),
                          Text(
                            notification.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.style(
                              fontSize: 12.5,
                              color: AppColors.textBody,
                              height: 1.4,
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.schedule_rounded,
                                size: 13,
                                color: unread
                                    ? AppColors.primary
                                    : AppColors.textBody,
                              ),
                              SizedBox(width: 4),
                              Text(
                                notification.time,
                                style: AppTypography.style(
                                  fontSize: 11.5,
                                  fontWeight: unread
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: unread
                                      ? AppColors.primary
                                      : AppColors.textBody,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Unread = teal stripe on the left edge.
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: stripe,
                child: ColoredBox(
                  color: unread
                      ? AppColors.primary
                      : AppColors.primary.withValues(alpha: 0.15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================
// MODEL CLASS
// ============================================

class NotificationItem {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  bool isRead;
  final String time;

  NotificationItem({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.isRead,
    required this.time,
  });
}