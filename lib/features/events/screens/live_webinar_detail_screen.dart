// lib/features/events/screens/live_webinar_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

import '../../../core/navigation/app_router.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';

class LiveWebinarDetailScreen extends StatefulWidget {
  final String? videoId;
  final String title;
  final String dateLabel;
  final String timeLabel;
  final String speakerName;
  final String speakerProfession;
  final String speakerOrganization;
  final String speakerAvatarUrl;

  const LiveWebinarDetailScreen({
    super.key,
    this.videoId = 'dQw4w9WgXcQ', // replace with your real YouTube Live ID
    this.title = 'Culturally Responsive Care in Behavioral Health',
    this.dateLabel = 'Nov 09, 2026',
    this.timeLabel = '10:00 AM – 12:00 PM (EST)',
    this.speakerName = 'Dr. Angela Moore',
    this.speakerProfession = 'Clinical Psychologist',
    this.speakerOrganization = 'Mills Berry Giles PLLC',
    this.speakerAvatarUrl =
        'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?w=200&q=80',
  });

  @override
  State<LiveWebinarDetailScreen> createState() =>
      _LiveWebinarDetailScreenState();
}

class _LiveWebinarDetailScreenState extends State<LiveWebinarDetailScreen> {
  late final YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController.fromVideoId(
      videoId: widget.videoId ?? 'dQw4w9WgXcQ',
      autoPlay: false,
      params: YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
        mute: false,
        loop: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  // =====================================================
  // ACTIONS
  // =====================================================
  void _handleShare() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Share: ${widget.title}'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  void _handleSpeakerTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening ${widget.speakerName}\'s profile'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  void _handleViewAllWebinars() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('All webinars — coming soon'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  void _handleUpcomingTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Building Healthier Habits — coming soon'),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  // =====================================================
  // BUILD
  // =====================================================
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.background,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 22, color: AppColors.textPrimary),
          onPressed: () => AppRouter.goBack(context),
        ),
        title: Text(
          'Live Webinar',
          style: AppTypography.style().copyWith(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.ios_share, size: 20, color: AppColors.textPrimary),
            onPressed: _handleShare,
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ============ YouTube player (no margins) ============
              AspectRatio(
                aspectRatio: 16 / 9,
                child: YoutubePlayer(
                  controller: _controller,
                  aspectRatio: 16 / 9,
                ),
              ),

              // ============ Content ============
              Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      widget.title,
                      style: AppTypography.style().copyWith(
                        fontSize: 21,
                        height: 1.3,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 8),

                    // Metadata (date + time + pill) — grouped tightly
                    _buildMetaRow(
                      Icons.calendar_today_outlined,
                      widget.dateLabel,
                    ),
                    SizedBox(height: 4),
                    _buildMetaRow(Icons.access_time, widget.timeLabel),
                    SizedBox(height: 10),

                    // Online Event pill
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.mint,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.videocam_outlined,
                            size: 13,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Online Event (YouTube Live)',
                            style: AppTypography.style(size: 14),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 14),

                    // Speaker card
                    _buildSpeakerCard(),
                    SizedBox(height: 16),

                    // About section
                    Text(
                      'About This Webinar',
                      style: AppTypography.style().copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Join our expert panel for a live discussion on culturally '
                      'responsive care, practical strategies, and real-world '
                      'examples to support better outcomes in behavioral health.',
                      style: AppTypography.style().copyWith(
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                    SizedBox(height: 16),

                    // Three features
                    _buildFeatureRow(),
                    SizedBox(height: 14),

                    // Info banner
                    _buildInfoBanner(),
                    SizedBox(height: 18),

                    // Upcoming Webinars
                    _buildUpcomingHeader(),
                    SizedBox(height: 8),
                    _buildUpcomingCard(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // META ROW
  // =====================================================
  Widget _buildMetaRow(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 13, color: AppColors.textSecondary),
        SizedBox(width: 6),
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
  // SPEAKER CARD
  // =====================================================
  Widget _buildSpeakerCard() {
    return GestureDetector(
      onTap: _handleSpeakerTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.webinarCardBorder, width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.mint,
                image: DecorationImage(
                  image: NetworkImage(widget.speakerAvatarUrl),
                  fit: BoxFit.cover,
                  onError: (_, __) {},
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.speakerName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(size: 14),
                  ),
                  SizedBox(height: 2),
                  Text(
                    widget.speakerProfession,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(size: 14),
                  ),
                  Text(
                    widget.speakerOrganization,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(size: 14),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 20, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // THREE FEATURES ROW
  // =====================================================
  Widget _buildFeatureRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildFeatureItem(
            icon: Icons.people_outline,
            label: 'Live Q&A\nSession',
          ),
        ),
        _verticalSeparator(),
        Expanded(
          child: _buildFeatureItem(
            icon: Icons.description_outlined,
            label: 'Practical\nTools',
          ),
        ),
        _verticalSeparator(),
        Expanded(
          child: _buildFeatureItem(
            icon: Icons.groups_outlined,
            label: 'Expert\nPanel',
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureItem({required IconData icon, required String label}) {
    return Column(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.mint,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 20, color: AppColors.primary),
        ),
        SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.style(size: 14),
        ),
      ],
    );
  }

  Widget _verticalSeparator() {
    return Container(
      width: 1,
      height: 46,
      margin: EdgeInsets.only(top: 2),
      color: AppColors.webinarCardBorder,
    );
  }

  // =====================================================
  // INFO BANNER
  // =====================================================
  Widget _buildInfoBanner() {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.mint,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary.withOpacity(0.3),
                width: 1.5,
              ),
            ),
            child: Icon(
              Icons.lightbulb_outline,
              size: 15,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Engage live, ask questions, and connect with professionals '
              'from across the field.',
              style: AppTypography.style(size: 14),
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // UPCOMING HEADER
  // =====================================================
  Widget _buildUpcomingHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Upcoming Webinars',
          style: AppTypography.style().copyWith(fontWeight: FontWeight.w800),
        ),
        GestureDetector(
          onTap: _handleViewAllWebinars,
          behavior: HitTestBehavior.opaque,
          child: Row(
            children: [
              Text('View All', style: AppTypography.style(size: 14)),
              SizedBox(width: 2),
              Icon(Icons.arrow_forward, size: 13, color: AppColors.primary),
            ],
          ),
        ),
      ],
    );
  }

  // =====================================================
  // UPCOMING CARD
  // =====================================================
  Widget _buildUpcomingCard() {
    return GestureDetector(
      onTap: _handleUpcomingTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.webinarCardBorder, width: 1),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                width: 56,
                height: 56,
                child: Image.network(
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: AppColors.mint,
                    child: Icon(
                      Icons.image_outlined,
                      size: 22,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 11,
                        color: AppColors.textSecondary,
                      ),
                      SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          'Nov 11, 2026',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.style(size: 14),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 2),
                  Text(
                    '2:00 PM – 3:00 PM (EST)',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(size: 14),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Building Healthier Habits',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(size: 14),
                  ),
                ],
              ),
            ),
            SizedBox(width: 6),
            Icon(Icons.chevron_right, size: 20, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
