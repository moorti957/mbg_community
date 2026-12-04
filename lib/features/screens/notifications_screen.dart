import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_NotificationItem> _notifications = [
    _NotificationItem(
      icon: Icons.chat_bubble_outline,
      iconBg: AppColors.primary,
      iconColor: AppColors.primary,
      title: 'New message',
      description: 'Dr. Sarah Mitchell sent you a message.',
      timestamp: '10:24 AM',
    ),
    _NotificationItem(
      icon: Icons.calendar_today_outlined,
      iconBg: AppColors.primary,
      iconColor: AppColors.primary,
      title: 'Event reminder',
      description: 'Team meeting starts in 1 hour.',
      timestamp: '9:00 AM',
    ),
    _NotificationItem(
      icon: Icons.groups_outlined,
      iconBg: AppColors.primary,
      iconColor: AppColors.primary,
      title: 'Group update',
      description: 'Care Team – Chicago has a new update.',
      timestamp: 'Yesterday',
    ),
    _NotificationItem(
      icon: Icons.description_outlined,
      iconBg: AppColors.primary,
      iconColor: AppColors.primary,
      title: 'New resource',
      description: 'A new resource has been added.',
      timestamp: 'Oct 14',
    ),
  ];

  void _handleTap(_NotificationItem item) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Opening: ${item.title}')));
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemCount: _notifications.length,
              separatorBuilder: (_, __) => Padding(
                padding: EdgeInsets.only(left: 58),
                child: Divider(
                  height: 1,
                  thickness: 0.5,
                  color: AppColors.primary,
                ),
              ),
              itemBuilder: (context, i) {
                final n = _notifications[i];
                return _buildNotificationRow(n, i);
              },
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // TEAL HEADER
  // =====================================================
  Widget _buildHeader(BuildContext context) {
    final topInset = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      color: AppColors.primary,
      padding: EdgeInsets.only(
        top: topInset + 8,
        bottom: 14,
        left: 16,
        right: 16,
      ),
      child: Text(
        'Notifications',
        style: AppTypography.style(
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: AppColors.surface,
        ),
      ),
    );
  }

  // =====================================================
  // NOTIFICATION ROW
  // =====================================================
  Widget _buildNotificationRow(_NotificationItem item, int index) {
    return InkWell(
      onTap: () => _handleTap(item),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        constraints: BoxConstraints(minHeight: 58),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: item.iconBg,
                shape: BoxShape.circle,
              ),
              child: Icon(item.icon, size: 20, color: item.iconColor),
            ),
            SizedBox(width: 12),
            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.style(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Text(
                        item.timestamp,
                        style: AppTypography.style(
                          fontSize: 9.5,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Text(
                    item.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      fontSize: 9.5,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 4),
            // Chevron
            Icon(Icons.chevron_right, size: 16, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

class _NotificationItem {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String description;
  final String timestamp;

  _NotificationItem({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.description,
    required this.timestamp,
  });
}
