// lib/features/videos/screens/videos_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/navigation/main_navigation.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/widgets/app_bottom_navigation.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import '../data/videos_mock_data.dart';
import '../models/video_model.dart';
import '../widgets/video_card.dart';
import '../widgets/video_category_chips.dart';
import 'video_detail_screen.dart';

class VideosScreen extends StatefulWidget {
  /// When true (default), shows a back arrow in the header.
  /// Set to false when this screen is displayed as a root tab
  /// from bottom navigation (no back stack).
  final bool showBackButton;
  final bool showBottomNavigation;

  const VideosScreen({
    super.key,
    this.showBackButton = true,
    this.showBottomNavigation = true,
  });
  @override
  State<VideosScreen> createState() => _VideosScreenState();
}

class _VideosScreenState extends State<VideosScreen> {
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';
  late List<VideoModel> _videos;
  bool _bookmarkFilterActive = false;

  static final _categories = [
    'All',
    'Community',
    'Wellness',
    'Learning',
    'Case Studies',
  ];

  @override
  void initState() {
    super.initState();
    _videos = List.of(VideosMockData.videos);
    _searchCtrl.addListener(() {
      setState(() => _searchQuery = _searchCtrl.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<VideoModel> get _visibleVideos {
    List<VideoModel> base = _videos;

    if (_bookmarkFilterActive) {
      base = base.where((v) => v.isBookmarked).toList();
    }

    if (_selectedCategory != 'All') {
      base = base.where((v) => v.category == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      base = base.where((v) {
        return v.title.toLowerCase().contains(_searchQuery) ||
            v.description.toLowerCase().contains(_searchQuery) ||
            v.category.toLowerCase().contains(_searchQuery);
      }).toList();
    }

    return base;
  }

  void _toggleBookmark(VideoModel video) {
    setState(() {
      _videos = _videos
          .map(
            (v) => v.id == video.id
            ? v.copyWith(isBookmarked: !v.isBookmarked)
            : v,
      )
          .toList();
    });
  }

  void _toggleBookmarkFilter() {
    setState(() => _bookmarkFilterActive = !_bookmarkFilterActive);
  }

  void _openVideo(VideoModel video) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => VideoDetailScreen(video: video)),
    );
  }

  /// Reuses the existing `MainNavigation(initialIndex: ...)` pattern
  /// (same one used by `AppRouter.home`). More (4) pops back to the
  /// shell; other tabs replace the route with the shell at that index.
  void _onBottomNavTap(BuildContext context, int index) {
    if (index == 4) {
      Navigator.of(context).popUntil((route) => route.isFirst);
      return;
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => MainNavigation(initialIndex: index)),
          (route) => false,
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

    final videos = _visibleVideos;
    // Left / right gap shared with MbgAppHeader so everything lines up.
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ---------- APP BAR (shared, same as every screen) ----------
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  edge,
                  MbgAppHeader.screenTop * hu,
                  edge,
                  0,
                ),
                child: MbgAppHeader(
                  title: 'Videos',
                  showBack: widget.showBackButton,
                  onBack: () => AppRouter.goBack(context),
                  onBell: () => AppRouter.navigateToNotifications(context),
                  onProfile: () => AppRouter.navigateToMyProfile(context),
                ),
              ),
            ),
            SliverToBoxAdapter(child: _buildIntro(edge, hu)),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(edge, 12, edge, 0),
                child: _buildSearchBar(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 12, bottom: 4),
                child: VideoCategoryChips(
                  categories: _categories,
                  selectedCategory: _selectedCategory,
                  onSelected: (cat) => setState(() => _selectedCategory = cat),
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 10)),
            if (videos.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 60),
                  child: Center(
                    child: Text(
                      'No videos match your search.',
                      style: AppTypography.style(size: 14),
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: EdgeInsets.fromLTRB(edge, 0, edge, 24),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((_, i) {
                    final v = videos[i];
                    return VideoCard(
                      video: v,
                      onTap: () => _openVideo(v),
                      onBookmark: () => _toggleBookmark(v),
                    );
                  }, childCount: videos.length),
                ),
              ),
          ],
        ),
      ),
      // ── Bottom navigation ──
      // Shown ONLY when this screen is pushed as a route (showBackButton).
      // When rendered as a root tab (showBackButton == false), the parent
      // shell already provides the nav bar, so we pass null to avoid
      // nesting two.
      bottomNavigationBar: widget.showBottomNavigation
          ? AppBottomNavigation(
        currentIndex: 4,
        onTap: (index) => _onBottomNavTap(context, index),
      )
          : null,
    );
  }

  // =====================================================
  // INTRO (subtitle under the shared app bar)
  // Title + back + bell + profile now live in MbgAppHeader.
  // =====================================================
  Widget _buildIntro(double edge, double hu) {
    return Padding(
      padding: EdgeInsets.fromLTRB(edge, 10 * hu, edge, 0),
      child: Text(
        'Expert insights and resources for behavioral health professionals.',
        style: AppTypography.style().copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          height: 1.4,
          color: AppColors.textBody,
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 44,
      padding: EdgeInsets.only(left: 12, right: 7),
      decoration: BoxDecoration(
        color: AppColors.searchFieldBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.searchFieldBorder, width: 1),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 20, color: AppColors.textSecondary),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchCtrl,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: 'Search videos, topics or keywords...',
                hintStyle: AppTypography.style(size: 14),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: AppTypography.style(size: 14),
            ),
          ),
          if (_searchCtrl.text.isNotEmpty)
            GestureDetector(
              onTap: () => _searchCtrl.clear(),
              child: Icon(
                Icons.close_rounded,
                size: 18,
                color: AppColors.textSecondary,
              ),
            ),
          // Saved-videos filter (was in the old header).
          SizedBox(width: 8),
          Tooltip(
            message: 'Saved videos',
            child: Material(
              color: _bookmarkFilterActive
                  ? AppColors.primary
                  : AppColors.primaryBg,
              shape: CircleBorder(),
              child: InkWell(
                customBorder: CircleBorder(),
                onTap: _toggleBookmarkFilter,
                child: SizedBox(
                  width: 30,
                  height: 30,
                  child: Icon(
                    _bookmarkFilterActive
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    size: 17,
                    color: _bookmarkFilterActive
                        ? AppColors.surface
                        : AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}