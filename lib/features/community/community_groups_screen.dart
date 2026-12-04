// lib/features/community/community_groups_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/navigation/app_router.dart';
import '../../core/network/auth_storage.dart';
import 'models/community_model.dart';

class CommunityGroupsScreen extends StatefulWidget {
  const CommunityGroupsScreen({super.key});

  @override
  State<CommunityGroupsScreen> createState() => _CommunityGroupsScreenState();
}

class _CommunityGroupsScreenState extends State<CommunityGroupsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  // Mutable list so join state can update
  late List<CommunityModel> _communities;

  String _initials = 'U';
  final bool _hasUnreadNotifications = true;

  String _getInitials(String? name) {
    final trimmedName = name?.trim() ?? '';
    if (trimmedName.isEmpty) return 'U';

    final parts = trimmedName
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();

    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }

    return parts.first.substring(0, 1).toUpperCase();
  }

  Future<void> _loadUserInitials() async {
    final userName = await AuthStorage.getUserName();
    if (!mounted) return;

    setState(() {
      _initials = _getInitials(userName);
    });
  }

  @override
  void initState() {
    super.initState();
    _communities = _seedCommunities();
    _loadUserInitials();

    _searchController.addListener(() {
      setState(() => _query = _searchController.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CommunityModel> _seedCommunities() => [
    CommunityModel(
      id: '1',
      title: 'Clinical Professionals & Practitioners',
      description:
          'Clinicians, therapists, counselors, psychologists, and social workers.',
      memberCount: '1.8K Members',
      imageUrl:
          'https://images.unsplash.com/photo-1573497019940-1c28c88b4f3e?w=800&q=80',
    ),
    CommunityModel(
      id: '2',
      title: 'Behavioral Health Organization Leaders',
      description:
          'Agency owners, executive directors, program directors, and clinical leaders.',
      memberCount: '1.2K Members',
      imageUrl:
          'https://images.unsplash.com/photo-1521737711867-e3b97375f902?w=600',
    ),
    CommunityModel(
      id: '3',
      title: 'Integrated Care & Co-Occurring Conditions',
      description:
          'Healthcare professionals serving individuals with co-occurring mental health, substance use, and physical health conditions.',
      memberCount: '956 Members',
      imageUrl:
          'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=600',
    ),
    CommunityModel(
      id: '4',
      title: 'Underserved & High-Risk Communities',
      description:
          'Professionals supporting underserved and high-risk populations with complex needs.',
      memberCount: '1.4K Members',
      imageUrl:
          'https://images.unsplash.com/photo-1517048676732-d65bc937f952?w=800&q=80',
    ),
    CommunityModel(
      id: '5',
      title: 'Community Partners & Care Networks',
      description:
          'Nonprofits, social service providers, and community organizations.',
      memberCount: '1.1K Members',
      imageUrl:
          'https://images.unsplash.com/photo-1511632765486-a01980e01a18?w=600',
    ),
    CommunityModel(
      id: '6',
      title: 'Outreach Social Workers',
      description:
          'Social workers connecting individuals experiencing homelessness, substance use, mental health challenges, or crises with appropriate services and community resources.',
      memberCount: '892 Members',
      imageUrl:
          'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?w=800&q=80',
    ),
  ];
  List<CommunityModel> get _filtered {
    if (_query.isEmpty) return _communities;
    return _communities.where((c) {
      return c.title.toLowerCase().contains(_query) ||
          c.description.toLowerCase().contains(_query);
    }).toList();
  }

  // ---------- Navigations ----------
  void _openNotifications() {
    AppRouter.navigateToNotifications(context);
  }

  void _openProfile() {
    AppRouter.navigateToMyProfile(context);
  }

  void _onCreateDiscussion() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Create discussion coming soon')));
  }

  void _onViewAll() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('View all communities coming soon')));
  }

  void _openCommunity(CommunityModel community) {
    final id = int.tryParse(community.id);
    if (id == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Invalid community ID')));
      return;
    }
    AppRouter.navigateToCommunityDetails(context, id);
  }

  Future<void> _onJoin(CommunityModel community) async {
    // TODO: call join API — until then, optimistic UI update
    final idx = _communities.indexWhere((c) => c.id == community.id);
    if (idx == -1) return;

    setState(() {
      _communities[idx] = _communities[idx].copyWith(isJoined: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: true,
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _TopHeader(
              initials: _initials,
              hasUnread: _hasUnreadNotifications,
              onBellTap: _openNotifications,
              onAvatarTap: _openProfile,
            ),
          ),
          SliverToBoxAdapter(
            child: _TitleRow(onCreateDiscussion: _onCreateDiscussion),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 14),
              child: Text(
                'Connect with professionals, share experiences, access '
                'resources, and grow together in a supportive community.',
                style: AppTypography.style(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: AppColors.groupsGray500,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 18),
              child: _SearchField(controller: _searchController),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Explore Communities',
                      style: AppTypography.style(size: 14),
                    ),
                  ),
                  GestureDetector(
                    onTap: _onViewAll,
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'View All',
                          style: AppTypography.style(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.groupsTeal,
                          ),
                        ),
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
            ),
          ),
          if (_filtered.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Text(
                    'No communities match your search.',
                    style: AppTypography.style(color: AppColors.groupsGray500),
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.62,
                ),
                delegate: SliverChildBuilderDelegate((_, i) {
                  final c = _filtered[i];
                  return _CommunityCard(
                    community: c,
                    onTap: () => _openCommunity(c),
                    onJoin: () => _onJoin(c),
                  );
                }, childCount: _filtered.length),
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================
// Top header
// ============================================================
class _TopHeader extends StatelessWidget {
  final String initials;
  final bool hasUnread;
  final VoidCallback onBellTap;
  final VoidCallback onAvatarTap;

  const _TopHeader({
    required this.initials,
    required this.hasUnread,
    required this.onBellTap,
    required this.onAvatarTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 6),
      child: Row(
        children: [
          Image.asset(
            'assets/images/tlogo.png',
            height: 44,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => SizedBox(
              height: 44,
              width: 44,
              child: Icon(Icons.image_not_supported, size: 18),
            ),
          ),
          Spacer(),
          GestureDetector(
            onTap: onBellTap,
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 44,
              height: 44,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    Icons.notifications_none_rounded,
                    size: 26,
                    color: AppColors.groupsGray800,
                  ),
                  if (hasUnread)
                    Positioned(
                      top: 8,
                      right: 9,
                      child: Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: AppColors.likeRed,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(width: 4),
          GestureDetector(
            onTap: onAvatarTap,
            child: Container(
              width: 42,
              height: 42,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.primary, // Dark green background
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 2),
              ),
              child: Text(
                initials,
                style: AppTypography.style().copyWith(
                  color: AppColors.surface, // White text
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// Title + Create Discussion
// ============================================================

class _TitleRow extends StatelessWidget {
  final VoidCallback onCreateDiscussion;

  const _TitleRow({required this.onCreateDiscussion});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 6, 20, 8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 360;

          final titleSize = isNarrow ? 20.0 : 25.0;
          final btnHPadding = isNarrow ? 9.0 : 12.0;
          final btnTextSize = isNarrow ? 10.0 : 12.0;

          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  'Community Groups',
                  maxLines: 2,
                  softWrap: true,
                  overflow: TextOverflow.visible,
                  style: AppTypography.style(fontSize: titleSize),
                ),
              ),

              SizedBox(width: 8),

              GestureDetector(
                onTap: onCreateDiscussion,
                behavior: HitTestBehavior.opaque,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: btnHPadding,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.groupsTeal,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add, size: 14, color: AppColors.surface),
                      SizedBox(width: 4),
                      Text(
                        'Create Discussion',
                        style: AppTypography.style(fontSize: btnTextSize),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ============================================================
// Search field
// ============================================================
class _SearchField extends StatelessWidget {
  final TextEditingController controller;

  const _SearchField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.groupsSearchBg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 18, color: AppColors.groupsGray500),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              textAlignVertical: TextAlignVertical.center,
              style: AppTypography.style(size: 14),
              decoration: InputDecoration(
                hintText: 'Search communities by topic...',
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
            ),
          ),
          if (controller.text.isNotEmpty)
            IconButton(
              onPressed: controller.clear,
              icon: Icon(Icons.close_rounded, size: 16),
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(minWidth: 28, minHeight: 28),
              color: AppColors.groupsGray500,
            ),
        ],
      ),
    );
  }
}

// ============================================================
// Community card
// ============================================================
class _CommunityCard extends StatelessWidget {
  final CommunityModel community;
  final VoidCallback onTap;
  final VoidCallback onJoin;

  const _CommunityCard({
    required this.community,
    required this.onTap,
    required this.onJoin,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.groupsCardBorder),
          boxShadow: [
            BoxShadow(
              color: AppColors.textPrimaryOverlayFaint,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AspectRatio(
              aspectRatio: 1.55,
              child: Image.network(
                community.imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;

                  return Container(
                    color: AppColors.surfaceMint,
                    alignment: Alignment.center,
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.groupsTeal,
                      ),
                    ),
                  );
                },
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.surfaceMint,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    size: 30,
                    color: AppColors.groupsTeal,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      community.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.style(size: 14),
                    ),
                    SizedBox(height: 4),
                    Expanded(
                      child: Text(
                        community.description,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(size: 14),
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(
                      community.memberCount,
                      style: AppTypography.style(size: 14),
                    ),
                    SizedBox(height: 6),
                    SizedBox(
                      height: 28,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: onJoin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: community.isJoined
                              ? AppColors.groupsJoinedBg
                              : AppColors.surfaceMint,
                          foregroundColor: AppColors.groupsJoinText,
                          elevation: 0,
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              community.isJoined ? 'Joined' : 'Join',
                              style: AppTypography.style(size: 14),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward,
                              size: 12,
                              color: AppColors.groupsJoinText,
                            ),
                          ],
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
