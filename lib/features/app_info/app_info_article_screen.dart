// lib/features/app_info/app_info_article_screen.dart
//
// Article-style detail page for every card on "What This App Does for You".
// Uses the shared MbgAppHeader, AppColors and AppTypography so it matches
// the rest of the app. Content for all 6 cards lives in AppInfoArticles.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

// ---------------------------------------------------------------------------
// Model
// ---------------------------------------------------------------------------

class ArticleSection {
  const ArticleSection({
    required this.heading,
    required this.body,
    this.points = const <String>[],
  });

  final String heading;
  final String body;
  final List<String> points;
}

class ArticleItem {
  const ArticleItem({
    required this.title,
    required this.subtitle,
    required this.category,
    required this.image,
    required this.readTime,
    required this.callout,
    required this.sections,
  });

  final String title;
  final String subtitle;
  final String category;
  final String image;
  final String readTime;
  final String callout;
  final List<ArticleSection> sections;
}

// ---------------------------------------------------------------------------
// Data  (key = card title on the grid screen)
// ---------------------------------------------------------------------------

class AppInfoArticles {
  static const String _dir = 'assets/images/app_info/';

  static ArticleItem? byTitle(String title) => _byTitle[title];

  static const Map<String, ArticleItem> _byTitle = <String, ArticleItem>{
    'Clinical Guidance': ArticleItem(
      title: 'Clinical Guidance',
      subtitle: 'Evidence-informed strategies you can use right away.',
      category: 'Guidance',
      image: '${_dir}clinical_guidance.jpg',
      readTime: '5 min read',
      callout:
      'Always adapt any strategy to the individual client and follow your organisation\'s protocols.',
      sections: <ArticleSection>[
        ArticleSection(
          heading: 'Overview',
          body:
          'Clinical Guidance brings together short, evidence-informed strategies that you can apply in your daily sessions without long preparation.',
        ),
        ArticleSection(
          heading: 'What you will find',
          body: 'Each guidance note is quick to scan and easy to apply.',
          points: <String>[
            'Step-by-step approaches for common situations',
            'Assessment prompts and key questions to ask',
            'Risk indicators and when to escalate',
            'Documentation tips for clear case notes',
          ],
        ),
        ArticleSection(
          heading: 'How to use it',
          body:
          'Open a topic, read the summary, and use the checklist at the end during or after your session.',
        ),
      ],
    ),
    'Practice Scenarios': ArticleItem(
      title: 'Practice Scenarios',
      subtitle: 'Realistic situations to build your skills and confidence.',
      category: 'Practice',
      image: '${_dir}practice_scenarios.jpg',
      readTime: '4 min read',
      callout:
      'Take your time. There is no single right answer - reflect on why you chose your response.',
      sections: <ArticleSection>[
        ArticleSection(
          heading: 'Overview',
          body:
          'Scenarios are short, realistic case situations that let you rehearse decisions safely before facing them in real practice.',
        ),
        ArticleSection(
          heading: 'How a scenario works',
          body: 'Every scenario follows the same simple flow.',
          points: <String>[
            'Read the situation and the client background',
            'Choose how you would respond',
            'See feedback and the reasoning behind it',
            'Review key learning points at the end',
          ],
        ),
        ArticleSection(
          heading: 'Build confidence',
          body:
          'Repeat scenarios as often as you like. Over time you will notice quicker, calmer decision-making in real sessions.',
        ),
      ],
    ),
    'Practical Tools': ArticleItem(
      title: 'Practical Tools',
      subtitle: 'Checklists, templates and resources for everyday use.',
      category: 'Tools',
      image: '${_dir}practical_tools.jpg',
      readTime: '3 min read',
      callout: 'Templates can be customised to fit your own workflow.',
      sections: <ArticleSection>[
        ArticleSection(
          heading: 'Overview',
          body:
          'A ready-to-use toolkit that saves time on routine work so you can focus more on people.',
        ),
        ArticleSection(
          heading: 'Included tools',
          body: 'Tools are grouped so you can find them in seconds.',
          points: <String>[
            'Session preparation checklists',
            'Intake and review templates',
            'Safety planning worksheets',
            'Client handouts and quick reference sheets',
          ],
        ),
        ArticleSection(
          heading: 'Tips',
          body:
          'Keep your most-used tools handy and check back regularly as new resources are added.',
        ),
      ],
    ),
    'Training & Learning': ArticleItem(
      title: 'Training & Learning',
      subtitle: 'Short, focused content to grow your knowledge and practice.',
      category: 'Training',
      image: '${_dir}training_learning.jpg',
      readTime: '4 min read',
      callout: 'Even 10 minutes a day of focused learning adds up quickly.',
      sections: <ArticleSection>[
        ArticleSection(
          heading: 'Overview',
          body:
          'Bite-sized lessons designed to fit around a busy schedule, covering both core skills and new developments.',
        ),
        ArticleSection(
          heading: 'Learning formats',
          body: 'Choose the format that suits you best.',
          points: <String>[
            'Short reading modules',
            'Quick knowledge checks',
            'Guided reflection exercises',
            'Progress tracking across topics',
          ],
        ),
        ArticleSection(
          heading: 'Keep growing',
          body:
          'Set small weekly goals and revisit completed modules to keep your knowledge fresh.',
        ),
      ],
    ),
    'Ask a Consultant': ArticleItem(
      title: 'Ask a Consultant',
      subtitle: 'Get expert input and practical advice on your questions.',
      category: 'Consult',
      image: '${_dir}ask_consultant.jpg',
      readTime: '3 min read',
      callout:
      'Reaching out for a consultation is a sign of good practice, not a weakness.',
      sections: <ArticleSection>[
        ArticleSection(
          heading: 'Overview',
          body:
          'Book a consultation to discuss complex cases, get guidance, or reflect on difficult situations with an experienced professional.',
        ),
        ArticleSection(
          heading: 'How it works',
          body: 'Getting support takes only a few steps.',
          points: <String>[
            'Open the Consult tab',
            'Pick a date and time that suits you',
            'Share a short summary of your question',
            'Join your session and receive follow-up notes',
          ],
        ),
      ],
    ),
    'Crisis Updates': ArticleItem(
      title: 'Crisis Updates',
      subtitle: 'Timely alerts and guidance when situations change.',
      category: 'Alerts',
      image: '${_dir}crisis_updates.jpg',
      readTime: '2 min read',
      callout:
      'In an emergency, contact your local emergency services immediately.',
      sections: <ArticleSection>[
        ArticleSection(
          heading: 'Overview',
          body:
          'Stay informed with timely notifications about urgent changes, service updates and important announcements.',
        ),
        ArticleSection(
          heading: 'What you will receive',
          body: 'Alerts are kept short and clear.',
          points: <String>[
            'Urgent service notices',
            'Updated contact and referral information',
            'Policy and protocol changes',
          ],
        ),
        ArticleSection(
          heading: 'Notifications',
          body:
          'Turn on notifications from the bell icon so you never miss a critical update.',
        ),
      ],
    ),
  };
}

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class AppInfoArticleScreen extends StatelessWidget {
  const AppInfoArticleScreen({super.key, required this.article});

  final ArticleItem article;

  static const double _bottomPad = 24;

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
                _heroImage(),
                const SizedBox(height: 18),
                _metaRow(),
                const SizedBox(height: 12),
                Text(
                  article.title,
                  style: _t(20, w: FontWeight.w800, h: 1.15),
                ),
                const SizedBox(height: 8),
                Text(
                  article.subtitle,
                  style: _t(13, w: FontWeight.w500, c: Colors.black54, h: 1.45),
                ),
                const SizedBox(height: 22),
                for (final s in article.sections) _section(s),
                _callout(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _heroImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Image.asset(
          article.image,
          fit: BoxFit.cover,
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

  Widget _metaRow() {
    return Row(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.10),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            article.category,
            style: _t(10, w: FontWeight.w600, c: AppColors.primary, h: 1.1),
          ),
        ),
        const SizedBox(width: 12),
        const Icon(Icons.schedule, size: 16, color: Colors.black45),
        const SizedBox(width: 4),
        Text(
          article.readTime,
          style: _t(10, w: FontWeight.w500, c: Colors.black54, h: 1.1),
        ),
      ],
    );
  }

  Widget _section(ArticleSection s) {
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
                      style: _t(13, c: const Color(0xFF374151), h: 1.5),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _callout() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.10),
        borderRadius: BorderRadius.circular(14),
        border: Border(
          left: BorderSide(color: AppColors.primary, width: 4),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.lightbulb_outline, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              article.callout,
              style: _t(12, w: FontWeight.w500, h: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}