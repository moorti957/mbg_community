// lib/features/settings/settings_screen.dart
//
// Settings screen — same design language as the other MBG screens
// (white page, serif page title, mint accents, rounded white cards with a
// soft border). Medium font sizes, gently scaled with screen width.
//
// Layout:
//   • Header: back button + bell & profile circle buttons
//   • Title "Settings" + short description
//   • Profile card (avatar, name, email, role, Edit button)
//   • Account          – Edit Profile, Change Password, Professional Details
//   • Notifications    – Push, Email updates, Training reminders (switches)
//   • Support & Legal  – Help Center, Privacy Policy, Terms, About
//   • Log Out button + Delete Account link + app version
//
// Privacy Policy row opens PrivacyPolicyScreen. Other rows show a
// SnackBar until you wire them to AppRouter (see `_open`).

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/privacy/privacy_policy_screen.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

// TODO: replace with the logged-in user from your auth provider.
const String _userName = 'Jane Doe';
const String _userEmail = 'jane.doe@example.com';
const String _userRole = 'Licensed Social Worker';
const String _appVersion = '1.0.0';

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // TODO: load / save these with SharedPreferences or your backend.
  bool _push = true;
  bool _email = true;
  bool _trainingReminders = false;

  // TODO: wire these to AppRouter.
  void _open(String name) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(name)));
  }

  Future<void> _confirmLogout() async {
    final ok = await _confirm(
      title: 'Log out?',
      message: 'You will need to sign in again to use the app.',
      action: 'Log Out',
    );
    if (ok == true) {
      // TODO: call your auth logout + navigate to login screen.
      _open('Logged out');
    }
  }

  Future<void> _confirmDelete() async {
    final ok = await _confirm(
      title: 'Delete account?',
      message:
          'This permanently removes your account, consultation history '
          'and training records. This cannot be undone.',
      action: 'Delete',
    );
    if (ok == true) {
      // TODO: call your delete-account API.
      _open('Delete account requested');
    }
  }

  Future<bool?> _confirm({
    required String title,
    required String message,
    required String action,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          title,
          style: AppTypography.style(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          message,
          style: AppTypography.style(
            fontSize: 14,
            height: 1.45,
            color: AppColors.textBody,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              'Cancel',
              style: AppTypography.style(
                fontWeight: FontWeight.w600,
                color: AppColors.textBody,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(
              action,
              style: AppTypography.style(
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    // Gentle scaling so fonts stay medium on every phone.
    final u = (width / 360).clamp(0.92, 1.15).toDouble();
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: ClampingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              17 * u,
              8 * u,
              17 * u,
              bottomInset + 24 * u,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ---------- Header ----------
                Row(
                  children: [
                    _CircleButton(
                      u: u,
                      icon: Icons.arrow_back_rounded,
                      onTap: () => Navigator.of(context).maybePop(),
                    ),
                    Spacer(),
                    _CircleButton(
                      u: u,
                      icon: Icons.notifications_none_rounded,
                      onTap: () => _open('Notifications'),
                    ),
                  ],
                ),
                SizedBox(height: 16 * u),

                // ---------- Title ----------
                Text(
                  'Settings',
                  style: AppTypography.style(
                    fontSize: 26 * u,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.15,
                  ),
                ),
                SizedBox(height: 6 * u),
                Text(
                  'Manage your account, notifications and app preferences.',
                  style: AppTypography.style(
                    fontSize: 13.5 * u,
                    height: 1.45,
                    color: AppColors.textBody,
                  ),
                ),
                SizedBox(height: 18 * u),

                // ---------- Profile card ----------
                _ProfileCard(u: u, onEdit: () => _open('Edit Profile')),
                SizedBox(height: 22 * u),

                // ---------- Account ----------
                _SectionLabel(u: u, text: 'Account'),
                _Group(
                  u: u,
                  children: [
                    _NavTile(
                      u: u,
                      icon: Icons.person_outline_rounded,
                      title: 'Edit Profile',
                      subtitle: 'Name, photo and contact details',
                      onTap: () => _open('Edit Profile'),
                    ),
                    _NavTile(
                      u: u,
                      icon: Icons.lock_outline_rounded,
                      title: 'Change Password',
                      subtitle: 'Update your sign-in password',
                      onTap: () => _open('Change Password'),
                    ),
                    _NavTile(
                      u: u,
                      icon: Icons.badge_outlined,
                      title: 'Professional Details',
                      subtitle: 'Role, license and credentials',
                      onTap: () => _open('Professional Details'),
                    ),
                  ],
                ),
                SizedBox(height: 22 * u),

                // ---------- Notifications ----------
                _SectionLabel(u: u, text: 'Notifications'),
                _Group(
                  u: u,
                  children: [
                    _SwitchTile(
                      u: u,
                      icon: Icons.notifications_active_outlined,
                      title: 'Push Notifications',
                      subtitle: 'Consultation replies and alerts',
                      value: _push,
                      onChanged: (v) => setState(() => _push = v),
                    ),
                    _SwitchTile(
                      u: u,
                      icon: Icons.mail_outline_rounded,
                      title: 'Email Updates',
                      subtitle: 'News, resources and announcements',
                      value: _email,
                      onChanged: (v) => setState(() => _email = v),
                    ),
                    _SwitchTile(
                      u: u,
                      icon: Icons.event_available_outlined,
                      title: 'Training Reminders',
                      subtitle: 'Before webinars and events start',
                      value: _trainingReminders,
                      onChanged: (v) => setState(() => _trainingReminders = v),
                    ),
                  ],
                ),
                SizedBox(height: 22 * u),

                // ---------- Support & Legal ----------
                _SectionLabel(u: u, text: 'Support & Legal'),
                _Group(
                  u: u,
                  children: [
                    _NavTile(
                      u: u,
                      icon: Icons.help_outline_rounded,
                      title: 'Help Center',
                      subtitle: 'FAQs and contact support',
                      onTap: () => _open('Help Center'),
                    ),
                    _NavTile(
                      u: u,
                      icon: Icons.shield_outlined,
                      title: 'Privacy Policy',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => PrivacyPolicyScreen(),
                        ),
                      ),
                    ),
                    _NavTile(
                      u: u,
                      icon: Icons.description_outlined,
                      title: 'Terms & Conditions',
                      onTap: () => _open('Terms & Conditions'),
                    ),
                    _NavTile(
                      u: u,
                      icon: Icons.info_outline_rounded,
                      title: 'About',
                      trailingText: 'v$_appVersion',
                      onTap: () => _open('About'),
                    ),
                  ],
                ),
                SizedBox(height: 26 * u),

                // ---------- Log out ----------
                Material(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(12 * u),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12 * u),
                    onTap: _confirmLogout,
                    child: SizedBox(
                      height: 46 * u,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.logout_rounded,
                            color: AppColors.white,
                            size: 19 * u,
                          ),
                          SizedBox(width: 8 * u),
                          Text(
                            'Log Out',
                            style: AppTypography.style(
                              fontSize: 14.5 * u,
                              fontWeight: FontWeight.w700,
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 14 * u),
                Center(
                  child: GestureDetector(
                    onTap: _confirmDelete,
                    child: Padding(
                      padding: EdgeInsets.all(6 * u),
                      child: Text(
                        'Delete Account',
                        style: AppTypography.style(
                          fontSize: 12.5 * u,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textBody,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.textBody,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8 * u),
                Text(
                  'MBG Community  •  Version $_appVersion',
                  textAlign: TextAlign.center,
                  style: AppTypography.style(
                    fontSize: 11.5 * u,
                    color: AppColors.textBody,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Header button
// ---------------------------------------------------------------------------

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.u,
    required this.icon,
    required this.onTap,
  });

  final double u;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final size = 34 * u;
    return Material(
      color: AppColors.primaryBg,
      shape: CircleBorder(),
      child: InkWell(
        customBorder: CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(icon, color: AppColors.primary, size: 18 * u),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Profile card
// ---------------------------------------------------------------------------

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.u, required this.onEdit});

  final double u;
  final VoidCallback onEdit;

  String get _initials {
    final parts = _userName.trim().split(RegExp(r'\s+'));
    final first = parts.isNotEmpty ? parts.first[0] : '';
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14 * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(14 * u),
      ),
      child: Row(
        children: [
          // Avatar (initials) – swap for CircleAvatar(backgroundImage: …)
          Container(
            width: 54 * u,
            height: 54 * u,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Text(
              _initials,
              style: AppTypography.style(
                fontSize: 18 * u,
                fontWeight: FontWeight.w700,
                color: AppColors.surface,
              ),
            ),
          ),
          SizedBox(width: 12 * u),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _userName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.style(
                    fontSize: 15.5 * u,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2 * u),
                Text(
                  _userEmail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.style(
                    fontSize: 12.5 * u,
                    color: AppColors.textBody,
                  ),
                ),
                SizedBox(height: 5 * u),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8 * u,
                    vertical: 2.5 * u,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _userRole,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      fontSize: 11 * u,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 8 * u),
          Material(
            color: AppColors.surface,
            shape: CircleBorder(),
            child: InkWell(
              customBorder: CircleBorder(),
              onTap: onEdit,
              child: SizedBox(
                width: 34 * u,
                height: 34 * u,
                child: Icon(
                  Icons.edit_outlined,
                  color: AppColors.primary,
                  size: 17 * u,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Section label + grouped card
// ---------------------------------------------------------------------------

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.u, required this.text});

  final double u;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 2 * u, bottom: 8 * u),
      child: Text(
        text.toUpperCase(),
        style: AppTypography.style(
          fontSize: 11.5 * u,
          fontWeight: FontWeight.w700,
          color: AppColors.textBody,
          letterSpacing: 0.8,
        ),
      ),
    );
  }
}

/// White rounded card that holds rows with thin dividers between them.
class _Group extends StatelessWidget {
  const _Group({required this.u, required this.children});

  final double u;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14 * u),
        side: BorderSide(color: AppColors.borderLight),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 1,
                indent: 60 * u,
                color: AppColors.borderLight,
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Rows
// ---------------------------------------------------------------------------

class _TileBase extends StatelessWidget {
  const _TileBase({
    required this.u,
    required this.icon,
    required this.title,
    required this.trailing,
    this.subtitle,
    this.onTap,
  });

  final double u;
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: 58 * u),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12 * u, vertical: 9 * u),
          child: Row(
            children: [
              Container(
                width: 36 * u,
                height: 36 * u,
                decoration: BoxDecoration(
                  color: AppColors.primaryBg,
                  borderRadius: BorderRadius.circular(10 * u),
                ),
                child: Icon(icon, color: AppColors.primary, size: 19 * u),
              ),
              SizedBox(width: 12 * u),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.style(
                        fontSize: 14.5 * u,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                        height: 1.25,
                      ),
                    ),
                    if (subtitle != null) ...[
                      SizedBox(height: 2 * u),
                      Text(
                        subtitle!,
                        style: AppTypography.style(
                          fontSize: 12 * u,
                          color: AppColors.textBody,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              SizedBox(width: 8 * u),
              trailing,
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.u,
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.trailingText,
  });

  final double u;
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? trailingText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _TileBase(
      u: u,
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null) ...[
            Text(
              trailingText!,
              style: AppTypography.style(
                fontSize: 12.5 * u,
                color: AppColors.textBody,
              ),
            ),
            SizedBox(width: 4 * u),
          ],
          Icon(
            Icons.chevron_right_rounded,
            color: AppColors.textBody,
            size: 21 * u,
          ),
        ],
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.u,
    required this.icon,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final double u;
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return _TileBase(
      u: u,
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: () => onChanged(!value), // whole row toggles
      trailing: Transform.scale(
        scale: 0.85,
        child: Switch.adaptive(
          value: value,
          onChanged: onChanged,
          activeColor: AppColors.surface,
          activeTrackColor: AppColors.primary,
          inactiveThumbColor: AppColors.surface,
          inactiveTrackColor: AppColors.primary,
        ),
      ),
    );
  }
}
