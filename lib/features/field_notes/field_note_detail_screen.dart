import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/features/ask_expert/ask_expert_form_screen.dart';
import 'service/saved_resources_service.dart';
import 'package:mbg_community/features/field_notes/models/field_resource.dart';
import 'package:mbg_community/widgets/mbg_hero_banner.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';
import 'package:mbg_community/core/navigation/app_router.dart';

class FieldNoteDetailScreen extends StatelessWidget {
  final FieldResource resource;

  const FieldNoteDetailScreen({super.key, required this.resource});

  LinearGradient get _darkGradient => LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [AppColors.primary, AppColors.primaryLight],
  );

  // Common white card with a light border, used by most sections.
  BoxDecoration _cardBox(double s) => BoxDecoration(
    color: AppColors.surface,
    borderRadius: BorderRadius.circular(12 * s),
    border: Border.all(color: AppColors.primary.withOpacity(0.15)),
  );

  @override
  Widget build(BuildContext context) {
    final s = MediaQuery.sizeOf(context).width / 308;
    // Same left / right gap + top gap as the shared app bar.
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // ---------- APP BAR (shared, same as every screen) ----------
            Padding(
              padding: MbgAppHeader.pagePadding(
                context,
                bottom: 0,
              ).copyWith(bottom: 0),
              child: _DetailHeader(resource: resource),
            ),
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: edge),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 14 * hu),
                      _hero(s),
                      SizedBox(height: 10 * s),
                      _meta(s),
                      SizedBox(height: 12 * s),
                      _summary(s),
                      SizedBox(height: 12 * s),
                      _takeaways(s),
                      SizedBox(height: 12 * s),
                      _takeAction(s),
                      SizedBox(height: 16 * s),
                      _relatedTools(s),
                      SizedBox(height: 12 * s),
                      _openScenario(s),
                      SizedBox(height: 12 * s),
                      _askConsultant(context, s),
                      SizedBox(height: 20 * s),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // HERO — shared MbgHeroBanner (same design on every screen).
  // Category chip pehle banner ke andar tha; standard banner mein sirf
  // title + description hote hain, isliye chip ab banner ke neeche hai.
  Widget _hero(double s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MbgHeroBanner(
          image: resource.imagePath,
          title: resource.title,
          description: resource.description,
          // Resource titles lambe ho sakte hain — 2 lines tak wrap honge.
          titleMaxLines: 2,
        ),
        if (resource.category.trim().isNotEmpty) ...[
          SizedBox(height: 10 * s),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 8 * s,
              vertical: 4 * s,
            ),
            decoration: BoxDecoration(
              color: AppColors.chipBackground,
              borderRadius: BorderRadius.circular(6 * s),
            ),
            child: Text(
              resource.category,
              style: AppTypography.style(
                size: 8 * s,
                color: AppColors.primary,
                weight: FontWeight.w700,
                height: 1.2,
              ),
            ),
          ),
        ],
      ],
    );
  }

  // META
  Widget _meta(double s) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4 * s),
      child: Row(
        children: [
          Icon(
            Icons.calendar_today_outlined,
            size: 12 * s,
            color: AppColors.textPrimary,
          ),
          SizedBox(width: 6 * s),
          Text(
            resource.publishedLabel,
            style: AppTypography.style(size: 9.6 * s),
          ),
          SizedBox(width: 20 * s),
          Icon(
            Icons.access_time_rounded,
            size: 12 * s,
            color: AppColors.textPrimary,
          ),
          SizedBox(width: 6 * s),
          Text(
            resource.readingTime,
            style: AppTypography.style(size: 9.6 * s),
          ),
        ],
      ),
    );
  }

  // 30-SECOND SUMMARY (text only)
  Widget _summary(double s) {
    return Container(
      padding: EdgeInsets.all(12 * s),
      decoration: _cardBox(s),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 30 * s,
            height: 30 * s,
            decoration: BoxDecoration(
              color: AppColors.iconBackground,
              borderRadius: BorderRadius.circular(8 * s),
            ),
            child: Icon(
              Icons.bolt_rounded,
              size: 18 * s,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 10 * s),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '30-Second Summary',
                  style: AppTypography.style(
                    size: 11.5 * s,
                    color: AppColors.textPrimary,
                    weight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 3 * s),
                Text(
                  'A quick overview of how harm reduction builds trust, reduces risk, and supports client goals.',
                  style: AppTypography.style(
                    size: 10 * s,
                    color: AppColors.textBody,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // KEY TAKEAWAYS
  Widget _takeaways(double s) {
    Widget item(String t, {bool last = false}) => Padding(
      padding: EdgeInsets.only(bottom: last ? 0 : 8 * s),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 16 * s,
            height: 16 * s,
            margin: EdgeInsets.only(top: 1 * s),
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_rounded,
              size: 11 * s,
              color: AppColors.surface,
            ),
          ),
          SizedBox(width: 10 * s),
          Expanded(
            child: Text(
              t,
              style: AppTypography.style(
                size: 10.4 * s,
                color: AppColors.textPrimary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );

    return Container(
      padding: EdgeInsets.all(12 * s),
      decoration: _cardBox(s),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Key Takeaways',
            style: AppTypography.heading(
              size: 14 * s,
              color: AppColors.textPrimary,
              weight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 10 * s),
          item('Use a nonjudgmental, person-centered approach.'),
          item('Focus on safety and practical risk reduction.'),
          item(
            'Build trust to support lasting engagement and change.',
            last: true,
          ),
        ],
      ),
    );
  }

  // TAKE ACTION
  Widget _takeAction(double s) {
    return Container(
      padding: EdgeInsets.all(12 * s),
      decoration: BoxDecoration(
        gradient: _darkGradient,
        borderRadius: BorderRadius.circular(12 * s),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.track_changes_rounded,
            size: 26 * s,
            color: AppColors.surface,
          ),
          SizedBox(width: 10 * s),
          Container(
            width: 1,
            height: 32 * s,
            color: AppColors.surface.withOpacity(0.5),
          ),
          SizedBox(width: 10 * s),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Take Action',
                  style: AppTypography.style(
                    size: 12 * s,
                    color: AppColors.surface,
                    weight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 3 * s),
                Text(
                  'Use one harm-reduction strategy in your next client conversation and note the outcome.',
                  style: AppTypography.style(
                    size: 10 * s,
                    color: AppColors.surface,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10 * s),
          Container(
            width: 24 * s,
            height: 24 * s,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.arrow_forward_rounded,
              size: 14 * s,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  // RELATED TOOLS
  Widget _relatedTools(double s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 2 * s),
          child: Text(
            'Related Tools',
            style: AppTypography.heading(
              size: 14 * s,
              color: AppColors.textPrimary,
              weight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(height: 8 * s),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _tool(
                  s,
                  Icons.checklist_rtl_rounded,
                  'Harm Reduction Checklist',
                ),
              ),
              SizedBox(width: 8 * s),
              Expanded(
                child: _tool(
                  s,
                  Icons.menu_book_outlined,
                  'Client Conversation Guide',
                ),
              ),
              SizedBox(width: 8 * s),
              Expanded(
                child: _tool(
                  s,
                  Icons.description_outlined,
                  'Safety Planning Template',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tool(double s, IconData icon, String label) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(10 * s),
      child: InkWell(
        borderRadius: BorderRadius.circular(10 * s),
        onTap: () {
          // TODO: open tool
        },
        child: Container(
          padding: EdgeInsets.all(10 * s),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10 * s),
            border: Border.all(
              color: AppColors.primary.withOpacity(0.15),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(icon, size: 21 * s, color: AppColors.primary),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 12 * s,
                    color: AppColors.primary,
                  ),
                ],
              ),
              SizedBox(height: 8 * s),
              Text(
                label,
                style: AppTypography.style(
                  size: 9.2 * s,
                  color: AppColors.textPrimary,
                  weight: FontWeight.w700,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // OPEN SCENARIO
  Widget _openScenario(double s) {
    return Container(
      padding: EdgeInsets.all(12 * s),
      decoration: _cardBox(s),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/communication_icon_transparent.png',
            width: 52 * s,
            height: 52 * s,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) =>
                SizedBox(width: 52 * s, height: 52 * s),
          ),
          SizedBox(width: 12 * s),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Open Scenario',
                  style: AppTypography.style(
                    size: 11.5 * s,
                    color: AppColors.textPrimary,
                    weight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4 * s),
                Text.rich(
                  TextSpan(
                    style: AppTypography.style(
                      size: 10 * s,
                      color: AppColors.textBody,
                      height: 1.4,
                    ),
                    children: [
                      TextSpan(
                        text:
                        'A client says, "I\'m not ready to stop drinking, but I do want to be safer."\n',
                      ),
                      TextSpan(
                        text: 'How would you respond?',
                        style: AppTypography.style(
                          size: 10 * s,
                          color: AppColors.textPrimary,
                          weight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ASK CONSULTANT
  Widget _askConsultant(BuildContext context, double s) {
    return Container(
      padding: EdgeInsets.all(12 * s),
      decoration: BoxDecoration(
        gradient: _darkGradient,
        borderRadius: BorderRadius.circular(12 * s),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 28 * s,
            height: 28 * s,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.surface,
                width: 1.6,
              ),
            ),
            child: Icon(
              Icons.question_mark_rounded,
              size: 15 * s,
              color: AppColors.surface,
            ),
          ),
          SizedBox(width: 10 * s),
          Container(
            width: 1,
            height: 32 * s,
            color: AppColors.surface.withOpacity(0.5),
          ),
          SizedBox(width: 10 * s),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ask Consultant',
                  style: AppTypography.style(
                    size: 12 * s,
                    color: AppColors.surface,
                    weight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 3 * s),
                Text(
                  'Have a question about this topic? Get expert guidance from a consultant.',
                  style: AppTypography.style(
                    size: 9.6 * s,
                    color: AppColors.surface,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10 * s),
          Material(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8 * s),
            child: InkWell(
              borderRadius: BorderRadius.circular(8 * s),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AskExpertFormScreen(initialTopic: 0),
                  ),
                );
              },
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 11 * s,
                  vertical: 7 * s,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Ask Now',
                      style: AppTypography.style(
                        size: 9.8 * s,
                        color: AppColors.primary,
                        weight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(width: 3 * s),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 13 * s,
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

// APP BAR — shared MbgAppHeader (back + bookmark/profile, no title).
// Bookmark ka saara logic (SavedResourcesService, busy state, snackbar)
// pehle jaisa hai; bas ab ye header ke same circle style mein dikhta hai.
class _DetailHeader extends StatefulWidget {
  const _DetailHeader({required this.resource});

  final FieldResource resource;

  @override
  State<_DetailHeader> createState() => _DetailHeaderState();
}

class _DetailHeaderState extends State<_DetailHeader> {
  final SavedResourcesService _service =
      SavedResourcesService.instance;

  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _service.ensureLoaded();
  }

  Future<void> _toggle() async {
    if (_busy) return;

    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final saved = await _service.toggle(widget.resource);

      if (!mounted) return;

      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          _snack(
            saved
                ? 'Saved to My Saved Resources'
                : 'Removed from My Saved Resources',
          ),
        );
    } catch (_) {
      if (!mounted) return;

      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          _snack('Something went wrong. Please try again.'),
        );
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  SnackBar _snack(String text) => SnackBar(
    content: Text(
      text,
      style: AppTypography.style(
        size: 13,
        color: AppColors.surface,
        weight: FontWeight.w600,
      ),
    ),
    backgroundColor: AppColors.primary,
    behavior: SnackBarBehavior.floating,
    duration: const Duration(seconds: 2),
    margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _service,
      builder: (context, _) {
        final saved = _service.isSaved(widget.resource.id);

        return MbgAppHeader(
          // App bar mein screen ka naam nahi — title banner mein dikhta hai.
          title: '',
          onBack: () => Navigator.of(context).maybePop(),
          actions: [
            MbgHeaderAction(
              icon: saved
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              tooltip: saved ? 'Remove bookmark' : 'Save resource',
              onTap: _toggle,
            ),

            MbgHeaderAction(
              icon: Icons.person_outline_rounded,
              tooltip: 'Profile',
              onTap: () => AppRouter.navigateToMyProfile(context),
            ),
          ],
        );
      },
    );
  }
}