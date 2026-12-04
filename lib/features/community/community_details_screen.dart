// lib/features/community/community_details_screen.dart
import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/network/auth_storage.dart';
import '../../core/navigation/app_router.dart';
import 'data/community_mock_data.dart';
import 'models/community_details_models.dart';
import 'services/community_api_service.dart';
import 'widgets/community_hero_banner.dart';
import 'widgets/community_details_tabs.dart';
import 'widgets/community_discussion_tab.dart';
import 'widgets/community_tab_views.dart';

// =====================================================
// 🚩 MOCK MODE FLAG
// Set to `false` when backend is ready to fetch real data.
// =====================================================
bool kUseMockCommunityData = true;

class CommunityDetailsScreen extends StatefulWidget {
  final int communityId;

  const CommunityDetailsScreen({super.key, required this.communityId});

  @override
  State<CommunityDetailsScreen> createState() => _CommunityDetailsScreenState();
}

class _CommunityDetailsScreenState extends State<CommunityDetailsScreen> {
  final CommunityApiService _service = CommunityApiService();

  bool _isLoading = true;
  String? _errorMessage;
  CommunityDetails? _community;
  int _selectedTab = 0;

  final List<String> _tabs = [
    'Discussion',
    'Resources',
    'Events',
    'Members',
    'About',
  ];

  @override
  void initState() {
    super.initState();
    _loadCommunity();
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  // =====================================================
  // LOAD — mock OR API
  // =====================================================
  Future<void> _loadCommunity() async {
    // ---------- MOCK MODE ----------
    if (kUseMockCommunityData) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
      await Future.delayed(Duration(milliseconds: 350));
      if (!mounted) return;
      setState(() {
        _community = CommunityMockData.sample;
        _isLoading = false;
      });
      return;
    }

    // ---------- REAL API MODE ----------
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final token = await AuthStorage.getToken();
      if (token == null || token.isEmpty) {
        setState(() {
          _isLoading = false;
          _errorMessage = 'Session expired. Please log in again.';
        });
        return;
      }

      final response = await _service.getCommunityDetails(
        token: token,
        communityId: widget.communityId,
      );

      if (!mounted) return;

      if (response.success && response.data != null) {
        final data = response.data!['data'] as Map<String, dynamic>?;
        if (data == null) {
          setState(() {
            _isLoading = false;
            _errorMessage = 'Invalid community data.';
          });
          return;
        }
        setState(() {
          _community = CommunityDetails.fromJson(data);
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = response.message.isNotEmpty
              ? response.message
              : 'Failed to load community.';
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Something went wrong. Please try again.';
      });
    }
  }

  // =====================================================
  // JOIN — local in mock mode, API in real mode
  // =====================================================
  Future<void> _handleJoinTap() async {
    if (_community == null) return;

    if (kUseMockCommunityData) {
      setState(() {
        _community = CommunityDetails(
          id: _community!.id,
          name: _community!.name,
          category: _community!.category,
          description: _community!.description,
          bannerImageUrl: _community!.bannerImageUrl,
          memberCount: _community!.isJoined
              ? _community!.memberCount - 1
              : _community!.memberCount + 1,
          isJoined: !_community!.isJoined,
          isAdmin: _community!.isAdmin,
          posts: _community!.posts,
          resources: _community!.resources,
          events: _community!.events,
          members: _community!.members,
        );
      });
      _showSnack(_community!.isJoined ? 'Joined community' : 'Left community');
      return;
    }

    if (_community!.isJoined) return;

    final token = await AuthStorage.getToken();
    if (token == null) return;

    final response = await _service.joinCommunity(
      token: token,
      communityId: widget.communityId,
    );

    if (response.success) {
      await _loadCommunity();
    } else {
      if (!mounted) return;
      _showSnack(response.message);
    }
  }

  // =====================================================
  // SHARE / OVERFLOW
  // =====================================================
  void _handleShare() {
    _showSnack('Share: ${_community?.name ?? "Community"}');
  }

