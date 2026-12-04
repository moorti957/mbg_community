import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Editable content
// ---------------------------------------------------------------------------

const String _lastUpdated = 'November 14, 2026';
const String _companyName = 'Mills Berry Giles PLLC';
const String _contactEmail = 'privacy@yourdomain.com';

class _PolicySection {
  _PolicySection({
    required this.icon,
    required this.title,
    this.intro,
    this.points = const <String>[],
  });

  final IconData icon;
  final String title;
  final String? intro;
  final List<String> points;
}

final List<_PolicySection> _sections = <_PolicySection>[
  _PolicySection(
    icon: Icons.person_outline_rounded,
    title: 'Information We Collect',
    intro:
    'We collect only the information needed to provide our '
        'services, including:',
    points: [
      'Account details such as your name, email address, phone number '
          'and professional role.',
      'Consultation requests you submit, including questions, client '
          'scenarios, risk concerns and attached files.',
      'Training activity such as courses, webinars, events and CEUs.',
      'Basic device and usage data (app version, device type, crash '
          'logs) to keep the app working properly.',
    ],
  ),
  _PolicySection(
    icon: Icons.tune_rounded,
    title: 'How We Use Your Information',
    points: [
      'To create and manage your account.',
      'To route your consultation requests to the right professional and '
          'send you responses.',
      'To track your training progress and issue certificates.',
      'To send important notifications about your account, requests and '
          'upcoming sessions.',
      'To improve the app’s performance, security and features.',
    ],
  ),
  _PolicySection(
    icon: Icons.health_and_safety_outlined,
    title: 'Consultation & Client Information',
    intro:
    'Consultations may involve sensitive clinical information. '
        'Please do not include client names or other identifying details '
        'unless it is required.',
    points: [
      'Consultation content is shared only with the professionals '
          'reviewing your request.',
      'We handle health-related information with strict confidentiality '
          'and in line with applicable laws such as HIPAA.',
      'Uploaded files are used only for the consultation they belong to.',
    ],
  ),
  _PolicySection(
    icon: Icons.share_outlined,
    title: 'How We Share Information',
    intro: 'We do not sell your personal information. We share it only:',
    points: [
      'With our consultants and experts who respond to your requests.',
      'With trusted service providers (hosting, email, analytics) who '
          'process data on our behalf under confidentiality agreements.',
      'When required by law, regulation or a valid legal request.',
    ],
  ),
  _PolicySection(
    icon: Icons.lock_outline_rounded,
    title: 'Data Security',
    points: [
      'Data is encrypted in transit using secure connections (HTTPS).',
      'Access to personal and consultation data is limited to authorised '
          'staff only.',
      'We regularly review our security practices, but no system can be '
          'guaranteed 100% secure.',
    ],
  ),
  _PolicySection(
    icon: Icons.history_rounded,
    title: 'Data Retention',
    intro:
    'We keep your information only as long as needed to provide '
        'our services, meet legal and professional record-keeping '
        'requirements, and resolve disputes. After that it is deleted or '
        'anonymised.',
  ),
  _PolicySection(
    icon: Icons.verified_user_outlined,
    title: 'Your Rights & Choices',
    points: [
      'Access and review the personal information we hold about you.',
      'Ask us to correct inaccurate or incomplete information.',
      'Request deletion of your account and related data, subject to '
          'legal requirements.',
      'Turn off non-essential notifications in your device settings.',
    ],
  ),
  _PolicySection(
    icon: Icons.child_care_outlined,
    title: 'Children’s Privacy',
    intro:
    'This app is intended for professionals and is not directed at '
        'children under 13. We do not knowingly collect personal '
        'information from children.',
  ),
  _PolicySection(
    icon: Icons.update_rounded,
    title: 'Changes to This Policy',
    intro:
    'We may update this Privacy Policy from time to time. When we '
        'do, we will change the “Last updated” date and, for important '
        'changes, notify you in the app.',
  ),
];

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  // Index of sections that are open. First one open by default.
  final Set<int> _open = {0};

  // TODO: wire these to AppRouter.
  void _snack(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _toggle(int i) => setState(() {
    if (!_open.remove(i)) _open.add(i);
  });

  void _toggleAll() => setState(() {
    if (_open.length == _sections.length) {
      _open.clear();
    } else {
      _open
        ..clear()
        ..addAll(List.generate(_sections.length, (i) => i));
    }
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    // Gentle scaling so fonts stay medium on every phone.
    final u = (width / 360).clamp(0.92, 1.15).toDouble();
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;
    // Left / right gap shared with MbgAppHeader so everything lines up.
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;
    final allOpen = _open.length == _sections.length;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              // ---------- Header (shared, same as every screen) ----------
              Padding(
                padding: MbgAppHeader.pagePadding(
                  context,
                  bottom: 0,
                ).copyWith(bottom: 0),
                child: MbgAppHeader(
                  title: 'Privacy Policy',
                  onBell: () => _snack('Notifications'),
                  onProfile: () => _snack('Profile'),
                ),
              ),

              // ---------- Content ----------
              Expanded(
                child: SingleChildScrollView(
                  physics: ClampingScrollPhysics(),
                  padding: EdgeInsets.fromLTRB(
                    edge,
                    14 * hu,
                    edge,
                    bottomInset + 24 * u,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _IntroCard(u: u),
                      SizedBox(height: 20 * u),

                      // Section heading + expand/collapse all
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Policy Details',
                              style: AppTypography.style(
                                fontSize: 15.5 * u,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: _toggleAll,
                            child: Text(
                              allOpen ? 'Collapse all' : 'Expand all',
                              style: AppTypography.style(
                                fontSize: 12.5 * u,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10 * u),

                      for (var i = 0; i < _sections.length; i++) ...[
                        if (i > 0) SizedBox(height: 10 * u),
                        _SectionCard(
                          u: u,
                          index: i + 1,
                          section: _sections[i],
                          open: _open.contains(i),
                          onTap: () => _toggle(i),
                        ),
                      ],
                      SizedBox(height: 20 * u),

                      _ContactCard(u: u),
                      SizedBox(height: 16 * u),

                      Text(
                        '© 2026 $_companyName. All rights reserved.',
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
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Intro card
// ---------------------------------------------------------------------------

class _IntroCard extends StatelessWidget {
  const _IntroCard({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16 * u),
      decoration: BoxDecoration(
        color: AppColors.surfaceMint,
        borderRadius: BorderRadius.circular(14 * u),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40 * u,
                height: 40 * u,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(11 * u),
                ),
                child: Icon(
                  Icons.shield_outlined,
                  color: AppColors.primary,
                  size: 22 * u,
                ),
              ),
              SizedBox(width: 12 * u),
              Expanded(
                child: Text(
                  'Your privacy matters',
                  style: AppTypography.style(
                    fontSize: 21 * u,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.15,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12 * u),
          Text(
            'This Privacy Policy explains how $_companyName collects, uses '
                'and protects your information when you use the MBG Community '
                'app.',
            style: AppTypography.style(
              fontSize: 13.5 * u,
              height: 1.5,
              color: AppColors.textBody,
            ),
          ),
          SizedBox(height: 12 * u),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10 * u, vertical: 5 * u),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 13 * u,
                  color: AppColors.primary,
                ),
                SizedBox(width: 6 * u),
                Text(
                  'Last updated: $_lastUpdated',
                  style: AppTypography.style(
                    fontSize: 11.5 * u,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Expandable section card
// ---------------------------------------------------------------------------

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.u,
    required this.index,
    required this.section,
    required this.open,
    required this.onTap,
  });

  final double u;
  final int index;
  final _PolicySection section;
  final bool open;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14 * u),
        side: BorderSide(
          color: open
              ? AppColors.primary.withOpacity(0.35)
              : AppColors.borderLight,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header row (tap to open/close)
          InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(12 * u),
              child: Row(
                children: [
                  Container(
                    width: 36 * u,
                    height: 36 * u,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBg,
                      borderRadius: BorderRadius.circular(10 * u),
                    ),
                    child: Icon(
                      section.icon,
                      color: AppColors.primary,
                      size: 19 * u,
                    ),
                  ),
                  SizedBox(width: 12 * u),
                  Expanded(
                    child: Text(
                      '$index. ${section.title}',
                      style: AppTypography.style(
                        fontSize: 14.5 * u,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.3,
                      ),
                    ),
                  ),
                  SizedBox(width: 8 * u),
                  AnimatedRotation(
                    turns: open ? 0.5 : 0,
                    duration: Duration(milliseconds: 200),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: AppColors.textBody,
                      size: 22 * u,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Body (animated open/close)
          AnimatedSize(
            duration: Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: open
                ? Padding(
              padding: EdgeInsets.fromLTRB(14 * u, 0, 14 * u, 14 * u),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Divider(height: 1, color: AppColors.borderLight),
                  SizedBox(height: 12 * u),
                  if (section.intro != null)
                    Text(
                      section.intro!,
                      style: AppTypography.style(
                        fontSize: 13.5 * u,
                        height: 1.55,
                        color: AppColors.textBody,
                      ),
                    ),
                  if (section.intro != null && section.points.isNotEmpty)
                    SizedBox(height: 8 * u),
                  for (final p in section.points)
                    Padding(
                      padding: EdgeInsets.only(bottom: 7 * u),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 7 * u),
                            child: Container(
                              width: 5 * u,
                              height: 5 * u,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          SizedBox(width: 10 * u),
                          Expanded(
                            child: Text(
                              p,
                              style: AppTypography.style(
                                fontSize: 13.5 * u,
                                height: 1.5,
                                color: AppColors.textBody,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            )
                : SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Contact card
// ---------------------------------------------------------------------------

class _ContactCard extends StatelessWidget {
  const _ContactCard({required this.u});

  final double u;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16 * u),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(14 * u),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.mail_outline_rounded,
                color: AppColors.surface,
                size: 22 * u,
              ),
              SizedBox(width: 10 * u),
              Text(
                'Questions about your privacy?',
                style: AppTypography.style(
                  fontSize: 14.5 * u,
                  fontWeight: FontWeight.w700,
                  color: AppColors.surface,
                ),
              ),
            ],
          ),
          SizedBox(height: 8 * u),
          Text(
            'Contact us to access, update or delete your information, or '
                'if you have any concerns about this policy.',
            style: AppTypography.style(
              fontSize: 13 * u,
              height: 1.5,
              color: AppColors.surface.withOpacity(0.9),
            ),
          ),
          SizedBox(height: 12 * u),
          Material(
            color: AppColors.surface,
            shape: StadiumBorder(),
            child: InkWell(
              customBorder: StadiumBorder(),
              onTap: () {
                // Copies the email; swap for url_launcher (mailto:) if
                // the package is already in your project.
                Clipboard.setData(ClipboardData(text: _contactEmail));
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text('Email copied')));
              },
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 14 * u,
                  vertical: 8 * u,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        _contactEmail,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style(
                          fontSize: 13 * u,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    SizedBox(width: 6 * u),
                    Icon(
                      Icons.copy_rounded,
                      size: 15 * u,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}