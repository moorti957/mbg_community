// lib/features/events/screens/registration_confirmed_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/features/events/models/event_model.dart';
import 'package:mbg_community/features/events/screens/events_hub_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

String _thumbFallbackAsset = 'assets/images/event_thumb1.jpg';

class RegistrationConfirmedScreen extends StatelessWidget {
  final EventModel event;

  const RegistrationConfirmedScreen({super.key, required this.event});

  /// Network image if a URL is set; otherwise (or on error) a local asset;
  /// if that is missing too, a mint placeholder with an image icon.
  Widget eventThumb(String? imageUrl) {
    final placeholder = ColoredBox(
      color: AppColors.paleMintBadge,
      child: Center(child: Icon(Icons.image_outlined, color: AppColors.teal)),
    );

    Widget assetImage() => Image.asset(
      _thumbFallbackAsset,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => placeholder,
    );

    final url = (imageUrl ?? '').trim();
    if (url.isEmpty) return assetImage();

    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return ColoredBox(
          color: AppColors.paleMintBadge,
          child: Center(
            child: SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.teal,
              ),
            ),
          ),
        );
      },
      errorBuilder: (_, __, ___) => assetImage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.surface,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    // Left / right gap shared with MbgAppHeader so everything lines up.
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

    return Scaffold(
      backgroundColor: AppColors.eventBackground,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ---------- Header (shared, same as every screen) ----------
            ColoredBox(
              color: AppColors.surface,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  edge,
                  MbgAppHeader.screenTop * hu,
                  edge,
                  12 * hu,
                ),
                child: MbgAppHeader(
                  title: 'Registration Confirmed',
                  onBack: () =>
                      AppRouter.goBackWithResult<bool>(context, true),
                  onBell: () => AppRouter.navigateToNotifications(context),
                  onProfile: () => AppRouter.navigateToMyProfile(context),
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(edge, 14 * hu, edge, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildEventSummaryCard(),
                    SizedBox(height: 16),
                    _buildSuccessBanner(),
                    SizedBox(height: 16),
                    _buildQuickActions(context),
                    SizedBox(height: 20),
                    _buildWhatsNextSection(),
                    SizedBox(height: 20),
                    _buildViewMyEventsButton(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // EVENT SUMMARY CARD
  // =====================================================
  Widget _buildEventSummaryCard() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [AppColors.eventPanelMint, AppColors.registerGradientEnd],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.paleMint, width: 1),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: 110, child: eventThumb(event.imageUrl)),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(12, 10, 12, 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.paleMintBadge,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        event.category.toUpperCase(),
                        style: AppTypography.style(size: 12, fontWeight: FontWeight.w700),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      event.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.style(size: 14, fontWeight:  FontWeight.w700),
                    ),
                    SizedBox(height: 6),
                    _metaLine(Icons.calendar_today_outlined, event.dateLabel),
                    SizedBox(height: 2),
                    _metaLine(Icons.access_time, event.timeLabel),
                    SizedBox(height: 2),
                    _metaLine(
                      Icons.videocam_outlined,
                      event.platformDetail ?? event.location,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metaLine(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 12, color: AppColors.teal),
        SizedBox(width: 4),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.style(size: 14),
          ),
        ),
      ],
    );
  }

  // =====================================================
  // SUCCESS BANNER
  // =====================================================
  Widget _buildSuccessBanner() {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.eventPanelMint,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.teal,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.check, size: 22, color: AppColors.surface),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "You're Registered!",
                  style: AppTypography.style(size: 14, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 4),
                Text(
                  'A confirmation email with all the event details has been sent to your email address.',
                  style: AppTypography.style(size: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // QUICK ACTIONS
  // =====================================================
  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _quickAction(
            icon: Icons.calendar_month_outlined,
            label: 'Add to\nCalendar',
            bg: AppColors.eventPanelMint,
            fg: AppColors.teal,
            onTap: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Adding to calendar...')));
            },
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _quickAction(
            icon: Icons.description_outlined,
            label: 'View Event\nDetails',
            bg: AppColors.actionViewDetailsBg,
            fg: AppColors.actionViewDetailsFg,
            onTap: () => Navigator.pop(context),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _quickAction(
            icon: Icons.share_outlined,
            label: 'Share\nEvent',
            bg: AppColors.actionShareBg,
            fg: AppColors.actionShareFg,
            onTap: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Share: ${event.title}')));
            },
          ),
        ),
      ],
    );
  }

  Widget _quickAction({
    required IconData icon,
    required String label,
    required Color bg,
    required Color fg,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 90,
        padding: EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22, color: fg),
            SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppTypography.style(size: 14, color: fg, fontWeight:  FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // WHAT'S NEXT
  // =====================================================
  Widget _buildWhatsNextSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4, bottom: 10),
          child: Text("What's Next?", style: AppTypography.style(size: 14)),
        ),
        Container(
          padding: EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.loginInputBorder, width: 1),
            boxShadow: [
              BoxShadow(
                color: AppColors.textPrimaryOverlayFaint,
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: [
              _nextStepRow(
                icon: Icons.videocam_outlined,
                iconBg: AppColors.paleMintBadge,
                iconColor: AppColors.teal,
                title: 'Join the Session',
                description:
                "You'll receive the Zoom link in your email. You can also find it in My Events.",
              ),
              Divider(height: 20, color: AppColors.loginInputBorder),
              _nextStepRow(
                icon: Icons.notifications_none,
                iconBg: AppColors.nextStepReminderBg,
                iconColor: AppColors.accentBlue,
                title: 'Get a Reminder',
                description:
                "We'll send you a reminder before the session starts.",
              ),
              Divider(height: 20, color: AppColors.loginInputBorder),
              _nextStepRow(
                icon: Icons.groups_outlined,
                iconBg: AppColors.nextStepPreparedBg,
                iconColor: AppColors.accentPurple,
                title: 'Be Prepared',
                description:
                'Find a quiet space and join a few minutes early for the best experience.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _nextStepRow({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: iconColor),
        ),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTypography.style(size: 15, fontWeight:  FontWeight.w600)),
              SizedBox(height: 2),
              Text(description, style: AppTypography.style(size: 14)),
            ],
          ),
        ),
      ],
    );
  }

  // =====================================================
  // VIEW MY EVENTS BUTTON
  // =====================================================
  Widget _buildViewMyEventsButton(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => EventsHubScreen()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.teal,
          foregroundColor: AppColors.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('View My Events', style: AppTypography.style(size: 14, color: AppColors.surface)),
            SizedBox(width: 6),
            Icon(Icons.arrow_forward, size: 16),
          ],
        ),
      ),
    );
  }
}