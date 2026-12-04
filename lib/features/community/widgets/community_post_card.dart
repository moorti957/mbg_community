// lib/features/community/widgets/community_post_card.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';
import '../models/community_details_models.dart';
import 'community_link_preview.dart';

/// Blue used for the "like" bubble in the pinned post's reaction stack.
Color _reactionBlue = AppColors.primary;

class CommunityPostCard extends StatelessWidget {
  final CommunityPost post;
  final VoidCallback onLikeTap;
  final VoidCallback onCommentTap;
  final VoidCallback onOverflowTap;

  const CommunityPostCard({
    super.key,
    required this.post,
    required this.onLikeTap,
    required this.onCommentTap,
    required this.onOverflowTap,
  });

  @override
  Widget build(BuildContext context) {
    final isPinned = post.isPinned;

    // Pinned post: rounded mint card.
    // Regular post: flat full-width row separated by a thin divider.
    final decoration = isPinned
        ? BoxDecoration(
            color: AppColors.primaryGreenTint05,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: AppColors.primaryGreenBorder20,
              width: 1.0,
            ),
          )
        : BoxDecoration(
            color: AppColors.surface,
            border: Border(
              bottom: BorderSide(color: AppColors.borderSubtle, width: 1.0),
            ),
          );

    return Container(
      margin: isPinned
          ? EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 4.0)
          : EdgeInsets.zero,
      padding: isPinned
          ? EdgeInsets.fromLTRB(14.0, 10.0, 8.0, 12.0)
          : EdgeInsets.fromLTRB(16.0, 14.0, 8.0, 14.0),
      decoration: decoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // "Pinned Post" label — overflow menu sits on this row for pinned.
          if (isPinned)
            Padding(
              padding: EdgeInsets.only(bottom: 6.0),
              child: Row(
                children: [
                  Icon(
                    Icons.push_pin,
                    size: 14.0,
                    color: AppColors.primaryGreen,
                  ),
                  SizedBox(width: 4.0),
                  Text(
                    'Pinned Post',
                    style: AppTypography.style(color: AppColors.primaryGreen),
                  ),
                  Spacer(),
                  _buildOverflowButton(),
                ],
              ),
            ),

