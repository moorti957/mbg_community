// lib/features/profile/profile_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/features/field_notes/field_notes_screen.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/Settingsscreen/settings_screen.dart';
import 'package:mbg_community/features/ask_expert/consultation_history_screen.dart';
import 'package:mbg_community/features/case_studies/screen/case_study_screen.dart';
import 'package:mbg_community/features/notifications/notifications_screen.dart';
import 'package:mbg_community/features/supervisor/supervisor_tools_screen.dart';
import 'package:mbg_community/features/training/my_training_screen.dart';
import 'package:mbg_community/field_support/field_support_screen.dart';
import 'package:mbg_community/privacy/privacy_policy_screen.dart';
import '../../core/navigation/app_router.dart';
import '../../core/network/auth_storage.dart';
import 'package:mbg_community/features/field_notes/my_saved_resources_screen.dart';
import '../../core/theme/typography.dart';
import 'data/profile_mock_data.dart';
// 👇 EditProfileScreen ka import — path apne project ke hisaab se check kar lena
import 'edit_profile_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ============================================================
// SPACING + FONT SCALE (reference px, multiplied by `s`)
// Every box stays this far from the phone's edges.
// ============================================================
// Left/right + top gap come from MbgAppHeader (shared app bar).
double _pageBottom = 24; // gap below the last card
double _navBarSpace = 100; // room for the bottom navigation bar
double fontScale = 1.04; // all text +4%

// ============================================================
// LOCAL COLORS  (design ke exact colors; theme ko disturb nahi karte)
// ============================================================

// ============================================================
// LOCAL TYPOGRAPHY  (Inter Tight)
// ============================================================

