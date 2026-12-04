// lib/features/home/widgets/greeting_section.dart
// (adjust import path to match your project structure)

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';

class GreetingSection extends StatelessWidget {
  final String greeting;
  final String firstName;

  const GreetingSection({
    super.key,
    required this.greeting,
    required this.firstName,
  });

  /// Returns the time-of-day greeting.
  static String greetingForHour(int hour) {
    if (hour < 12) return 'Good Morning,';
    if (hour < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Pale mint chip
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.eventPanelMint,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(greeting, style: AppTypography.style(size: 14)),
          ),
          SizedBox(height: 8),
          Text(firstName, style: AppTypography.style(size: 14)),
        ],
      ),
    );
  }
}
