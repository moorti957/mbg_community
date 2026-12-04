// lib/features/community/widgets/community_hero_banner.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';
import '../models/community_details_models.dart';

class CommunityHeroBanner extends StatelessWidget {
  final CommunityDetails community;
  final VoidCallback onJoinTap;

  const CommunityHeroBanner({
    super.key,
    required this.community,
    required this.onJoinTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14.0),
        child: Container(
          height: 190.0,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                AppColors.primaryGreenTint08,
                AppColors.primaryGreenTint02,
              ],
            ),
          ),
          child: Stack(
            children: [
              // Background image (right side)
              if (community.bannerImageUrl != null &&
                  community.bannerImageUrl!.isNotEmpty)
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  width: 360,
                  child: Image.asset(
                    'assets/images/community_banner.png',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        ColoredBox(color: AppColors.primaryGreenTint10),
                  ),
                ),

              // Gradient overlay for readability
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [
                        AppColors.surfaceOpacity95,
                        AppColors.surfaceOpacity85,
                        Colors.transparent,
                      ],
                      stops: [0.0, 0.35, 1.0],
                    ),
                  ),
                ),
              ),

              // Text content
              Positioned(
                left: 16.0,
                top: 16.0,
                right: 16.0,
                bottom: 16.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          community.category.toUpperCase(),
                          style: AppTypography.style(
                            color: AppColors.primaryGreen,
                          ),
                        ),
                        SizedBox(height: 6.0),
                        SizedBox(
                          width: 200,
                          child: Text(
                            community.name,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.style(
                              color: AppColors.darkGray,
                            ),
                          ),
                        ),
                        SizedBox(height: 8.0),
                        SizedBox(
                          width: 210,
                          child: Text(
                            community.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.bodyMedium(
                              fontSize: 12.0,
                              color: AppColors.mediumGray,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: _buildJoinButton(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildJoinButton() {
    return GestureDetector(
      onTap: onJoinTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: AppColors.primaryGreenBorder30, width: 1.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (community.isJoined) ...[
              Icon(Icons.check, color: AppColors.primaryGreen, size: 14.0),
              SizedBox(width: 4.0),
            ],
            Text(
              community.isJoined ? 'Joined' : 'Join',
              style: AppTypography.style(color: AppColors.primaryGreen),
            ),
          ],
        ),
      ),
    );
  }
}