          // Author row
          Padding(
            padding: EdgeInsets.only(right: 6.0),
            child: Row(
              children: [
                _buildAvatar(),
                SizedBox(width: 10.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              post.author.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.style(
                                color: AppColors.darkGray,
                              ),
                            ),
                          ),
                          if (post.author.isAdmin) ...[
                            SizedBox(width: 8.0),
                            _buildAdminBadge(),
                          ],
                        ],
                      ),
                      SizedBox(height: 2.0),
                      Text(
                        _formatPostTime(post.createdAt),
                        style: AppTypography.bodyMedium(
                          fontSize: 11.0,
                          color: AppColors.mediumGray,
                        ),
                      ),
                    ],
                  ),
                ),
                // Regular posts: overflow menu on the author row.
                if (!isPinned) _buildOverflowButton(),
              ],
            ),
          ),

          SizedBox(height: 8.0),

          // Text content (kept off the right edge where the menu sits)
          Padding(
            padding: EdgeInsets.only(right: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (post.title.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(bottom: 4.0),
                    child: Text(
                      post.title,
                      style: AppTypography.style(color: AppColors.darkGray),
                    ),
                  ),
                Text(
                  post.body,
                  style: AppTypography.style(
                    color: AppColors.darkGray,
                  ).copyWith(height: 1.35),
                ),

                // Optional image
                if (post.imageUrl != null && post.imageUrl!.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 10.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        post.imageUrl!,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => SizedBox.shrink(),
                      ),
                    ),
                  ),

                // Link preview
                if (post.linkPreview != null)
                  CommunityLinkPreviewCard(preview: post.linkPreview!),
              ],
            ),
          ),

          SizedBox(height: 10.0),

          // Engagement row
          Padding(
            padding: EdgeInsets.only(right: 8.0),
            child: isPinned
                ? _buildPinnedEngagement()
                : _buildRegularEngagement(),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Pieces
  // ---------------------------------------------------------------------

  Widget _buildAvatar() {
    final hasAvatar =
        post.author.avatarUrl != null && post.author.avatarUrl!.isNotEmpty;
    return CircleAvatar(
      radius: 20.0,
      backgroundColor: AppColors.primaryGreenTint15,
      backgroundImage: hasAvatar ? NetworkImage(post.author.avatarUrl!) : null,
      child: hasAvatar
          ? null
          : Icon(Icons.person, size: 20.0, color: AppColors.primaryGreen),
    );
  }

  Widget _buildAdminBadge() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.0, vertical: 2.5),
      decoration: BoxDecoration(
        color: AppColors.primaryGreenTint15,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Text(
        'Admin',
        style: AppTypography.style(color: AppColors.primaryGreen),
      ),
    );
  }

  Widget _buildOverflowButton() {
    return InkResponse(
      onTap: onOverflowTap,
      radius: 18.0,
      child: Padding(
        padding: EdgeInsets.all(4.0),
        child: Icon(Icons.more_vert, size: 20.0, color: AppColors.darkGray),
      ),
    );
  }

  /// Pinned: stacked heart + like bubbles with the total, comments on the
  /// right as plain text.
  Widget _buildPinnedEngagement() {
    return Row(
      children: [
        GestureDetector(
          onTap: onLikeTap,
          behavior: HitTestBehavior.opaque,
          child: Row(
            children: [
              SizedBox(
                width: 34.0,
                height: 20.0,
                child: Stack(
                  children: [
                    _reactionBubble(
                      icon: Icons.favorite,
                      color: AppColors.likeRed,
                      left: 0,
                    ),
                    _reactionBubble(
                      icon: Icons.thumb_up,
                      color: _reactionBlue,
                      left: 14.0,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 6.0),
              Text(
                '${post.likeCount}',
                style: AppTypography.bodyMedium(
                  fontSize: 12.0,
                  color: AppColors.mediumGray,
                ),
              ),
            ],
          ),
        ),
        Spacer(),
        GestureDetector(
          onTap: onCommentTap,
          behavior: HitTestBehavior.opaque,
          child: Text(
            _commentLabel(post.commentCount),
            style: AppTypography.bodyMedium(
              fontSize: 12.0,
              color: AppColors.mediumGray,
            ),
          ),
        ),
      ],
    );
  }

  Widget _reactionBubble({
    required IconData icon,
    required Color color,
    required double left,
  }) {
    return Positioned(
      left: left,
      top: 0,
      child: Container(
        width: 20.0,
        height: 20.0,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.surface, width: 1.5),
        ),
        child: Icon(icon, size: 10.0, color: AppColors.surface),
      ),
    );
  }

  /// Regular: heart + count, then comment icon + "N comments".
  Widget _buildRegularEngagement() {
    return Row(
      children: [
        GestureDetector(
          onTap: onLikeTap,
          behavior: HitTestBehavior.opaque,
          child: Row(
            children: [
              Icon(
                post.isLiked ? Icons.favorite : Icons.favorite_border,
                size: 17.0,
                color: post.isLiked ? AppColors.likeRed : AppColors.mediumGray,
              ),
              SizedBox(width: 5.0),
              Text(
                '${post.likeCount}',
                style: AppTypography.bodyMedium(
                  fontSize: 12.0,
                  color: AppColors.mediumGray,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 22.0),
        GestureDetector(
          onTap: onCommentTap,
          behavior: HitTestBehavior.opaque,
          child: Row(
            children: [
              Icon(
                Icons.chat_bubble_outline,
                size: 16.0,
                color: AppColors.mediumGray,
              ),
              SizedBox(width: 5.0),
              Text(
                _commentLabel(post.commentCount),
                style: AppTypography.bodyMedium(
                  fontSize: 12.0,
                  color: AppColors.mediumGray,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // Formatting
  // ---------------------------------------------------------------------

  String _commentLabel(int count) =>
      count == 1 ? '1 comment' : '$count comments';

  static final List<String> _months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  /// "Just now", "5 minutes ago", "2 hours ago", "3 days ago",
  /// then "Apr 10, 2025" for anything a week or older.
  String _formatPostTime(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) {
      return diff.inMinutes == 1
          ? '1 minute ago'
          : '${diff.inMinutes} minutes ago';
    }
    if (diff.inHours < 24) {
      return diff.inHours == 1 ? '1 hour ago' : '${diff.inHours} hours ago';
    }
    if (diff.inDays < 7) {
      return diff.inDays == 1 ? '1 day ago' : '${diff.inDays} days ago';
    }
    final local = date.toLocal();
    return '${_months[local.month - 1]} ${local.day}, ${local.year}';
  }
}
