// lib/features/videos/widgets/video_action_bar.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';

class VideoActionBar extends StatelessWidget {
  final bool isLiked;
  final bool isBookmarked;
  final VoidCallback onLike;
  final VoidCallback onSave;
  final VoidCallback onShare;

  const VideoActionBar({
    super.key,
    required this.isLiked,
    required this.isBookmarked,
    required this.onLike,
    required this.onSave,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildAction(
            icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
            label: isLiked ? 'Liked' : 'Like',
            isActive: isLiked,
            onTap: onLike,
          ),
        ),
        Expanded(
          child: _buildAction(
            icon: isBookmarked ? Icons.bookmark : Icons.bookmark_border,
            label: isBookmarked ? 'Saved' : 'Save',
            isActive: isBookmarked,
            onTap: onSave,
          ),
        ),
        Expanded(
          child: _buildAction(
            icon: Icons.share_outlined,
            label: 'Share',
            isActive: false,
            onTap: onShare,
          ),
        ),
      ],
    );
  }

  Widget _buildAction({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    final color = isActive ? AppColors.primary : AppColors.textPrimary;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            Icon(icon, size: 22, color: color),
            SizedBox(height: 4),
            Text(label, style: AppTypography.style(size: 14, color: color)),
          ],
        ),
      ),
    );
  }
}
