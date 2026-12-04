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
  static const String _dirr = 'assets/images/';

  static SupervisorArticle? byTitle(String title) => _byTitle[title];

  static const Map<String, SupervisorArticle> _byTitle =
  <String, SupervisorArticle>{
    // 1 ---------------------------------------------------------------
    'Clinical Supervision Templates': SupervisorArticle(
      title: 'Clinical Supervision Templates',
      subtitle: 'Ready-to-use templates for effective, consistent supervision.',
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
    // 2 ---------------------------------------------------------------
    'Documentation Review Checklists': SupervisorArticle(
      title: 'Documentation Review Checklists',
      subtitle: 'Checklists to review documentation and give clear feedback.',
      image: '${_dir}documentation_review.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'These checklists make it easy to review case notes consistently and give staff specific, constructive feedback.',
        ),
        SupervisorSection(
          heading: 'What the checklists cover',
          body: 'Each checklist focuses on the essentials of good documentation.',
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
    // 3 ---------------------------------------------------------------
    'Performance Coaching Guides': SupervisorArticle(
      title: 'Performance Coaching Guides',
      subtitle: 'Practical guides to coach staff and strengthen performance.',
      image: '${_dirr}event_thumb.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'These guides help you hold supportive, structured coaching conversations that build skills, confidence and accountability.',
        ),
        SupervisorSection(
          heading: 'What is covered',
          body: 'Each guide is short and ready to use in your next meeting.',
          points: <String>[
            'How to open and structure a coaching conversation',
            'Setting clear performance goals',
            'Giving balanced, specific feedback',
            'Agreeing follow-up dates and next steps',
          ],
        ),
        SupervisorSection(
          heading: 'Best used for',
          body:
          'One-to-one supervision, regular performance check-ins and development planning.',
        ),
      ],
    ),
    // 4 ---------------------------------------------------------------
    'Case Consultation Discussion Guides': SupervisorArticle(
      title: 'Case Consultation Discussion Guides',
      subtitle: 'Structured prompts to guide case consultation conversations.',
      image: '${_dirr}event_thumb1.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'Use these guides to run focused case consultations where the team can think through complex cases together.',
        ),
        SupervisorSection(
          heading: 'What is included',
          body: 'Prompts and structures for a productive discussion.',
          points: <String>[
            'Case presentation outline',
            'Reflective questions for the group',
            'Risk and safety discussion prompts',
            'Agreed actions and follow-up record',
          ],
        ),
        SupervisorSection(
          heading: 'Tip',
          body:
          'Keep each consultation time-boxed and finish with one clear next step per case.',
        ),
      ],
    ),
    // 5 ---------------------------------------------------------------
    'Trauma-Informed Supervision Resources': SupervisorArticle(
      title: 'Trauma-Informed Supervision Resources',
      subtitle: 'Resources to supervise with a trauma-informed approach.',
      image: '${_dirr}expert_support.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'These resources help supervisors create a safe, supportive space that recognises the impact of trauma on both clients and staff.',
        ),
        SupervisorSection(
          heading: 'Key principles',
          body: 'Build these into everyday supervision.',
          points: <String>[
            'Safety, trust and transparency',
            'Choice, collaboration and empowerment',
            'Recognising vicarious trauma and burnout',
            'Supporting staff wellbeing and reflection',
          ],
        ),
        SupervisorSection(
          heading: 'Tip',
          body:
          'Check in on staff wellbeing at the start of each session, not only on caseload.',
        ),
      ],
    ),
    // 6 ---------------------------------------------------------------
    'Staff Development & Onboarding Tools': SupervisorArticle(
      title: 'Staff Development & Onboarding Tools',
      subtitle: 'Tools to onboard new staff and support ongoing growth.',
      image: '${_dirr}fn_notes.png',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'Help new team members settle in quickly and give every staff member a clear path to grow.',
        ),
        SupervisorSection(
          heading: 'What is included',
          body: 'Tools for the first day and for long-term development.',
          points: <String>[
            'New staff onboarding checklist',
            '30-60-90 day plan template',
            'Skills and training needs review',
            'Personal development plan form',
          ],
        ),
        SupervisorSection(
          heading: 'Tip',
          body:
          'Schedule the first supervision session in the first week so expectations are clear early.',
        ),
      ],
    ),
    // 7 ---------------------------------------------------------------
    'Quality Assurance & Audit Readiness Checklists': SupervisorArticle(
      title: 'Quality Assurance & Audit Readiness Checklists',
      subtitle: 'Step-by-step checklists to stay compliant and audit-ready.',
      image: '${_dirr}fn_trust.png',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'Review practice consistently and be prepared for any audit with checklists that walk you through records, policies and evidence.',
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
    // 8 ---------------------------------------------------------------
    'Difficult Conversation & Corrective Feedback Guides': SupervisorArticle(
      title: 'Difficult Conversation & Corrective Feedback Guides',
      subtitle: 'Guidance for handling hard conversations and giving feedback.',
      image: '${_dirr}man2.png',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'These guides help you prepare for and hold difficult conversations with clarity, respect and a focus on improvement.',
        ),
        SupervisorSection(
          heading: 'What is covered',
          body: 'Practical steps from preparation to follow-up.',
          points: <String>[
            'Preparing for the conversation',
            'Describing the issue with specific examples',
            'Listening and responding to the staff member',
            'Agreeing a corrective action plan and review date',
          ],
        ),
        SupervisorSection(
          heading: 'Tip',
          body:
          'Keep actions small and specific, with one named owner and a date for each.',
        ),
      ],
    ),
    // 9 ---------------------------------------------------------------
    'Sample Supervision Agendas & Forms': SupervisorArticle(
      title: 'Sample Supervision Agendas & Forms',
      subtitle: 'Sample agendas and forms to plan and document supervision.',
      image: '${_dirr}training.jpg',
      sections: <SupervisorSection>[
        SupervisorSection(
          heading: 'Overview',
          body:
          'Ready-made agendas and forms help you plan each supervision session and keep a clear record of what was agreed.',
        ),
        SupervisorSection(
          heading: 'Included samples',
          body: 'Pick the format that fits your session.',
          points: <String>[
            'Standard one-to-one supervision agenda',
            'Group supervision agenda',
            'Supervision notes and action form',
            'Annual supervision summary',
          ],
        ),
        SupervisorSection(
          heading: 'Tip',
          body:
          'Share the agenda with the staff member a day before so they can bring their own topics.',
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
          alignment: const Alignment(0, -0.8),// चेहरा/बाल ऊपर से नहीं कटेंगे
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