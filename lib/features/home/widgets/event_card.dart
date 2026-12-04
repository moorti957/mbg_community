// lib/features/events/widgets/event_card.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';

class EventCard extends StatelessWidget {
  final String thumbnailUrl;
  final String dateLabel;
  final String timeLabel;
  final String title;
  final String description;
  final String eventType;
  final bool isOnline;
  final VoidCallback onRegister;
  final TextStyle? titleStyle;

  const EventCard({
    super.key,
    required this.thumbnailUrl,
    required this.dateLabel,
    required this.timeLabel,
    required this.title,
    this.titleStyle,
    required this.description,
    this.eventType = 'Online Event',
    this.isOnline = true,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.groupsCardBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowSoft03,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              width: 88,
              height: 110,
              child: Image.network(
                thumbnailUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => ColoredBox(
                  color: AppColors.eventPanelMint,
                  child: Icon(
                    Icons.image_outlined,
                    color: AppColors.groupsJoinText,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 12,
                      color: AppColors.groupsGray500,
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        dateLabel,
                        style: AppTypography.style(size: 14),
                      ),
                    ),
                    if (isOnline)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.eventPanelMint,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.monitor_rounded,
                              size: 10,
                              color: AppColors.groupsJoinText,
                            ),
                            SizedBox(width: 3),
                            Text(
                              eventType,
                              style: AppTypography.style(size: 14),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                SizedBox(height: 3),
                Text(timeLabel, style: AppTypography.style(size: 14)),
                SizedBox(height: 6),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: titleStyle ?? AppTypography.style(size: 14),
                ),
                SizedBox(height: 4),
                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.style(size: 14),
                ),
                SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: onRegister,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.groupsJoinText,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Register Now',
                            style: AppTypography.style(size: 14),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward,
                            size: 11,
                            color: AppColors.surface,
                          ),
                        ],
                      ),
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
}
