import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';

import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';

class CommunityPostComposer extends StatelessWidget {
  final String? currentUserAvatarUrl;
  final VoidCallback onTap;
  final VoidCallback onPhotoTap;
  final VoidCallback onLinkTap;

  const CommunityPostComposer({
    super.key,
    this.currentUserAvatarUrl,
    required this.onTap,
    required this.onPhotoTap,
    required this.onLinkTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(4, 4, 4, 4),
      padding: EdgeInsets.fromLTRB(6, 6, 6, 6),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary, width: 0.8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(right: 4, left: 0),
                child: CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.primaryGreenTint15,
                  backgroundImage: AssetImage('assets/images/profile.png'),
                ),
              ),

              SizedBox(width: 8),

              Expanded(
                child: GestureDetector(
                  onTap: onTap,
                  behavior: HitTestBehavior.opaque,
                  child: Container(
                    height: 37,
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    alignment: Alignment.centerLeft,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Text(
                      'Share your thoughts, question or experience...',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodyMedium(
                        fontSize: 13,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          Padding(
            padding: EdgeInsets.only(left: 49),
            child: Row(
              children: [
                _buildAction(Icons.image_outlined, 'Photo', onPhotoTap),
                SizedBox(width: 7),
                _buildAction(Icons.attach_file_rounded, 'Link', onLinkTap),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAction(IconData icon, String label, VoidCallback onTap) {
    return Material(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: AppColors.primary),
              SizedBox(width: 4),
              Text(
                label,
                style: AppTypography.bodyMedium(
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
