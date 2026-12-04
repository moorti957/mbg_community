// lib/features/field_notes/my_saved_resources_screen.dart
//
// My Saved Resources — lists bookmarks from SavedResourcesService with
// instant search, remove (with Undo), empty / loading / error states.
//
// Same design language as My Trainings / My Consultations:
//   • Header: shared MbgAppHeader (same as every other screen)
//   • Count line + search toggle just below the header
//   • Optional search field (slides in)
//   • Flat white cards with a soft border: thumbnail, category line,
//     title, description, reading time, bookmark button, "Read →"
//   • Calm empty / no-results / error states
//
// Sizes scale gently with `u = screenWidth / 360` (clamped 0.92–1.08).

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

import 'field_note_detail_screen.dart';
import 'field_notes_screen.dart';
import 'models/field_resource.dart';
import 'service/saved_resources_service.dart';

// ---------------------------------------------------------------------------
// Design tokens
// ---------------------------------------------------------------------------

class _Ref {
  static double width = 360;
  static double screenH = 18;
  static double radius = 16;
  static double circle = 34;
  static double circleIcon = 18;
  // Page title (app bar ke neeche)
  static double pageTitle = 17;
  static double headerToTitle = 13;
}

TextStyle _text(
    double size, {
      Color? c,
      FontWeight w = FontWeight.w400,
      double h = 1.35,
    }) => AppTypography.style(
  fontSize: size,
  color: c ?? AppColors.textPrimary,
  fontWeight: w,
  height: h,
);

// ---------------------------------------------------------------------------
// Screen
// ---------------------------------------------------------------------------

class MySavedResourcesScreen extends StatefulWidget {
  const MySavedResourcesScreen({
    super.key,
    this.openedFromFieldNotes = false,
    this.screenTitle = 'My Saved Resources',
  });

  final bool openedFromFieldNotes;
  final String screenTitle;
  @override
  State<MySavedResourcesScreen> createState() => _MySavedResourcesScreenState();
}

class _MySavedResourcesScreenState extends State<MySavedResourcesScreen> {
  final _service = SavedResourcesService.instance;
  final _searchController = TextEditingController();
  final _searchFocus = FocusNode();

