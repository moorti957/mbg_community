// lib/features/community/widgets/community_tab_views.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../models/community_details_models.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';

// ==========================================
// RESOURCES TAB
// ==========================================
class CommunityResourcesTab extends StatelessWidget {
  final List<CommunityResource> resources;
  final void Function(CommunityResource) onTap;

  const CommunityResourcesTab({
    super.key,
    required this.resources,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (resources.isEmpty) {
      return _emptyState('No resources yet');
    }
    return ListView.separated(
      padding: EdgeInsets.all(16.0),
      itemCount: resources.length,
      separatorBuilder: (_, __) => SizedBox(height: 8.0),
      itemBuilder: (context, i) {
        final r = resources[i];
        return GestureDetector(
          onTap: () => onTap(r),
          child: Container(
            padding: EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.insert_drive_file_outlined,
                  color: AppColors.primaryGreen,
                  size: 24.0,
                ),
                SizedBox(width: 12.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r.title,
                        style: AppTypography.style(color: AppColors.darkGray),
                      ),
                      if (r.description != null)
                        Padding(
                          padding: EdgeInsets.only(top: 2.0),
                          child: Text(
                            r.description!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.style(
                              color: AppColors.mediumGray,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: AppColors.mediumGray,
                  size: 18.0,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==========================================
// EVENTS TAB
// ==========================================
class CommunityEventsTab extends StatelessWidget {
  final List<CommunityEvent> events;
  final void Function(CommunityEvent) onTap;

  const CommunityEventsTab({
    super.key,
    required this.events,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return _emptyState('No events scheduled');
    }
    return ListView.separated(
      padding: EdgeInsets.all(16.0),
      itemCount: events.length,
      separatorBuilder: (_, __) => SizedBox(height: 8.0),
      itemBuilder: (context, i) {
        final e = events[i];
        return GestureDetector(
          onTap: () => onTap(e),
          child: Container(
            padding: EdgeInsets.all(12.0),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.event_outlined,
                  color: AppColors.primaryGreen,
                  size: 24.0,
                ),
                SizedBox(width: 12.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        e.title,
                        style: AppTypography.style(color: AppColors.darkGray),
                      ),
                      if (e.startsAt != null)
                        Padding(
                          padding: EdgeInsets.only(top: 2.0),
                          child: Text(
                            _formatDate(e.startsAt!),
                            style: AppTypography.style(
                              color: AppColors.mediumGray,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: AppColors.mediumGray,
                  size: 18.0,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _formatDate(DateTime d) =>
      '${d.day}/${d.month}/${d.year} at ${d.hour}:${d.minute.toString().padLeft(2, '0')}';
}

// ==========================================
// MEMBERS TAB
// ==========================================
class CommunityMembersTab extends StatelessWidget {
  final List<CommunityMember> members;
  final void Function(CommunityMember) onTap;

  const CommunityMembersTab({
    super.key,
    required this.members,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (members.isEmpty) return _emptyState('No members yet');
    return ListView.separated(
      padding: EdgeInsets.all(16.0),
      itemCount: members.length,
      separatorBuilder: (_, __) => SizedBox(height: 8.0),
      itemBuilder: (context, i) {
        final m = members[i];
        return GestureDetector(
          onTap: () => onTap(m),
          child: Container(
            padding: EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20.0,
                  backgroundColor: AppColors.primaryGreenTint15,
                  backgroundImage:
                      (m.avatarUrl != null && m.avatarUrl!.isNotEmpty)
                      ? NetworkImage(m.avatarUrl!)
                      : null,
                  child: (m.avatarUrl == null || m.avatarUrl!.isEmpty)
                      ? Icon(
                          Icons.person,
                          color: AppColors.primaryGreen,
                          size: 18.0,
                        )
                      : null,
                ),
                SizedBox(width: 12.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        m.name,
                        style: AppTypography.style(color: AppColors.darkGray),
                      ),
                      Text(
                        m.role,
                        style: AppTypography.style(color: AppColors.mediumGray),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==========================================
// ABOUT TAB
// ==========================================
class CommunityAboutTab extends StatelessWidget {
  final CommunityDetails community;

  const CommunityAboutTab({super.key, required this.community});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.0),
      children: [
        Text(
          'About this community',
          style: AppTypography.style(color: AppColors.darkGray),
        ),
        SizedBox(height: 8.0),
        Text(
          community.description,
          style: AppTypography.style(color: AppColors.mediumGray),
        ),
        SizedBox(height: 20.0),
        _infoRow('Category', community.category),
        _infoRow('Members', '${community.memberCount}'),
      ],
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: AppTypography.style(color: AppColors.mediumGray),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTypography.style(
                color: AppColors.darkGray,
                fontSize: 13.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// SHARED EMPTY STATE
// ==========================================
Widget _emptyState(String msg) {
  return Center(
    child: Padding(
      padding: EdgeInsets.all(32.0),
      child: Text(msg, style: AppTypography.style(size: 14)),
    ),
  );
}
