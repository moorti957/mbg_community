import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/navigation/app_router.dart';

class PublicProfilePreviewScreen extends StatelessWidget {
  const PublicProfilePreviewScreen({super.key});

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
        backgroundColor: Colors.transparent,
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
          'Public Profile Preview',
          style: AppTypography.style(
            fontSize: 18.0,
            color: AppColors.darkGray,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover Image
            _buildCoverImage(),

            // Profile Section (overlapping)
            _buildProfileSection(),

            SizedBox(height: 16.0),

            // About Section
            _buildAboutSection(),

            SizedBox(height: 24.0),

            // Statistics
            _buildStatistics(),

            SizedBox(height: 24.0),

            // Edit Profile Button
            _buildEditProfileButton(context),

            SizedBox(height: 24.0),
          ],
        ),
      ),
    );
  }

  Widget _buildCoverImage() {
    return Container(
      width: double.infinity,
      height: 120.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.0)),
        image: DecorationImage(
          image: AssetImage('assets/images/profile_cover.png'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildProfileSection() {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Avatar - overlaps the cover image
            Transform.translate(
              offset: Offset(0, -40.0),
              child: Container(
                width: 80.0,
                height: 80.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.surface, width: 3.0),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/profile_avatar.png',
                    width: 80.0,
                    height: 80.0,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.primaryGreen.withOpacity(0.12),
                        child: Icon(
                          Icons.person,
                          color: AppColors.primaryGreen,
                          size: 40.0,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // Avatar ke baad proper spacing
            SizedBox(height: 0.0),

            // Name
            SizedBox(
              width: double.infinity,
              child: Text(
                'Sarah Johnson, LCSW',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium(
                  fontSize: 18.0,
                  color: AppColors.darkGray,
                ).copyWith(fontWeight: FontWeight.w700),
              ),
            ),

            SizedBox(height: 4.0),

            // Professional Title
            SizedBox(
              width: double.infinity,
              child: Text(
                'Clinical Social Worker',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium(
                  fontSize: 14.0,
                  color: AppColors.mediumGray,
                ),
              ),
            ),

            SizedBox(height: 2.0),

            // Organization
            SizedBox(
              width: double.infinity,
              child: Text(
                'Community Outreach Team',
                textAlign: TextAlign.center,
                style: AppTypography.bodyMedium(
                  fontSize: 14.0,
                  color: AppColors.mediumGray,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAboutSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About',
            style: AppTypography.bodyMedium(
              fontSize: 16.0,
              color: AppColors.darkGray,
            ).copyWith(fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 8.0),
          Container(
            padding: EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(
                color: AppColors.loginInputBorder.withOpacity(0.3),
                width: 1.0,
              ),
            ),
            child: Text(
              'Passionate about supporting individuals and families through compassionate care.',
              style: AppTypography.bodyMedium(
                fontSize: 14.0,
                color: AppColors.darkGray,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.0),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: AppColors.loginInputBorder.withOpacity(0.3),
            width: 1.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Groups', '12'),
            _buildStatItem('Posts', '48'),
            _buildStatItem('Resources', '36'),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: AppTypography.headingLogin(
            fontSize: 20.0,
            color: AppColors.darkGray,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 2.0),
        Text(
          label,
          style: AppTypography.bodyMedium(
            fontSize: 12.0,
            color: AppColors.mediumGray,
          ),
        ),
      ],
    );
  }

  Widget _buildEditProfileButton(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            AppRouter.navigateToEditProfile(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: AppColors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
            padding: EdgeInsets.symmetric(vertical: 14.0),
            elevation: 0,
          ),
          child: Text(
            'Edit Profile',
            style: AppTypography.bodyMedium(
              fontSize: 15.0,
              color: AppColors.surface,
            ).copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
