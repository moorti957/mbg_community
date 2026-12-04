import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/features/events/screens/live_webinar_detail_screen.dart';
import '../../core/network/auth_storage.dart';
import 'models/event_model.dart';
import 'widgets/home_header.dart';
import 'widgets/greeting_section.dart';
import 'widgets/hero_banner_carousel.dart';
import 'widgets/feature_action_card.dart';
import 'widgets/upcoming_events_section.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  String _firstName = 'User';
  String _initials = 'UU';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  // Load the name saved during registration/login.
  Future<void> _loadUser() async {
    try {
      final String? savedName = await AuthStorage.getUserName();

      if (!mounted) return;

      if (savedName == null || savedName.trim().isEmpty) {
        return;
      }

      final List<String> nameParts = savedName
          .trim()
          .split(RegExp(r'\s+'))
          .where((part) => part.isNotEmpty)
          .toList();

      if (nameParts.isEmpty) return;

      final String firstName = nameParts.first;

      // Dipanshu Sharma -> DS
      // Dipanshu -> DD
      final String initials = nameParts.length >= 2
          ? '${nameParts.first[0]}${nameParts.last[0]}'.toUpperCase()
          : '${firstName[0]}${firstName[0]}'.toUpperCase();

      setState(() {
        _firstName = firstName;
        _initials = initials;
      });
    } catch (e) {
      debugPrint('Error loading user name: $e');
    }
  }

  // Replace these sample events with real API data when available.
  final List<EventModel> _events = [
    EventModel(
      id: '1',
      title: 'Managing Anxiety in Daily Life',
      description:
          'Practical strategies to manage anxiety and build emotional resilience.',
      dateLabel: 'Nov 09, 2026',
      timeLabel: '10:00 AM – 12:00 PM (EST)',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?w=400',
      eventType: 'Online Event',
    ),
    EventModel(
      id: '2',
      title: 'Building Healthier Habits',
      description:
          'Learn practical steps to create lasting healthy habits in your personal and professional life.',
      dateLabel: 'Nov 11, 2026',
      timeLabel: '2:00 PM – 3:00 PM (EST)',
      thumbnailUrl:
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=400',
      eventType: 'Online Event',
    ),
  ];

  String get _greeting => GreetingSection.greetingForHour(DateTime.now().hour);

  // Connect these callbacks to your app navigation when ready.
  void _openNotifications() {}

  void _openProfile() {}

  void _openResources() {}

  void _openWebinars() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LiveWebinarDetailScreen()),
    );
  }

  void _openTrainings() {}

  void _openAllEvents() {}

  void _registerEvent(EventModel event) {}

  @override
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(textTheme: AppTypography.textTheme),
      child: SafeArea(
        top: true,
        bottom: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeader(
                userInitials: _initials,
                onBellTap: _openNotifications,
                onAvatarTap: _openProfile,
              ),

              GreetingSection(greeting: _greeting, firstName: _firstName),

              HeroBannerCarousel(onExploreTap: _openResources),

              SizedBox(height: 16),

              // Feature cards
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: FeatureActionCard(
                        title: 'Live Webinar',
                        description:
                            'Join live sessions with experts and engage with a growing community.',
                        cta: 'View Schedule',
                        icon: Icons.contact_mail_outlined,
                        background: AppColors.primary,
                        iconBg: AppColors.surface,
                        iconColor: AppColors.primary,
                        onTap: _openWebinars,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: FeatureActionCard(
                        title: 'Trainings',
                        description:
                            'Access structured trainings to develop your skills.',
                        cta: 'Explore Trainings',
                        icon: Icons.school_outlined,
                        background: AppColors.primary,
                        iconBg: AppColors.surface,
                        iconColor: AppColors.primary,
                        onTap: _openTrainings,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 8),

              UpcomingEventsSection(
                events: _events,
                onViewAll: _openAllEvents,
                onRegister: _registerEvent,
              ),

              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