  bool _searchOpen = false;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _service.ensureLoaded();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _searchOpen = !_searchOpen;
      if (!_searchOpen) {
        _searchController.clear();
        _query = '';
        _searchFocus.unfocus();
      }
    });
    if (_searchOpen) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _searchFocus.requestFocus();
      });
    }
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  void _explore() {
    if (widget.openedFromFieldNotes) {
      Navigator.of(context).maybePop();
    } else {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => FieldNotesScreen()));
    }
  }

  // TODO: wire these to AppRouter.
  void _info(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(_snack(text));
  }

  void _open(FieldResource resource) {
    _searchFocus.unfocus();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FieldNoteDetailScreen(resource: resource),
      ),
    );
  }

  Future<void> _remove(FieldResource resource) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final index = await _service.remove(resource.id);
      if (!mounted || index < 0) return;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          _snack(
            'Removed from saved resources',
            action: SnackBarAction(
              label: 'UNDO',
              textColor: AppColors.surface,
              onPressed: () => _service.restore(resource, index),
            ),
          ),
        );
    } catch (_) {
      if (!mounted) return;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(_snack('Could not remove. Please try again.'));
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / _Ref.width).clamp(0.92, 1.08).toDouble();
    final hPad = width >= 600 ? 24.0 : _Ref.screenH * u;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: ListenableBuilder(
            listenable: _service,
            builder: (context, _) {
              final permanent = FieldResources.all.take(3).toList();

              final saved = _service.items
                  .where((r) => !permanent.any((p) => p.id == r.id))
                  .toList();

              final all = [...permanent, ...saved];

              final results = all.where((r) => r.matches(_query)).toList();

              return GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () => _searchFocus.unfocus(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Shared header — same padding as every other screen.
                    // Shared header — same padding as every other screen.
                    Padding(
                      padding: MbgAppHeader.pagePadding(
                        context,
                        bottom: 0,
                      ).copyWith(bottom: 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MbgAppHeader(
                            title: '',
                            onBell: () => _info('Notifications'),
                            onProfile: () => _info('Profile'),
                          ),
                          SizedBox(height: _Ref.headerToTitle * u),
                          Text(
                            widget.screenTitle,
                            style: _text(
                              _Ref.pageTitle * u,
                              w: FontWeight.w700,
                              h: 1.1,
                            ).copyWith(letterSpacing: -0.3 * u),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16 * u),
                    Expanded(child: _body(all, results, hPad, width, u)),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _body(
      List<FieldResource> all,
      List<FieldResource> results,
      double hPad,
      double width,
      double u,
      ) {
    if (all.isEmpty && _service.error != null && !_service.isLoaded) {
      return _MessageState(
        u: u,
        icon: Icons.cloud_off_rounded,
        title: 'Something went wrong',
        message: "We couldn't load your saved resources.",
        buttonLabel: 'Try Again',
        onPressed: _service.retry,
      );
    }
    if (all.isEmpty && !_service.isLoaded) {
      return Center(
        child: SizedBox(
          width: 26,
          height: 26,
          child: CircularProgressIndicator(
            color: AppColors.primary,
            strokeWidth: 2.4,
          ),
        ),
      );
    }
    if (all.isEmpty) {
      return _MessageState(
        u: u,
        icon: Icons.bookmark_border_rounded,
        title: 'No saved resources yet',
        message:
        'Tap the bookmark on any resource to keep it here for quick '
            'access.',
        buttonLabel: 'Explore Resources',
        onPressed: _explore,
      );
    }
    if (results.isEmpty) {
      return _MessageState(
        u: u,
        icon: Icons.search_off_rounded,
        title: 'No matching resources',
        message:
        'Nothing found for "${_query.trim()}". Try another title or '
            'category.',
        buttonLabel: 'Clear Search',
        onPressed: _clearSearch,
        outlined: true,
      );
    }

    final bottom = MediaQuery.viewPaddingOf(context).bottom + 24;
    final columns = width >= 900 ? 3 : (width >= 600 ? 2 : 1);

    Widget card(int i) {
      final resource = results[i];
      final isPermanent = FieldResources.all
          .take(3)
          .any((item) => item.id == resource.id);

      return _SavedCard(
        key: ValueKey(resource.id),
        u: u,
        resource: resource,
        isPermanent: isPermanent,
        onOpen: () => _open(resource),
        onRemove: () => _remove(resource),
      );
    }

    if (columns == 1) {
      return ListView.separated(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(hPad, 4 * u, hPad, bottom),
        itemCount: results.length,
        separatorBuilder: (_, __) => SizedBox(height: 12 * u),
        itemBuilder: (_, i) => card(i),
      );
    }

    return GridView.builder(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.fromLTRB(hPad, 4, hPad, bottom),
      itemCount: results.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        mainAxisExtent: 150,
      ),
      itemBuilder: (_, i) => card(i),
    );
  }
}

SnackBar _snack(String text, {SnackBarAction? action}) => SnackBar(
  content: Text(
    text,
    style: _text(13.5, c: AppColors.surface, w: FontWeight.w500),
  ),
  backgroundColor: AppColors.textPrimary,
  behavior: SnackBarBehavior.floating,
  duration: const Duration(seconds: 3),
  margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  action: action,
);

// ---------------------------------------------------------------------------
// Sub-header: count + search toggle (below the shared MbgAppHeader)
// ---------------------------------------------------------------------------

class _SubHeader extends StatelessWidget {
  const _SubHeader({
    required this.u,
    required this.hPad,
    required this.count,
    required this.loaded,
    required this.showSearchButton,
    required this.searchOpen,
    required this.onSearch,
  });

  final double u;
  final double hPad;
  final int count;
  final bool loaded;
  final bool showSearchButton;
  final bool searchOpen;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    final label = !loaded
        ? 'Loading…'
        : count == 1
        ? '1 saved resource'
        : '$count saved resources';

    return Padding(
      padding: EdgeInsets.fromLTRB(hPad, 14 * u, hPad, 12 * u),
      child: SizedBox(
        height: _Ref.circle * u,
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _text(
                  13 * u,
                  c: AppColors.textBody,
                  w: FontWeight.w500,
                ),
              ),
            ),
            if (showSearchButton)
              _CircleButton(
                u: u,
                icon: searchOpen ? Icons.close_rounded : Icons.search_rounded,
                tooltip: searchOpen ? 'Close search' : 'Search',
                onTap: onSearch,
                selected: searchOpen,
              ),
          ],
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({
    required this.u,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.selected = false,
  });

  final double u;
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final size = _Ref.circle * u;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: selected ? AppColors.primary : AppColors.primaryBg,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(
              icon,
              color: selected ? AppColors.surface : AppColors.primary,
              size: _Ref.circleIcon * u,
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Search
// ---------------------------------------------------------------------------



// ---------------------------------------------------------------------------
// Card
// ---------------------------------------------------------------------------

class _SavedCard extends StatelessWidget {
  const _SavedCard({
    super.key,
    required this.u,
    required this.resource,
    required this.onOpen,
    required this.onRemove,
    this.isPermanent = false,
  });

  final double u;
  final FieldResource resource;
  final VoidCallback onOpen;
  final VoidCallback onRemove;
  final bool isPermanent;

  @override
  Widget build(BuildContext context) {
    final thumb = 92 * u;

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_Ref.radius * u),
        side: BorderSide(color: AppColors.borderLight),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: EdgeInsets.all(12 * u),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail
              ClipRRect(
                borderRadius: BorderRadius.circular(12 * u),
                child: SizedBox(
                  width: thumb,
                  height: thumb,
                  child: _Thumb(path: resource.imagePath, width: thumb),
                ),
              ),
              SizedBox(width: 12 * u),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category + bookmark
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            resource.category.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _text(
                              10.5 * u,
                              c: AppColors.primary,
                              w: FontWeight.w700,
                              h: 1.2,
                            ).copyWith(letterSpacing: 0.6),
                          ),
                        ),
                        if (!isPermanent)
                          _BookmarkButton(u: u, onTap: onRemove),
                      ],
                    ),
                    SizedBox(height: 2 * u),
                    Text(
                      resource.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: _text(14 * u, w: FontWeight.w700, h: 1.3),
                    ),
                    SizedBox(height: 3 * u),
                    Text(
                      resource.description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _text(12 * u, c: AppColors.textBody),
                    ),
                    SizedBox(height: 8 * u),

                    // Reading time + Read
                    Row(
                      children: [
                        Icon(
                          Icons.schedule_rounded,
                          size: 13 * u,
                          color: AppColors.textBody,
                        ),
                        SizedBox(width: 4 * u),
                        Expanded(
                          child: Text(
                            resource.readingTime,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _text(
                              11.5 * u,
                              c: AppColors.textBody,
                              w: FontWeight.w500,
                            ),
                          ),
                        ),
                        SizedBox(width: 6 * u),
                        Text(
                          'Read',
                          style: _text(
                            12.5 * u,
                            c: AppColors.primary,
                            w: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 2 * u),
                        Icon(
                          Icons.arrow_forward_rounded,
                          size: 15 * u,
                          color: AppColors.primary,
                        ),
                      ],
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
}

class _BookmarkButton extends StatelessWidget {
  const _BookmarkButton({required this.u, required this.onTap});

  final double u;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final size = 28 * u;
    return Tooltip(
      message: 'Remove from saved',
      child: Material(
        color: AppColors.primaryBg,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(
              Icons.bookmark_rounded,
              color: AppColors.primary,
              size: 15 * u,
            ),
          ),
        ),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  const _Thumb({required this.path, required this.width});

  final String path;
  final double width;

  Widget _placeholder() => Container(
    color: AppColors.primaryBg,
    alignment: Alignment.center,
    child: Icon(
      Icons.menu_book_outlined,
      color: AppColors.primary,
      size: width * 0.34,
    ),
  );

  @override
  Widget build(BuildContext context) {
    if (path.isEmpty) return _placeholder();
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return ColoredBox(
      color: AppColors.primaryBg,
      child: Image.asset(
        path,
        fit: BoxFit.cover,
        alignment: const Alignment(0, -0.3),
        width: double.infinity,
        height: double.infinity,
        cacheWidth: (width * dpr).round(),
        filterQuality: FilterQuality.medium,
        errorBuilder: (_, __, ___) => _placeholder(),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Empty / no-results / error
// ---------------------------------------------------------------------------

class _MessageState extends StatelessWidget {
  const _MessageState({
    required this.u,
    required this.icon,
    required this.title,
    required this.message,
    required this.buttonLabel,
    required this.onPressed,
    this.outlined = false,
  });

  final double u;
  final IconData icon;
  final String title;
  final String message;
  final String buttonLabel;
  final VoidCallback onPressed;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 32 * u, vertical: 24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 340),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 88 * u,
                      height: 88 * u,
                      decoration: BoxDecoration(
                        color: AppColors.primaryBg,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Container(
                        width: 58 * u,
                        height: 58 * u,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          icon,
                          color: AppColors.primary,
                          size: 26 * u,
                        ),
                      ),
                    ),
                    SizedBox(height: 20 * u),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: _text(17 * u, w: FontWeight.w700, h: 1.2),
                    ),
                    SizedBox(height: 6 * u),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: _text(13 * u, c: AppColors.textBody, h: 1.5),
                    ),
                    SizedBox(height: 20 * u),
                    Material(
                      color: outlined ? AppColors.surface : AppColors.primary,
                      shape: StadiumBorder(
                        side: outlined
                            ? BorderSide(color: AppColors.primary, width: 1.2)
                            : BorderSide.none,
                      ),
                      child: InkWell(
                        customBorder: const StadiumBorder(),
                        onTap: onPressed,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 22 * u,
                            vertical: 11 * u,
                          ),
                          child: Text(
                            buttonLabel,
                            style: _text(
                              13 * u,
                              c: outlined
                                  ? AppColors.primary
                                  : AppColors.surface,
                              w: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}