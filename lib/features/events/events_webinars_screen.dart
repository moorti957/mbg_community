import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';

class EventsWebinarsScreen extends StatefulWidget {
  final bool showBackButton;

  const EventsWebinarsScreen({super.key, this.showBackButton = false});

  @override
  State<EventsWebinarsScreen> createState() => _EventsWebinarsScreenState();
}

class _EventsWebinarsScreenState extends State<EventsWebinarsScreen> {
  int _selectedFilterIndex = 0;

  final List<EventItem> _upcomingEvents = [
    EventItem(
      id: '1',
      month: 'MAY',
      day: '20',
      type: 'Live Webinar',
      title: 'Trauma-Informed Care\nin Action',
      time: '10:00 AM – 11:30 AM EST',
    ),
    EventItem(
      id: '2',
      month: 'MAY',
      day: '28',
      type: 'Workshop',
      title: 'Motivational Interviewing\nTechniques',
      time: '1:00 PM – 2:00 PM EST',
    ),
    EventItem(
      id: '3',
      month: 'JUN',
      day: '05',
      type: 'Monthly Supervision',
      title: 'Group',
      time: '4:00 PM – 5:30 PM EST',
    ),
  ];

  final List<EventItem> _myRegistrations = [];

  List<EventItem> get _displayedEvents {
    if (_selectedFilterIndex == 0) {
      return _upcomingEvents;
    }

    return _myRegistrations;
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.loginBackground,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==========================================
            // HEADER
            // ==========================================
            _buildHeader(context),

            SizedBox(height: 20.0),

            // ==========================================
            // FILTER BUTTONS
            // ==========================================
            _buildFilterTabs(),

            SizedBox(height: 24.0),

            // ==========================================
            // EVENTS
            // ==========================================
            Expanded(child: _buildEventsList(context)),
          ],
        ),
      ),
    );
  }

  // ==================================================
  // HEADER
  // ==================================================

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.0, 12.0, 16.0, 0.0),
      child: Row(
        children: [
          // Back Button
          GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 40.0,
              height: 40.0,
              child: Center(
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: AppColors.darkGray,
                  size: 20.0,
                ),
              ),
            ),
          ),

          SizedBox(width: 8.0),

          // Events & Webinars Title
          Expanded(
            child: Text(
              'Events & Webinars',
              style: AppTypography.style(
                fontSize: 22.0,
                color: AppColors.darkGray,
              ).copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================
  // FILTER TABS
  // ==================================================

  Widget _buildFilterTabs() {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildFilterButton(label: 'Upcoming', index: 0, width: 130.0),

          SizedBox(width: 14.0),

          _buildFilterButton(label: 'My Registrations', index: 1, width: 170.0),
        ],
      ),
    );
  }

  Widget _buildFilterButton({
    required String label,
    required int index,
    required double width,
  }) {
    final bool isActive = _selectedFilterIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilterIndex = index;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: width,
        height: 40.0,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isActive ? AppColors.primaryGreen : AppColors.surface,
            borderRadius: BorderRadius.circular(28.0),
            border: Border.all(
              color: isActive
                  ? AppColors.primaryGreen
                  : AppColors.loginInputBorder,
              width: 1.2,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.bodyMedium(
              fontSize: 16.0,
              color: isActive ? AppColors.surface : AppColors.darkGray,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  // ==================================================
  // EVENTS LIST
  // ==================================================

  Widget _buildEventsList(BuildContext context) {
    final List<EventItem> events = _displayedEvents;

    if (events.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.builder(
      padding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 24.0),
      itemCount: events.length,
      itemBuilder: (context, index) {
        final event = events[index];
        final bool isLastItem = index == events.length - 1;

        return Column(
          children: [
            _buildEventCard(context, event),

            if (!isLastItem) SizedBox(height: 12.0),

            if (!isLastItem)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.0),
                child: Divider(
                  height: 1.0,
                  thickness: 1.0,
                  color: AppColors.loginInputBorder.withOpacity(0.45),
                ),
              ),

            if (!isLastItem) SizedBox(height: 12.0),
          ],
        );
      },
    );
  }

  // ==================================================
  // EVENT CARD
  // ==================================================

  Widget _buildEventCard(BuildContext context, EventItem event) {
    final Color monthColor = _getMonthColor(event.month);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14.0),
        border: Border.all(
          color: AppColors.loginInputBorder.withOpacity(0.75),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withOpacity(0.035),
            blurRadius: 8.0,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ==========================================
          // DATE COLUMN
          // ==========================================
          SizedBox(
            width: 72.0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  event.month,
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMedium(
                    fontSize: 13.0,
                    color: monthColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 2.0),

                Text(
                  event.day,
                  textAlign: TextAlign.center,
                  style: AppTypography.headingLogin(
                    fontSize: 30.0,
                    color: AppColors.darkGray,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),

          // ==========================================
          // VERTICAL SEPARATOR
          // ==========================================
          Container(
            width: 1.0,
            height: 145.0,
            margin: EdgeInsets.symmetric(horizontal: 12.0),
            color: AppColors.loginInputBorder.withOpacity(0.45),
          ),

          // ==========================================
          // EVENT INFORMATION
          // ==========================================
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Event Type
                Text(
                  event.type,
                  style: AppTypography.bodyMedium(
                    fontSize: 13.0,
                    color: monthColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 5.0),

                // Event Title
                if (event.title.isNotEmpty)
                  Text(
                    event.title,
                    style: AppTypography.bodyMedium(
                      fontSize: 17.0,
                      color: AppColors.darkGray,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                SizedBox(height: 7.0),

                // Time
                Text(
                  event.time,
                  style: AppTypography.bodyMedium(
                    fontSize: 13.0,
                    color: AppColors.mediumGray,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                SizedBox(height: 12.0),

                // Register Button
                _buildRegisterButton(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================
  // REGISTER BUTTON
  // ==================================================

  Widget _buildRegisterButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Registration feature coming soon'),
            backgroundColor: AppColors.primaryGreen,
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 18.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(18.0),
        ),
        child: Text(
          'Register',
          style: AppTypography.bodyMedium(
            fontSize: 13.0,
            color: AppColors.darkGray,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // ==================================================
  // EMPTY STATE
  // ==================================================

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.event_busy_outlined,
              color: AppColors.mediumGray.withOpacity(0.5),
              size: 48.0,
            ),

            SizedBox(height: 12.0),

            Text(
              'No registrations yet',
              textAlign: TextAlign.center,
              style: AppTypography.bodyMedium(
                fontSize: 16.0,
                color: AppColors.darkGray,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: 4.0),

            Text(
              'Your registered events will appear here.',
              textAlign: TextAlign.center,
              style: AppTypography.bodyMedium(
                fontSize: 14.0,
                color: AppColors.mediumGray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================================================
  // MONTH COLORS
  // ==================================================

  Color _getMonthColor(String month) {
    switch (month) {
      case 'MAY':
        return AppColors.primary;

      case 'JUN':
        return AppColors.primary;

      default:
        return AppColors.primaryGreen;
    }
  }
}

// ======================================================
// EVENT MODEL
// ======================================================

class EventItem {
  final String id;
  final String month;
  final String day;
  final String type;
  final String title;
  final String time;

  EventItem({
    required this.id,
    required this.month,
    required this.day,
    required this.type,
    required this.title,
    required this.time,
  });
}
