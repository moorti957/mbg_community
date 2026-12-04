import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../../../core/theme/color_themes.dart';

class AttendeeAvatarStack extends StatelessWidget {
  final List<String> imageUrls;
  final String countLabel;
  final double avatarSize;
  final double overlap;

  const AttendeeAvatarStack({
    super.key,
    required this.imageUrls,
    required this.countLabel,
    this.avatarSize = 22.0,
    this.overlap = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    final displayUrls = imageUrls.take(3).toList();
    final rowWidth =
        (displayUrls.length * avatarSize) -
        ((displayUrls.length - 1) * overlap);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: rowWidth,
          height: avatarSize,
          child: Stack(
            children: List.generate(displayUrls.length, (i) {
              return Positioned(
                left: i * (avatarSize - overlap),
                child: Container(
                  width: avatarSize,
                  height: avatarSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.surface, width: 1.5),
                    color: AppColors.loginInputBorder,
                  ),
                  child: ClipOval(
                    child: Image.network(
                      displayUrls[i],
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.primaryGreen.withOpacity(0.15),
                        child: Icon(
                          Icons.person,
                          size: 12.0,
                          color: AppColors.primaryGreen,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        SizedBox(width: 6.0),
        Flexible(
          child: Text(
            countLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.style(
              fontSize: 10.5,
              color: AppColors.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