  void _handleOverflow() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _sheetTile(Icons.share_outlined, 'Share community', () {
              Navigator.pop(ctx);
              _handleShare();
            }),
            _sheetTile(Icons.flag_outlined, 'Report community', () {
              Navigator.pop(ctx);
              _showSnack('Report submitted.');
            }),
            _sheetTile(
              Icons.notifications_off_outlined,
              'Mute notifications',
              () {
                Navigator.pop(ctx);
                _showSnack('Community muted.');
              },
            ),
            if (_community?.isJoined == true)
              _sheetTile(Icons.exit_to_app, 'Leave community', () {
                Navigator.pop(ctx);
                _showSnack('Left community.');
              }, isDestructive: true),
            SizedBox(height: 8.0),
          ],
        ),
      ),
    );
  }

  Widget _sheetTile(
    IconData icon,
    String label,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    final color = isDestructive ? AppColors.destructiveRed : AppColors.darkGray;
    return ListTile(
      leading: Icon(icon, color: color, size: 20.0),
      title: Text(
        label,
        style: AppTypography.bodyMedium(fontSize: 14.0, color: color),
      ),
      onTap: onTap,
    );
  }

  void _showSnack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: AppColors.primaryGreen),
    );
  }

  // =====================================================
  // DISCUSSION INTERACTIONS (local only in mock mode)
  // =====================================================
  void _handleCompose() => _showSnack('Post composer coming soon');
  void _handlePhoto() => _showSnack('Photo attachment');
  void _handleLink() => _showSnack('Link attachment');

  void _handleLike(CommunityPost post) {
    if (_community == null) return;

    final updatedPosts = _community!.posts.map((p) {
      if (p.id != post.id) return p;
      final newLiked = !p.isLiked;
      return CommunityPost(
        id: p.id,
        author: p.author,
        title: p.title,
        body: p.body,
        createdAt: p.createdAt,
        isPinned: p.isPinned,
        likeCount: newLiked ? p.likeCount + 1 : p.likeCount - 1,
        commentCount: p.commentCount,
        isLiked: newLiked,
        linkPreview: p.linkPreview,
        imageUrl: p.imageUrl,
      );
    }).toList();

    setState(() {
      _community = CommunityDetails(
        id: _community!.id,
        name: _community!.name,
        category: _community!.category,
        description: _community!.description,
        bannerImageUrl: _community!.bannerImageUrl,
        memberCount: _community!.memberCount,
        isJoined: _community!.isJoined,
        isAdmin: _community!.isAdmin,
        posts: updatedPosts,
        resources: _community!.resources,
        events: _community!.events,
        members: _community!.members,
      );
    });
  }

  void _handleComment(CommunityPost post) {
    _showSnack('Comments for ${post.author.name}');
  }

  void _handlePostOverflow(CommunityPost post) {
    _showSnack('Post options');
  }

  void _handleResourceTap(CommunityResource r) {
    _showSnack('Opening ${r.title}');
  }

  void _handleEventTap(CommunityEvent e) {
    _showSnack('Opening ${e.title}');
  }

  void _handleMemberTap(CommunityMember m) {
    _showSnack('Opening profile of ${m.name}');
  }

  // =====================================================
  // BUILD
  // =====================================================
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
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_ios_new,
          color: AppColors.darkGray,
          size: 20.0,
        ),
        onPressed: () => AppRouter.goBack(context),
      ),

      // Title back icon ke side mein rahega
      title: Text(
        'Community Details',
        style: AppTypography.style(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.darkGray,
        ),
      ),
      centerTitle: false,

      actions: [
        IconButton(
          icon: Icon(
            Icons.share_outlined,
            color: AppColors.darkGray,
            size: 20.0,
          ),
          onPressed: _handleShare,
        ),
        IconButton(
          icon: Icon(Icons.more_vert, color: AppColors.darkGray, size: 20.0),
          onPressed: _handleOverflow,
        ),
      ],

      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.0),
        child: SizedBox(
          height: 1.0,
          child: ColoredBox(color: AppColors.borderSubtle),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryGreen),
        ),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline,
                size: 48.0,
                color: AppColors.mediumGray,
              ),
              SizedBox(height: 12.0),
              Text(
                _errorMessage!,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium(
                  fontSize: 14.0,
                  color: AppColors.darkGray,
                ),
              ),
              SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: _loadCommunity,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  foregroundColor: AppColors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final c = _community!;

    return Column(
      children: [
        Expanded(
          child: NestedScrollView(
            headerSliverBuilder: (context, _) => [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    CommunityHeroBanner(
                      community: c,
                      onJoinTap: _handleJoinTap,
                    ),
                    CommunityDetailsTabs(
                      tabs: _tabs,
                      selectedIndex: _selectedTab,
                      onTabChanged: (i) => setState(() => _selectedTab = i),
                    ),
                  ],
                ),
              ),
            ],
            body: _buildTabContent(c),
          ),
        ),
      ],
    );
  }

  Widget _buildTabContent(CommunityDetails c) {
    switch (_selectedTab) {
      case 0:
        return SingleChildScrollView(
          child: CommunityDiscussionTab(
            community: c,
            onCompose: _handleCompose,
            onPhotoTap: _handlePhoto,
            onLinkTap: _handleLink,
            onLike: _handleLike,
            onComment: _handleComment,
            onOverflow: _handlePostOverflow,
          ),
        );
      case 1:
        return CommunityResourcesTab(
          resources: c.resources,
          onTap: _handleResourceTap,
        );
      case 2:
        return CommunityEventsTab(events: c.events, onTap: _handleEventTap);
      case 3:
        return CommunityMembersTab(members: c.members, onTap: _handleMemberTap);
      case 4:
      default:
        return CommunityAboutTab(community: c);
    }
  }
}