// Design texts (profile card) — apne data se replace kar sakte ho
const String _kFallbackName = 'Dr. Emily Carter';
const String _kFallbackEmail = 'emily.carter@email.com';
const String _kProfessionLine1 = 'Clinical Psychologist';
const String _kProfessionLine2 = '& Wellness Coach';
const String _kLocation = 'Atlanta, GA, USA';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoggingOut = false;
  bool _isLoadingUser = true;

  // Unread notifications ho to true karo — bell par red dot dikhega.
  // (API se count aaye to yahi set kar dena.)
  final bool _hasUnreadNotifications = false;

  String? _userName;
  String? _userEmail;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    try {
      final name = await AuthStorage.getUserName();
      final email = await AuthStorage.getUserEmail();
      if (!mounted) return;
      setState(() {
        _userName = name;
        _userEmail = email;
        _isLoadingUser = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoadingUser = false);
    }
  }

  // =====================================================
  // AVATAR INITIALS
  // =====================================================
  String _initialsFromName(String? name) {
    final trimmed = (name ?? '').trim();
    if (trimmed.isEmpty) return 'U';
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first.isNotEmpty ? parts.first[0].toUpperCase() : 'U';
    }
    final first = parts.first.isNotEmpty ? parts.first[0] : '';
    final last = parts.last.isNotEmpty ? parts.last[0] : '';
    final initials = '$first$last'.toUpperCase();
    return initials.isEmpty ? 'U' : initials;
  }

  // =====================================================
  // LOGOUT
  // =====================================================
  Future<void> _handleLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Text('Log Out', style: AppTypography.style(size: 14)),
        content: Text(
          'Are you sure you want to sign out from your account?',
          style: AppTypography.style(size: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text('Cancel', style: AppTypography.style(size: 14)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text('Log Out', style: AppTypography.style(size: 14)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isLoggingOut = true);
    try {
      await AuthStorage.clearSession();
      if (!mounted) return;
      AppRouter.navigateToLoginAndClearStack(context);
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoggingOut = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to log out. Please try again.',
            style: AppTypography.bodyMedium(),
          ),
        ),
      );
    }
  }

  // =====================================================
  // ACTIONS
  // =====================================================
  void _soon(String label) {
    // 👉 yaha apne actual screens ke routes lagao
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening $label...'),
        duration: Duration(milliseconds: 900),
      ),
    );
  }

  void _handleSettings() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SettingsScreen()),
    );
  }

  void _handleNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NotificationsScreen()),
    );
  }

  Future<void> _handleEditProfile() async {
    debugPrint('👉 Profile avatar tapped — opening EditProfileScreen');
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => EditProfileScreen()));
    // Wapas aane par naya naam / email refresh
    if (mounted) _loadUserData();
  }

  // =====================================================
  // BUILD   (design reference width = 310)
  // =====================================================
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.surface,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    final s = MediaQuery.sizeOf(context).width / 310;
    // Left / right / top gap shared with MbgAppHeader so the header sits
    // exactly where it does on every other screen.
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          // One padding for everything: nothing touches the edges.
          padding: EdgeInsets.fromLTRB(
            edge,
            MbgAppHeader.screenTop * hu,
            edge,
            // Keep clear of the bottom nav bar + the phone's home bar.
            MediaQuery.viewPaddingOf(context).bottom +
                _navBarSpace +
                _pageBottom * s,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(s),
              SizedBox(height: 14 * s),
              _buildProfileCard(s),
              SizedBox(height: 14 * s),
              _buildMenuCards(s),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // HEADER
  // =====================================================
  Widget _buildHeader(double s) {
    final hu = MbgAppHeader.scale(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Shared header style — same icons as before (bell + settings).
        MbgAppHeader(
          title: 'Profile',
          showBack: false, // Profile is a main tab
          actions: [
            MbgHeaderAction(
              icon: Icons.search,
              tooltip: 'Search',
              onTap: () => _soon('Search'),
            ),
            MbgHeaderAction(
              icon: Icons.notifications_none_rounded,
              tooltip: 'Notifications',
              onTap: _handleNotifications,
              showDot: _hasUnreadNotifications,
            ),
            MbgHeaderAction(
              icon: Icons.settings_outlined,
              tooltip: 'Settings',
              onTap: _handleSettings,
            ),
          ],
        ),
        SizedBox(height: 14 * hu),
        Text(
          'Manage your account and preferences.',
          style: AppTypography.style(
            fontSize: 13 * hu,
            height: 1.5,
            color: AppColors.textBody,
          ),
        ),
      ],
    );
  }

  // =====================================================
  // PROFILE CARD  (h 112)
  // =====================================================

  Widget _buildProfileCard(double s) {
    final displayName =
    (_userName != null && _userName!.trim().isNotEmpty)
        ? _userName!.trim()
        : _kFallbackName;

    final displayEmail =
    (_userEmail != null && _userEmail!.trim().isNotEmpty)
        ? _userEmail!.trim()
        : _kFallbackEmail;

    final initials = _initialsFromName(_userName);

    return ClipRRect(
      borderRadius: BorderRadius.circular(18 * s),
      child: Container(
        height: 124 * s,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primary,
              AppColors.primary.withOpacity(0.88),
              AppColors.primary,
            ],
          ),
          borderRadius: BorderRadius.circular(18 * s),
          border: Border.all(
            color: AppColors.surface.withOpacity(0.22),
            width: 1,
          ),
        ),
        child: Stack(
          children: [
            // Decorative premium circles
            Positioned(
              right: -38 * s,
              top: -58 * s,
              child: Container(
                width: 150 * s,
                height: 150 * s,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surface.withOpacity(0.07),
                ),
              ),
            ),

            Positioned(
              right: -20 * s,
              bottom: -82 * s,
              child: Container(
                width: 170 * s,
                height: 140 * s,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surface.withOpacity(0.06),
                ),
              ),
            ),

            Positioned(
              right: 72 * s,
              top: -65 * s,
              child: Container(
                width: 100 * s,
                height: 100 * s,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surface.withOpacity(0.035),
                ),
              ),
            ),

            // Subtle top highlight
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 1,
                color: AppColors.surface.withOpacity(0.28),
              ),
            ),

            // Avatar and edit badge
            Positioned(
              left: 14 * s,
              top: 18 * s,
              child: GestureDetector(
                onTap: _handleEditProfile,
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  width: 76 * s,
                  height: 88 * s,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          width: 68 * s,
                          height: 68 * s,
                          padding: EdgeInsets.all(3 * s),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.surface.withOpacity(0.22),
                            border: Border.all(
                              color: AppColors.surface.withOpacity(0.65),
                              width: 1.5,
                            ),
                          ),
                          child: ClipOval(
                            child: _buildAvatar(s, initials),
                          ),
                        ),
                      ),

                      // Edit icon badge
                      Positioned(
                        right: 0,
                        bottom: 12 * s,
                        child: Container(
                          width: 25 * s,
                          height: 25 * s,
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primary.withOpacity(0.35),
                              width: 1.5,
                            ),
                          ),
                          child: Icon(
                            Icons.edit_rounded,
                            size: 12 * s,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Profile information
            Positioned(
              left: 104 * s,
              top: 12 * s,
              right: 12 * s,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Small profile label
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8 * s,
                      vertical: 3 * s,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20 * s),
                      border: Border.all(
                        color: AppColors.surface.withOpacity(0.22),
                        width: 0.7,
                      ),
                    ),
                    child: Text(
                      'MY PROFILE',
                      style: AppTypography.style(
                        size: 8 * s,
                        weight: FontWeight.w700,
                        color: AppColors.surface,
                      ).copyWith(letterSpacing: 0.6),
                    ),
                  ),

                  SizedBox(height: 6 * s),

                  // Name
                  Text(
                    _isLoadingUser ? 'Loading...' : displayName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      size: 15 * s,
                      weight: FontWeight.w800,
                      color: AppColors.surface,
                    ),
                  ),

                  SizedBox(height: 3 * s),

                  // Profession
                  Text(
                    _kProfessionLine1,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      size: 9 * s,
                      height: 1.2,
                      color: AppColors.surface.withOpacity(0.9),
                    ),
                  ),

                  Text(
                    _kProfessionLine2,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      size: 9 * s,
                      height: 1.2,
                      color: AppColors.surface.withOpacity(0.9),
                    ),
                  ),

                  SizedBox(height: 7 * s),

                  // Email
                  _infoLine(
                    s,
                    Icons.mail_outline_rounded,
                    displayEmail,
                  ),

                  SizedBox(height: 4 * s),

                  // Location
                  _infoLine(
                    s,
                    Icons.location_on_outlined,
                    _kLocation,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildAvatar(double s, String initials) {
    final url = ProfileMockData.avatarUrl;
    final size = 64 * s;

    Widget fallback() => Container(
      color: AppColors.primary,
      alignment: Alignment.center,
      child: Text(
        initials,
        style: AppTypography.style(
          size: 22 * s,
          color: AppColors.surface,
          weight: FontWeight.w700,
        ),
      ),
    );

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.surface, width: 3),
      ),
      child: ClipOval(
        child: url.isNotEmpty
            ? Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => fallback(),
        )
            : Image.asset(
          'assets/images/profile_avatar.png', // <-- image yaha
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => fallback(),
        ),
      ),
    );
  }

  Widget _infoLine(double s, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 12 * s, color: AppColors.surface.withOpacity(0.9)),
        SizedBox(width: 5 * s),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.style(
              size: 9.4 * s,
              color: AppColors.surface.withOpacity(0.9),
            ),
          ),
        ),
      ],
    );
  }

  // =====================================================
  // MENU CARDS
  // =====================================================
  Widget _buildMenuCards(double s) {
    final items = [
      // _MenuConfig(
      //   icon: Icons.person_outline_rounded,
      //   title: 'Edit Profile',
      //   description: 'Update your personal and professional details',
      //   bgColor: AppColors.primaryBg,
      //   iconColor: AppColors.primaryFg,
      //   onTap: _handleEditProfile,
      // ),
      // _MenuConfig(
      //   icon: Icons.notifications_none_rounded,
      //   title: 'Notifications',
      //   description: 'Manage your alerts and updates',
      //   bgColor: AppColors.primary,
      //   iconColor: AppColors.primary,
      //   onTap: () => _soon('Notifications'),
      // ),
      _MenuConfig(
        icon: Icons.folder_open_rounded,
        title: 'Field Support Tool',
        description: 'Access practical tools, templates, and resources',
        bgColor: AppColors.primaryBg,
        iconColor: AppColors.primaryFg,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => FieldSupportScreen()),
          );
        },
      ),

      _MenuConfig(
        icon: Icons.supervisor_account,
        title: 'Supervisor Tools',
        description: 'Coaching guides, templates, and review tools',
        bgColor: AppColors.primaryBg,
        iconColor: AppColors.primaryFg,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SupervisorToolsScreen()),
          );
        },
      ),
      _MenuConfig(
        icon: Icons.school_outlined,
        title: 'My Trainings',
        description: 'Access your courses, CEUs, and certificates',
        bgColor: AppColors.primaryBg,
        iconColor: AppColors.primary,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MyTrainingsScreen()),
          );
        },
      ),
      _MenuConfig(
        icon: Icons.event_available_outlined,
        title: 'Consult History',
        description: 'View your past and upcoming consultations',
        bgColor: AppColors.primaryBg,
        iconColor: AppColors.primary,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ConsultationHistoryScreen(),
            ),
          );
        },
      ),
      _MenuConfig(
        icon: Icons.help_outline_rounded,
        title: 'Practice Situation',
        description: 'Get assistance and find answers',
        bgColor: AppColors.primaryBg,
        iconColor: AppColors.primary,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CaseStudyScreen()),
          );
        },
      ),

      // Favorites
      _MenuConfig(
        icon: Icons.favorite_rounded,
        title: 'Favorites',
        description: 'View your saved favorite resources',
        bgColor: AppColors.primaryBg,
        iconColor: AppColors.primary,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MySavedResourcesScreen(
                screenTitle: 'Favorites',
              ),
            ),
          );
        },
      ),

