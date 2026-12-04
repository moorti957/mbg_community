import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/navigation/app_router.dart';
import 'groups_screen.dart';

class GroupDetailScreen extends StatelessWidget {
  final GroupItem group;

  const GroupDetailScreen({super.key, required this.group});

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
      appBar: AppBar(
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
        title: Text(
          group.name,
          style: AppTypography.style(
            fontSize: 18.0,
            color: AppColors.darkGray,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert, color: AppColors.darkGray),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Group options coming soon'),
                  backgroundColor: AppColors.primaryGreen,
                ),
              );
            },
          ),
        ],
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Group Header
            Row(
              children: [
                Container(
                  width: 56.0,
                  height: 56.0,
                  decoration: BoxDecoration(
                    color: group.iconColor.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      group.initials,
                      style: AppTypography.style(
                        color: group.iconColor,
                        fontSize: 18.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        group.name,
                        style: AppTypography.bodyMedium(
                          fontSize: 18.0,
                          color: AppColors.darkGray,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2.0),
                      Text(
                        '${group.memberCount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} Members',
                        style: AppTypography.bodyMedium(
                          fontSize: 14.0,
                          color: AppColors.mediumGray,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 24.0),

            // Join Button
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 12.0),
              decoration: BoxDecoration(
                color: AppColors.primaryGreen,
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Center(
                child: Text(
                  group.isJoined ? 'Joined' : 'Join Group',
                  style: AppTypography.bodyMedium(
                    fontSize: 15.0,
                    color: AppColors.surface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            SizedBox(height: 20.0),

            // About Section
            Text(
              'About',
              style: AppTypography.style(
                fontSize: 16.0,
                color: AppColors.darkGray,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 8.0),
            Text(
              'This group provides a supportive community for professionals and individuals interested in ${group.name}. Join to connect, share resources, and grow together.',
              style: AppTypography.bodyMedium(
                fontSize: 14.0,
                color: AppColors.darkGray,
              ),
            ),

            SizedBox(height: 20.0),

            // Recent Activity
            Text(
              'Recent Activity',
              style: AppTypography.style(
                fontSize: 16.0,
                color: AppColors.darkGray,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 8.0),
            Expanded(
              child: ListView.builder(
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 10.0),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AppColors.loginInputBorder.withOpacity(0.3),
                          width: 1.0,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 32.0,
                          height: 32.0,
                          decoration: BoxDecoration(
                            color: AppColors.primaryGreen,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              'U${index + 1}',
                              style: AppTypography.style(
                                color: AppColors.surface,
                                fontSize: 10.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12.0),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'User ${index + 1} posted a new update',
                                style: AppTypography.bodyMedium(
                                  fontSize: 13.0,
                                  color: AppColors.darkGray,
                                ),
                              ),
                              Text(
                                '2 hours ago',
                                style: AppTypography.bodyMedium(
                                  fontSize: 11.0,
                                  color: AppColors.mediumGray,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
