// lib/features/community/widgets/community_discussion_tab.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../models/community_details_models.dart';
import 'community_post_composer.dart';
import 'community_post_card.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';

class CommunityDiscussionTab extends StatelessWidget {
  final CommunityDetails community;
  final VoidCallback onCompose;
  final VoidCallback onPhotoTap;
  final VoidCallback onLinkTap;
  final void Function(CommunityPost) onLike;
  final void Function(CommunityPost) onComment;
  final void Function(CommunityPost) onOverflow;

  const CommunityDiscussionTab({
    super.key,
    required this.community,
    required this.onCompose,
    required this.onPhotoTap,
    required this.onLinkTap,
    required this.onLike,
    required this.onComment,
    required this.onOverflow,
  });

  @override
  Widget build(BuildContext context) {
    // Pinned first, then others
    final pinned = community.posts.where((p) => p.isPinned).toList();
    final regular = community.posts.where((p) => !p.isPinned).toList();

    return Column(
      children: [
        CommunityPostComposer(
          onTap: onCompose,
          onPhotoTap: onPhotoTap,
          onLinkTap: onLinkTap,
        ),
        ...pinned.map(
          (post) => CommunityPostCard(
            post: post,
            onLikeTap: () => onLike(post),
            onCommentTap: () => onComment(post),
            onOverflowTap: () => onOverflow(post),
          ),
        ),
        ...regular.map(
          (post) => CommunityPostCard(
            post: post,
            onLikeTap: () => onLike(post),
            onCommentTap: () => onComment(post),
            onOverflowTap: () => onOverflow(post),
          ),
        ),
        if (community.posts.isEmpty)
          Padding(
            padding: EdgeInsets.all(32.0),
            child: Center(
              child: Text(
                'No posts yet. Be the first to share!',
                style: AppTypography.bodyMedium(
                  fontSize: 13.0,
                  color: AppColors.mediumGray,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