// Recently Viewed
      _MenuConfig(
        icon: Icons.history_rounded,
        title: 'Recently Viewed',
        description: 'Continue reading your recently viewed resources',
        bgColor: AppColors.primaryBg,
        iconColor: AppColors.primary,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const RecentlyViewedScreen(),
            ),
          );
        },
      ),
      _MenuConfig(
        icon: Icons.verified_user_outlined,
        title: 'Privacy Policy',
        description: 'Read our privacy and data policy',
        bgColor: AppColors.primaryBg,
        iconColor: AppColors.primaryFg,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => PrivacyPolicyScreen()),
          );
        },
      ),

      _MenuConfig(
        icon: Icons.logout_rounded,
        title: 'Log Out',
        description: 'Sign out from your account',
        bgColor: AppColors.primaryBg,
        iconColor: AppColors.primary,
        titleColor: AppColors.primary,
        onTap: _isLoggingOut ? null : _handleLogout,
        trailing: _isLoggingOut
            ? SizedBox(
          width: 16 * s,
          height: 16 * s,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
          ),
        )
            : null,
      ),
    ];

    return Column(
      children: items.map((item) => _buildMenuItem(s, item)).toList(),
    );
  }

  Widget _buildMenuItem(double s, _MenuConfig item) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8 * s),
      child: GestureDetector(
        onTap: item.onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          height: 54 * s,
          padding: EdgeInsets.symmetric(horizontal: 12 * s),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(10 * s),
            border: Border.all(color: AppColors.border, width: 1),
          ),
          child: Row(
            children: [
              Container(
                width: 35 * s,
                height: 33 * s,
                decoration: BoxDecoration(
                  color: item.bgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon, size: 19 * s, color: item.iconColor),
              ),
              SizedBox(width: 11 * s),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.style(
                        size: 11.8 * s,
                        color: item.titleColor,
                        weight: FontWeight.w700,
                        height: 1.25,
                      ),
                    ),
                    SizedBox(height: 1.5 * s),
                    Text(
                      item.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.style(
                        size: 8.8 * s,
                        color: AppColors.textBody,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8 * s),
              item.trailing ??
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 19 * s,
                    color: AppColors.primary,
                  ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuConfig {
  final IconData icon;
  final String title;
  final String description;
  final Color bgColor;
  final Color iconColor;
  final Color titleColor;
  final VoidCallback? onTap;
  final Widget? trailing;

  _MenuConfig({
    required this.icon,
    required this.title,
    required this.description,
    required this.bgColor,
    required this.iconColor,
    required this.onTap,
    this.titleColor = AppColors.textPrimary,
    this.trailing,
  });
}