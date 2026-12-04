import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/navigation/app_router.dart';

class CustomizeProfileScreen extends StatefulWidget {
  const CustomizeProfileScreen({super.key});

  @override
  State<CustomizeProfileScreen> createState() => _CustomizeProfileScreenState();
}

class _CustomizeProfileScreenState extends State<CustomizeProfileScreen> {
  int _selectedColorIndex = 0;
  int _selectedStyleIndex = 0;
  int _selectedAppIconIndex = 0;
  bool _showOnlineStatus = true;
  bool _showActivityFeed = true;

  final List<Color> _themeColors = [
    AppColors.primary, // Dark Green
    AppColors.primary, // Blue
    AppColors.primary, // Purple
    AppColors.primary, // Indigo
    AppColors.primary, // Green
    AppColors.primary, // Brown
  ];

  final List<String> _styleLabels = ['Modern', 'Classic', 'Minimal'];
  final List<IconData> _styleIcons = [
    Icons.grid_view,
    Icons.view_agenda,
    Icons.dashboard,
  ];

  final List<String> _appIconLabels = ['Classic', 'Modern', 'Minimal'];
  final List<IconData> _appIcons = [
    Icons.circle,
    Icons.square,
    Icons.change_history,
  ];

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
          'Customize Your Profile',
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
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Theme Color
            _buildThemeColorSection(),

            SizedBox(height: 24.0),

            // Accent Style
            _buildAccentStyleSection(),

            SizedBox(height: 24.0),

            // App Icon
            _buildAppIconSection(),

            SizedBox(height: 24.0),

            // Display Preferences
            _buildDisplayPreferences(),

            SizedBox(height: 24.0),

            // Save Button
            _buildSaveButton(context),

            SizedBox(height: 16.0),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeColorSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Theme Color',
          style: AppTypography.bodyMedium(
            fontSize: 16.0,
            color: AppColors.darkGray,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 12.0),
        Row(
          children: List.generate(_themeColors.length, (index) {
            final isSelected = _selectedColorIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedColorIndex = index;
                });
              },
              child: Container(
                margin: EdgeInsets.only(right: 12.0),
                width: 36.0,
                height: 36.0,
                decoration: BoxDecoration(
                  color: _themeColors[index],
                  shape: BoxShape.circle,
                  border: isSelected
                      ? Border.all(color: AppColors.primaryGreen, width: 3.0)
                      : null,
                ),
                child: isSelected
                    ? Center(
                        child: Icon(
                          Icons.check,
                          color: AppColors.surface,
                          size: 16.0,
                        ),
                      )
                    : null,
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildAccentStyleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Accent Style',
          style: AppTypography.bodyMedium(
            fontSize: 16.0,
            color: AppColors.darkGray,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 12.0),
        Row(
          children: List.generate(_styleLabels.length, (index) {
            final isSelected = _selectedStyleIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedStyleIndex = index;
                });
              },
              child: Container(
                margin: EdgeInsets.only(right: 12.0),
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryGreen
                      : AppColors.surface,
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primaryGreen
                        : AppColors.loginInputBorder,
                    width: 1.0,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _styleIcons[index],
                      color: isSelected
                          ? AppColors.surface
                          : AppColors.mediumGray,
                      size: 16.0,
                    ),
                    SizedBox(width: 8.0),
                    Text(
                      _styleLabels[index],
                      style:
                          AppTypography.bodyMedium(
                            fontSize: 13.0,
                            color: isSelected
                                ? AppColors.surface
                                : AppColors.darkGray,
                          ).copyWith(
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildAppIconSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'App Icon',
          style: AppTypography.bodyMedium(
            fontSize: 16.0,
            color: AppColors.darkGray,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 12.0),
        Row(
          children: List.generate(_appIcons.length, (index) {
            final isSelected = _selectedAppIconIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedAppIconIndex = index;
                });
              },
              child: Container(
                margin: EdgeInsets.only(right: 12.0),
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primaryGreen
                      : AppColors.surface,
                  borderRadius: BorderRadius.circular(8.0),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primaryGreen
                        : AppColors.loginInputBorder,
                    width: 1.0,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _appIcons[index],
                      color: isSelected
                          ? AppColors.surface
                          : AppColors.mediumGray,
                      size: 16.0,
                    ),
                    SizedBox(width: 8.0),
                    Text(
                      _appIconLabels[index],
                      style:
                          AppTypography.bodyMedium(
                            fontSize: 13.0,
                            color: isSelected
                                ? AppColors.surface
                                : AppColors.darkGray,
                          ).copyWith(
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w500,
                          ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildDisplayPreferences() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Display Preferences',
          style: AppTypography.bodyMedium(
            fontSize: 16.0,
            color: AppColors.darkGray,
          ).copyWith(fontWeight: FontWeight.w700),
        ),
        SizedBox(height: 12.0),
        Container(
          padding: EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(
              color: AppColors.loginInputBorder.withOpacity(0.3),
              width: 1.0,
            ),
          ),
          child: Column(
            children: [
              _buildSwitchTile(
                title: 'Show Online Status',
                value: _showOnlineStatus,
                onChanged: (value) {
                  setState(() {
                    _showOnlineStatus = value;
                  });
                },
              ),
              SizedBox(height: 12.0),
              _buildSwitchTile(
                title: 'Show Activity Feed',
                value: _showActivityFeed,
                onChanged: (value) {
                  setState(() {
                    _showActivityFeed = value;
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTypography.bodyMedium(
            fontSize: 14.0,
            color: AppColors.darkGray,
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.primaryGreen,
          activeTrackColor: AppColors.primaryGreen.withOpacity(0.3),
          inactiveThumbColor: AppColors.surface,
          inactiveTrackColor: AppColors.loginInputBorder,
        ),
      ],
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Customization saved successfully'),
              backgroundColor: AppColors.primaryGreen,
            ),
          );
          AppRouter.goBack(context);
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
          'Save Changes',
          style: AppTypography.bodyMedium(
            fontSize: 15.0,
            color: AppColors.surface,
          ).copyWith(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
