// lib/features/community/widgets/community_link_preview_card.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';
import '../models/community_details_models.dart';

class CommunityLinkPreviewCard extends StatelessWidget {
  final CommunityLinkPreview preview;
  final VoidCallback? onTap;

  const CommunityLinkPreviewCard({
    super.key,
    required this.preview,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(top: 8.0),
        decoration: BoxDecoration(
          color: AppColors.loginBackground,
          borderRadius: BorderRadius.circular(8.0),
          border: Border.all(color: AppColors.borderSubtle, width: 1.0),
        ),
        child: Row(
          children: [
            if (preview.imageUrl != null && preview.imageUrl!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.horizontal(
                  left: Radius.circular(8.0),
                ),
                child: Image.network(
                  preview.imageUrl!,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 80,
                    height: 80,
                    color: AppColors.imageFallbackSoftBg,
                    child: Icon(Icons.image, color: AppColors.mediumGray),
                  ),
                ),
              ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (preview.title != null && preview.title!.isNotEmpty)
                      Text(
                        preview.title!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodyMedium(
                          fontSize: 12.0,
                          fontWeight: FontWeight.w600,
                          color: AppColors.darkGray,
                        ),
                      ),
                    if (preview.description != null &&
                        preview.description!.isNotEmpty)
                      Padding(
                        padding: EdgeInsets.only(top: 2.0),
                        child: Text(
                          preview.description!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bodyMedium(
                            fontSize: 11.0,
                            color: AppColors.mediumGray,
                          ),
                        ),
                      ),
                    SizedBox(height: 4.0),
                    Row(
                      children: [
                        Icon(
                          Icons.link,
                          size: 12.0,
                          color: AppColors.primaryGreen,
                        ),
                        SizedBox(width: 4.0),
                        Flexible(
                          child: Text(
                            preview.domain,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.bodyMedium(
                              fontSize: 11.0,
                              color: AppColors.primaryGreen,
                            ),
                          ),
                        ),
                      ],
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
