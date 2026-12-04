// lib/features/home/widgets/upcoming_events_section.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';
import '../models/event_model.dart';
import 'event_card.dart';

class UpcomingEventsSection extends StatelessWidget {
  final List<EventModel> events;
  final VoidCallback onViewAll;
  final void Function(EventModel) onRegister;

  const UpcomingEventsSection({
    super.key,
    required this.events,
    required this.onViewAll,
    required this.onRegister,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 18, 20, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Upcoming Events',
                  style: AppTypography.style(size: 14),
                ),
              ),
              GestureDetector(
                onTap: onViewAll,
                child: Row(
                  children: [
                    Text('View All', style: AppTypography.style(size: 14)),
                    SizedBox(width: 2),
                    Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: AppColors.groupsTeal,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          if (events.isEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: Text(
                  'No upcoming events right now.',
                  style: AppTypography.style(size: 14),
                ),
              ),
            )
          else
            ...events.map(
              (e) => EventCard(
                thumbnailUrl: e.thumbnailUrl,
                dateLabel: e.dateLabel,
                timeLabel: e.timeLabel,
                title: e.title,
                description: e.description,
                eventType: e.eventType,
                isOnline: e.isOnline,
                titleStyle: AppTypography.style(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkGray,
                ),
                onRegister: () => onRegister(e),
              ),
            ),
        ],
      ),
    );
  }
}
