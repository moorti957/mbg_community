// lib/features/events/widgets/event_card.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import '../../../core/theme/color_themes.dart';
import '../../../core/theme/typography.dart';
import '../models/event_model.dart';
import 'attendee_avatar_stack.dart';

// =====================================================
// GRID CARD (Upcoming) — unchanged
// =====================================================
class EventCard extends StatelessWidget {
  final EventModel event;
  final VoidCallback onBookmark;
  final VoidCallback onRegister;
  final VoidCallback? onTap;

  const EventCard({
    super.key,
    required this.event,
    required this.onBookmark,
    required this.onRegister,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: AppColors.loginInputBorder, width: 1.0),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowSoft03,
              blurRadius: 6.0,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(6, 6, 6, 0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: AspectRatio(
                  aspectRatio: 1.55,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        event.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => ColoredBox(
                          color: AppColors.imageFallbackBg,
                          child: Icon(
                            Icons.image_outlined,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 6,
                        left: 6,
                        child: CategoryBadge(label: event.category),
                      ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: BookmarkButton(
                          isBookmarked: event.isBookmarked,
                          onTap: onBookmark,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(8, 8, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    event.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style().copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      height: 1.3,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    event.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style().copyWith(
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 6),
                  MetaRow(
                    icon: Icons.calendar_today_outlined,
                    label: event.dateLabel,
                  ),
                  SizedBox(height: 2),
                  MetaRow(icon: Icons.access_time, label: event.timeLabel),
                  SizedBox(height: 2),
                  MetaRow(
                    icon: Icons.location_on_outlined,
                    label: event.location,
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: AttendeeAvatarStack(
                          imageUrls: event.attendeeAvatarUrls,
                          countLabel: event.attendeeCountLabel,
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// HORIZONTAL CARD (used on Upcoming / My Events / Past)
// Image on the left stretches to the full card height.
// Attendee avatars removed.
// =====================================================
class EventCardHorizontal extends StatelessWidget {
  final EventModel event;
  final VoidCallback onBookmark;
  final VoidCallback onAction;
  final VoidCallback? onTap;

  const EventCardHorizontal({
    super.key,
    required this.event,
    required this.onBookmark,
    required this.onAction,
    this.onTap,
  });



  String get _actionLabel {
    if (event.isWaitlisted)     return 'Registered';
    if (event.isRegistered) {
      return event.meetingUrl != null ? 'Join Event' : 'View Details';
    }
    return 'Register';
  }

  bool get _isPrimaryAction {
    return event.isRegistered && event.meetingUrl != null;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.0),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(10.0),
          border: Border.all(color: AppColors.loginInputBorder, width: 1.0),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowSoft03,
              blurRadius: 4.0,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ---------- LEFT: Image (full card height) ----------
              Padding(
                padding: EdgeInsets.all(6),
                child: SizedBox(
                  width: 118,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: ConstrainedBox(
                      // card kitna bhi chhota ho, image itni height se kam nahi hogi
                      constraints: BoxConstraints(minHeight: 150),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.network(
                              event.imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => ColoredBox(
                                color: AppColors.imageFallbackBg,
                                child: Icon(
                                  Icons.image_outlined,
                                  color: AppColors.textSecondary,
                                  size: 18,
                                ),
                              ),
                            ),
                          ),

                            Positioned(
                              top: 4,
                              left: 4,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: event.isWaitlisted
                                      ? AppColors.waitlistCream
                                      : AppColors.mint,
                                  borderRadius: BorderRadius.circular(4),
                                ),

                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // ---------- RIGHT COLUMN: Event Details ----------
              // ---------- RIGHT COLUMN: Event Details ----------
              Expanded(
                child: Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(4, 8, 8, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Category badge (bookmark ab yahan se hata diya)
                          Row(
                            children: [
                              Flexible(child: CategoryBadge(label: event.category)),
                            ],
                          ),
                          SizedBox(height: 5),

                          // Title
                          Text(
                            event.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.style().copyWith(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              height: 1.3,
                            ),
                          ),
                          SizedBox(height: 5),

                          // Date / Time / Location
                          MetaRow(
                            icon: Icons.calendar_today_outlined,
                            label: event.dateLabel,
                          ),
                          SizedBox(height: 2),
                          MetaRow(icon: Icons.access_time, label: event.timeLabel),
                          SizedBox(height: 2),
                          MetaRow(
                            icon: Icons.location_on_outlined,
                            label: event.location,
                          ),
                          SizedBox(height: 6),

                          // Action button — poori width
                          SizedBox(
                            width: double.infinity,
                            child: _buildActionButton(),
                          ),
                        ],
                      ),
                    ),

                    // ---------- Bookmark: right edge corner ----------
                    Positioned(
                      top: 6,
                      right: 6,
                      child: BookmarkButton(
                        isBookmarked: event.isBookmarked,
                        onTap: onBookmark,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton() {
    final isPrimary = _isPrimaryAction;
    const double h = 28;
    const double circle = h - 6;

    // Join Event => dark filled pill (video icon ke saath)
    if (isPrimary) {
      return Material(
        color: AppColors.primaryLight,
        shape: StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onAction,
          child: SizedBox(
            height: h,
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.videocam_outlined,
                    size: 13,
                    color: AppColors.surface,
                  ),
                  SizedBox(width: 5),
                  Text(
                    _actionLabel,
                    maxLines: 1,
                    style: AppTypography.style().copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.surface,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    // Register / View Details / Manage Waitlist => mint pill,
    // teal text, dark circle ke andar white arrow ("Learn More" jaisa).
    return Material(
      color: AppColors.primaryLight,
      shape: StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onAction,
        child: SizedBox(
          height: h,
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _actionLabel,
                    maxLines: 1,
                    softWrap: false,
                    style: AppTypography.style().copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(width: 6),
                  Container(

                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 12,
                      color: AppColors.surface,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================
// HORIZONTAL CARD — PAST EVENTS (unchanged)
// =====================================================
class EventCardPast extends StatelessWidget {
  final EventModel event;
  final VoidCallback onBookmark;
  final VoidCallback onWatchRecording;
  final VoidCallback? onTap;

  const EventCardPast({
    super.key,
    required this.event,
    required this.onBookmark,
    required this.onWatchRecording,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.0),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(color: AppColors.loginInputBorder, width: 1.0),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowSoft03,
              blurRadius: 6.0,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: 130,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      event.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => ColoredBox(
                        color: AppColors.imageFallbackBg,
                        child: Icon(
                          Icons.image_outlined,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.textPrimaryOverlay65,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Past Event',
                          style: AppTypography.style(
                            size: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    if (event.recordingDuration != null)
                      Positioned(
                        bottom: 6,
                        left: 6,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.textPrimaryOverlay75,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.play_arrow_rounded,
                                size: 11,
                                color: AppColors.textOnPrimary,
                              ),
                              SizedBox(width: 2),
                              Text(
                                event.recordingDuration!,
                                style: AppTypography.style(
                                  size: 14,
                                  color: AppColors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(10, 10, 8, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CategoryBadge(label: event.category),
                          Spacer(),
                          BookmarkButton(
                            isBookmarked: event.isBookmarked,
                            onTap: onBookmark,
                            size: 28,
                          ),
                        ],
                      ),
                      SizedBox(height: 6),
                      Text(
                        event.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style().copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          height: 1.3,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        event.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.style().copyWith(
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 6),
                      MetaRow(
                        icon: Icons.calendar_today_outlined,
                        label: event.dateLabel,
                      ),
                      SizedBox(height: 3),
                      MetaRow(
                        icon: Icons.location_on_outlined,
                        label: event.location,
                      ),
                      SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: AttendeeAvatarStack(
                              imageUrls: event.attendeeAvatarUrls,
                              countLabel: event.attendeeCountLabel,
                            ),
                          ),
                          SizedBox(width: 6),
                          _buildWatchButton(),
                        ],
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

  Widget _buildWatchButton() {
    return GestureDetector(
      onTap: onWatchRecording,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: AppColors.primary, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.play_circle_outline_rounded,
              size: 12,
              color: AppColors.primary,
            ),
            SizedBox(width: 4),
            Text(
              'Watch Recording',
              style: AppTypography.style(
                size: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// SHARED SUB-WIDGETS (unchanged)
// =====================================================
class CategoryBadge extends StatelessWidget {
  final String label;
  const CategoryBadge({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    switch (label.toLowerCase()) {
      case 'webinar':
        bg = AppColors.mint;
        fg = AppColors.primary;
        break;
      case 'workshop':
        bg = AppColors.categoryWorkshopBg;
        fg = AppColors.categoryWorkshopFg;
        break;
      case 'networking':
        bg = AppColors.categoryNetworkingBg;
        fg = AppColors.categoryNetworkingFg;
        break;
      case 'conference':
        bg = AppColors.categoryConferenceBg;
        fg = AppColors.categoryConferenceFg;
        break;
      default:
        bg = AppColors.mint;
        fg = AppColors.primary;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.0, vertical: 3.0),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(5.0),
      ),
      child: Text(
        label,
        style: AppTypography.style(
          size: 11,
          color: fg,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class BookmarkButton extends StatelessWidget {
  final bool isBookmarked;
  final VoidCallback onTap;
  final double size;

  const BookmarkButton({
    super.key,
    required this.isBookmarked,
    required this.onTap,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.all(3.0),
        decoration: BoxDecoration(
          color: AppColors.surfaceOverlay90,
          shape: BoxShape.circle,
        ),
        child: Icon(
          isBookmarked ? Icons.bookmark : Icons.bookmark_border,
          size: size * 0.65,
          color: isBookmarked ? AppColors.primary : AppColors.textSecondary,
        ),
      ),
    );
  }
}

class MetaRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const MetaRow({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 10.0, color: AppColors.textSecondary),
        SizedBox(width: 3.0),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.style().copyWith(fontSize: 12),
          ),
        ),
      ],
    );
  }
}

class RegisterButton extends StatelessWidget {
  final bool isRegistered;
  final VoidCallback onTap;
  const RegisterButton({
    super.key,
    required this.isRegistered,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isRegistered ? null : onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 5.0),
        decoration: BoxDecoration(
          color: isRegistered
              ? AppColors.registeredInactive
              : AppColors.primary,
          borderRadius: BorderRadius.circular(5.0),
        ),
        child: Text(
          isRegistered ? 'Registered' : 'Register',
          style: AppTypography.style(size: 13, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}