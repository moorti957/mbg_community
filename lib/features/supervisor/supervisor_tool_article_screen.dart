// lib/features/supervisor/supervisor_tool_article_screen.dart
//
// Detail page for every card on the "Supervisor Tools" screen:
//   small photo banner -> article heading -> content -> Download button.
// Uses the shared MbgAppHeader, AppColors and AppTypography.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Model
// ---------------------------------------------------------------------------

class SupervisorSection {
  const SupervisorSection({
    required this.heading,
    required this.body,
    this.points = const <String>[],
  });

  final String heading;
  final String body;
  final List<String> points;
}

class SupervisorArticle {
  const SupervisorArticle({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.sections,
    this.downloadLabel = 'Download',
  });

  final String title;
  final String subtitle;
  final String image;
  final List<SupervisorSection> sections;
  final String downloadLabel;
}

// ---------------------------------------------------------------------------
// Data  (key = card title on the Supervisor Tools screen)
// ---------------------------------------------------------------------------

class SupervisorArticles {
  static const String _dir = 'assets/images/supervisor/';

  static SupervisorArticle? byTitle(String title) => _byTitle[title];

  static const Map<String, SupervisorArticle> _byTitle =
  <String, SupervisorArticle>{
    'Staff Coaching Guides': SupervisorArticle(
      title: 'Staff Coaching Guides',
      subtitle: 'Practical guidance to support and develop your team.',
      image: '${_dir}staff_coaching.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'These guides help you hold supportive, structured coaching conversations that build skills, confidence and accountability in your staff.',
        ),
        SupervisorSection(
          heading: 'What is covered',
          body: 'Each guide is short and ready to use in your next meeting.',
          points: <String>[
            'How to open and structure a coaching conversation',
            'Giving clear, balanced feedback',
            'Setting realistic goals and follow-up dates',
            'Handling difficult conversations with care',
          ],
        ),
        SupervisorSection(
          heading: 'Best used for',
          body:
          'One-to-one supervision, onboarding new staff and regular performance check-ins.',
        ),
      ],
    ),
    'Clinical Supervision Templates': SupervisorArticle(
      title: 'Clinical Supervision Templates',
      subtitle:
      'Ready-to-use templates for effective and consistent supervision.',
      image: '${_dir}clinical_supervision.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'Standard templates keep supervision sessions consistent, well documented and focused on what matters most.',
        ),
        SupervisorSection(
          heading: 'Included templates',
          body: 'Use them as they are or adapt them to your service.',
          points: <String>[
            'Supervision agreement and session plan',
            'Case discussion and reflection form',
            'Action and follow-up tracker',
            'Supervision record for filing',
          ],
        ),
        SupervisorSection(
          heading: 'Tip',
          body:
          'Complete the record straight after the session while the details are fresh.',
        ),
      ],
    ),
    'QA Review Tools': SupervisorArticle(
      title: 'QA Review Tools',
      subtitle: 'Tools to assess quality, identify gaps, and improve practice.',
      image: '${_dir}qa_review.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'Quality assurance tools help you review practice consistently, spot gaps early and track improvement over time.',
        ),
        SupervisorSection(
          heading: 'What you can do',
          body: 'The tools support a simple review cycle.',
          points: <String>[
            'Score practice against clear quality criteria',
            'Record strengths and areas to improve',
            'Agree actions with the staff member',
            'Track progress between reviews',
          ],
        ),
        SupervisorSection(
          heading: 'Tip',
          body:
          'Share the criteria with your team beforehand so reviews feel fair and transparent.',
        ),
      ],
    ),
    'Audit Readiness Checklists': SupervisorArticle(
      title: 'Audit Readiness Checklists',
      subtitle: 'Step-by-step checklists to stay compliant and prepared.',
      image: '${_dir}audit_readiness.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'Be prepared for any audit with checklists that walk you through records, policies and evidence step by step.',
        ),
        SupervisorSection(
          heading: 'Checklist areas',
          body: 'Work through each area and tick items off as you go.',
          points: <String>[
            'Case records and documentation completeness',
            'Policies, procedures and version control',
            'Staff training and supervision evidence',
            'Incident and complaint records',
          ],
        ),
        SupervisorSection(
          heading: 'Tip',
          body:
          'Review the checklists monthly rather than waiting until an audit is announced.',
        ),
      ],
    ),
    'Documentation Review Forms': SupervisorArticle(
      title: 'Documentation Review Forms',
      subtitle: 'Standardized forms to review and provide feedback.',
      image: '${_dir}documentation_review.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'Standardised forms make it easy to review case notes and give staff specific, constructive feedback.',
        ),
        SupervisorSection(
          heading: 'What the forms check',
          body: 'Each form focuses on the essentials of good documentation.',
          points: <String>[
            'Accuracy, clarity and timeliness of notes',
            'Clear assessment, plan and outcomes',
            'Consent and confidentiality requirements',
            'Space for feedback and agreed actions',
          ],
        ),
        SupervisorSection(
          heading: 'Tip',
          body:
          'Highlight what is done well first, then agree one or two priority improvements.',
        ),
      ],
    ),
    'Corrective Action Resources': SupervisorArticle(
      title: 'Corrective Action Resources',
      subtitle:
      'Guidance and templates to plan, track, and follow up on improvements.',
      image: '${_dir}corrective_action.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'When a review or audit finds a gap, these resources help you plan a clear corrective action and make sure it is completed.',
        ),
        SupervisorSection(
          heading: 'What is included',
          body: 'Everything you need from planning to follow-up.',
          points: <String>[
            'Corrective action plan template',
            'Action tracker with owners and due dates',
            'Follow-up and re-review checklist',
            'Guidance on communicating changes to staff',
          ],
        ),
        SupervisorSection(
          heading: 'Tip',
          body:
          'Keep actions small and specific, with one named owner and a date for each.',
        ),
      ],
    ),
  };
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class SupervisorToolArticleScreen extends StatelessWidget {
  const SupervisorToolArticleScreen({
    super.key,
    required this.article,
    this.onDownload,
  });

  final SupervisorArticle article;

  /// Real download logic yahan pass karo. Null ho to snackbar dikhega.
  final VoidCallback? onDownload;

  static const double _bottomPad = 24;
  static const double _bannerHeight = 150;

  void _snack(BuildContext context, String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  TextStyle _t(
      double size, {
        FontWeight w = FontWeight.w400,
        Color? c,
        double h = 1.4,
      }) =>
      AppTypography.style(
        fontSize: size,
        fontWeight: w,
        color: c ?? AppColors.textPrimary,
        height: h,
      );

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: MbgAppHeader.pagePadding(context, bottom: _bottomPad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                MbgAppHeader(
                  title: '',
                  onBack: () => Navigator.of(context).maybePop(),
                  onBell: () => _snack(context, 'Notifications'),
                  onProfile: () => _snack(context, 'Profile'),
                ),
                const SizedBox(height: 16),
                _banner(),
                const SizedBox(height: 18),
                Text(
                  article.title,
                  style: _t(15, w: FontWeight.w800, h: 1.15),
                ),
                const SizedBox(height: 8),
                Text(
                  article.subtitle,
                  style: _t(13, w: FontWeight.w500, c: Colors.black54, h: 1.45),
                ),
                const SizedBox(height: 22),
                for (final s in article.sections) _section(s),
                const SizedBox(height: 4),
                _downloadButton(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _banner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: _bannerHeight,
        child: Image.asset(
          article.image,
          fit: BoxFit.cover,
          width: double.infinity,
          errorBuilder: (_, __, ___) => Container(
            color: AppColors.primary.withOpacity(0.12),
            alignment: Alignment.center,
            child: Icon(
              Icons.image_outlined,
              color: AppColors.primary.withOpacity(0.5),
              size: 32,
            ),
          ),
        ),
      ),
    );
  }

  Widget _section(SupervisorSection s) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            s.heading,
            style: _t(14, w: FontWeight.w700, c: AppColors.primary, h: 1.2),
          ),
          const SizedBox(height: 8),
          Text(
            s.body,
            style: _t(13, c: const Color(0xFF374151), h: 1.6),
          ),
          if (s.points.isNotEmpty) const SizedBox(height: 12),
          for (final p in s.points)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.check_circle,
                      size: 17,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      p,
                      style: _t(14, c: const Color(0xFF374151), h: 1.5),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _downloadButton(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ElevatedButton.icon(
        onPressed: onDownload ??
                () => _snack(context, 'Downloading ${article.title}...'),
        icon: const Icon(Icons.download_rounded, size: 20),
        label: Text(
          article.downloadLabel,
          style: _t(14, w: FontWeight.w700, c: Colors.white, h: 1.1),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}