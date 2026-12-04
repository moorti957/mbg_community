// lib/features/videos/screens/video_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:share_plus/share_plus.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import '../data/videos_mock_data.dart';
import '../models/video_model.dart';
import '../widgets/related_video_card.dart';
import '../widgets/video_action_bar.dart';
import '../widgets/video_description.dart';
import '../widgets/video_player_widget.dart';

class VideoDetailScreen extends StatefulWidget {
  final VideoModel video;

  const VideoDetailScreen({super.key, required this.video});

  @override
  State<VideoDetailScreen> createState() => _VideoDetailScreenState();
}

class _VideoDetailScreenState extends State<VideoDetailScreen> {
  late VideoModel _video;

  @override
  void initState() {
    super.initState();
    _video = widget.video;
  }

  // Extract YouTube video ID from a URL, or return the raw string if it's already an ID
  String _youtubeIdFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      if (uri.host.contains('youtube.com')) {
        return uri.queryParameters['v'] ?? '';
      }
      if (uri.host.contains('youtu.be')) {
        return uri.pathSegments.isNotEmpty ? uri.pathSegments.first : '';
      }
      return url;
    } catch (_) {
      return url;
    }
  }

  void _toggleLike() {
    setState(() {
      _video = _video.copyWith(isLiked: !_video.isLiked);
    });
  }

  void _toggleBookmark() {
    setState(() {
      _video = _video.copyWith(isBookmarked: !_video.isBookmarked);
    });
  }

  Future<void> _handleShare() async {
    final text = '${_video.title}\n${_video.videoUrl}';
    await Share.share(text, subject: _video.title);
  }

  void _handleOverflow() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.bookmark_border,
                color: AppColors.textPrimary,
              ),
              title: Text(
                _video.isBookmarked ? 'Remove from saved' : 'Save video',
                style: AppTypography.style(size: 14),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _toggleBookmark();
              },
            ),
            ListTile(
              leading: Icon(Icons.share_outlined, color: AppColors.textPrimary),
              title: Text('Share video', style: AppTypography.style(size: 14)),
              onTap: () {
                Navigator.pop(ctx);
                _handleShare();
              },
            ),
            ListTile(
              leading: Icon(
                Icons.flag_outlined,
                color: AppColors.destructiveRed,
              ),
              title: Text(
                'Report',
                style: AppTypography.style(color: AppColors.destructiveRed),
              ),
              onTap: () {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Report submitted'),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _openRelatedVideo(VideoModel related) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => VideoDetailScreen(video: related)),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.background,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    final relatedVideos = VideosMockData.videos
        .where((v) => v.id != _video.id)
        .toList();

    // Left / right gap shared with MbgAppHeader so everything lines up.
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // ---------- APP BAR (shared, same as every screen) ----------
            Padding(
              padding: EdgeInsets.fromLTRB(
                edge,
                MbgAppHeader.screenTop * hu,
                edge,
                12 * hu,
              ),
              child: MbgAppHeader(
                title: 'Video',
                onBack: () => AppRouter.goBack(context),
                onBell: () => AppRouter.navigateToNotifications(context),
                onProfile: () => AppRouter.navigateToMyProfile(context),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.viewPaddingOf(context).bottom + 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ============ VIDEO PLAYER ============
                    VideoPlayerWidget(
                      videoId: _youtubeIdFromUrl(_video.videoUrl),
                      thumbnailUrl: _video.thumbnailUrl,
                      duration: _video.duration,
                    ),
                    SizedBox(height: 16),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: edge),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title + more menu (save / share / report).
                          // The more button was in the old app bar.
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  _video.title,
                                  style: AppTypography.style(size: 14),
                                ),
                              ),
                              SizedBox(width: 8),
                              Material(
                                color: AppColors.primaryBg,
                                shape: CircleBorder(),
                                child: InkWell(
                                  customBorder: CircleBorder(),
                                  onTap: _handleOverflow,
                                  child: SizedBox(
                                    width: 30,
                                    height: 30,
                                    child: Icon(
                                      Icons.more_vert_rounded,
                                      size: 18,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6),

                          // Meta
                          Text(
                            ' ${_video.publishedDate}',
                            style: AppTypography.style(size: 14),
                          ),
                          SizedBox(height: 16),

                          // Action bar
                          VideoActionBar(
                            isLiked: _video.isLiked,
                            isBookmarked: _video.isBookmarked,
                            onLike: _toggleLike,
                            onSave: _toggleBookmark,
                            onShare: _handleShare,
                          ),
                          SizedBox(height: 12),

                          // Divider
                          Container(height: 1, color: AppColors.loginInputBorder),
                          SizedBox(height: 16),

                          // Description
                          VideoDescription(
                            title: 'Description',
                            description: _video.description,
                          ),
                          SizedBox(height: 20),

                          // Related videos header
                          Text(
                            'Related Videos',
                            style: AppTypography.style(size: 14),
                          ),
                          SizedBox(height: 12),
                        ],
                      ),
                    ),

                    // Related videos list
                    ...relatedVideos.map(
                          (v) => Padding(
                        padding: EdgeInsets.fromLTRB(edge, 0, edge, 12),
                        child: RelatedVideoCard(
                          video: v,
                          onTap: () => _openRelatedVideo(v),
                        ),
                      ),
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
}