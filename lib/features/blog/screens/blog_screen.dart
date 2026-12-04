// lib/features/blog/screens/blog_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/navigation/main_navigation.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/widgets/app_bottom_navigation.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/features/blog/screens/blog_details_screen.dart';
import '../data/blog_mock_data.dart';
import '../models/blog_model.dart';

class BlogScreen extends StatefulWidget {
  const BlogScreen({super.key});

  @override
  State<BlogScreen> createState() => _BlogScreenState();
}

class _BlogScreenState extends State<BlogScreen> {
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';
  String _selectedCategory = 'All';
  late List<BlogModel> _blogs;
  bool _bookmarkFilterActive = false;

  static final _categories = [
    'All',
    'Community',
    'Wellness',
    'Learning',
    'Professional Growth',
    'Self-Care',
  ];

  @override
  void initState() {
    super.initState();
    _blogs = List.of(BlogMockData.blogs);
    _searchCtrl.addListener(() {
      setState(() => _searchQuery = _searchCtrl.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<BlogModel> get _visibleBlogs {
    List<BlogModel> base = _blogs;

    if (_bookmarkFilterActive) {
      base = base.where((b) => b.isBookmarked).toList();
    }

    if (_selectedCategory != 'All') {
      base = base.where((b) => b.category == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      base = base.where((b) {
        return b.title.toLowerCase().contains(_searchQuery) ||
            b.description.toLowerCase().contains(_searchQuery) ||
            b.category.toLowerCase().contains(_searchQuery) ||
            b.keywords.any((k) => k.toLowerCase().contains(_searchQuery));
      }).toList();
    }

    return base;
  }

  void _toggleBookmark(BlogModel blog) {
    setState(() {
      _blogs = _blogs
          .map(
            (b) =>
                b.id == blog.id ? b.copyWith(isBookmarked: !b.isBookmarked) : b,
          )
          .toList();
    });
  }

  void _toggleBookmarkFilter() {
    setState(() => _bookmarkFilterActive = !_bookmarkFilterActive);
  }

  Future<void> _openBlog(BlogModel blog) async {
    final updated = await Navigator.push<BlogModel>(
      context,
      MaterialPageRoute(builder: (_) => BlogDetailsScreen(blog: blog)),
    );

    if (updated != null && mounted) {
      setState(() {
        _blogs = _blogs.map((b) => b.id == updated.id ? updated : b).toList();
      });
    }
  }

  /// Reuses the existing `MainNavigation(initialIndex: ...)` pattern
  /// (same one used by `AppRouter.home`). More (4) pops back to the
  /// shell; other tabs replace the route with the shell at that index.
  void _onBottomNavTap(BuildContext context, int index) {
    if (index == 4) {
      Navigator.of(context).popUntil((route) => route.isFirst);
      return;
    }
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => MainNavigation(initialIndex: index)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.background,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    final blogs = _visibleBlogs;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: _buildSearchBar(),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 12, bottom: 4),
                child: _buildCategoryChips(),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 10)),

            if (blogs.isEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 60),
                  child: Center(
                    child: Text(
                      'No articles match your search.',
                      style: AppTypography.style(size: 14),
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                // Bottom padding 100 → 24: the nav bar now reserves its
                // own space via Scaffold.bottomNavigationBar, so the old
                // hardcoded 100 would leave a large empty gap.
                padding: EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.62,
                  ),
                  delegate: SliverChildBuilderDelegate((_, i) {
                    final b = blogs[i];
                    return _buildBlogCard(b);
                  }, childCount: blogs.length),
                ),
              ),
          ],
        ),
      ),
      // ── Main bottom navigation — More (index 4) stays highlighted ──
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 4,
        onTap: (index) => _onBottomNavTap(context, index),
      ),
    );
  }

  // =====================================================
  // HEADER
  // =====================================================
  Widget _buildHeader() {
    return Container(
      color: AppColors.surface,
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => AppRouter.goBack(context),
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 32,
                height: 40,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 20,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
            SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Blog', style: AppTypography.style(size: 14)),
                  SizedBox(height: 2),
                  Text(
                    'Insights, resources and stories for behavioral health professionals.',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(
                      fontSize: 10,
                      color: AppColors.primary,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: _toggleBookmarkFilter,
              tooltip: 'Save blog',
              constraints: BoxConstraints(minWidth: 36, minHeight: 40),
              padding: EdgeInsets.zero,
              icon: Icon(
                _bookmarkFilterActive
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                size: 22,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // SEARCH BAR
  // =====================================================
  Widget _buildSearchBar() {
    return Container(
      height: 44,
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.searchFieldBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.searchFieldBorder, width: 1),
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 20, color: AppColors.textSecondary),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: _searchCtrl,
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                hintText: 'Search articles, topics or keywords...',
                hintStyle: AppTypography.style(size: 14),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                filled: false,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: AppTypography.style(size: 14),
            ),
          ),
          if (_searchCtrl.text.isNotEmpty)
            GestureDetector(
              onTap: () => _searchCtrl.clear(),
              child: Icon(
                Icons.close_rounded,
                size: 18,
                color: AppColors.textSecondary,
              ),
            ),
        ],
      ),
    );
  }

  // =====================================================
  // CATEGORY CHIPS
  // =====================================================
  Widget _buildCategoryChips() {
    return SizedBox(
      height: 34,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => SizedBox(width: 8),
        itemBuilder: (context, i) {
          final cat = _categories[i];
          final active = _selectedCategory == cat;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: active ? AppColors.primary : AppColors.background,
                borderRadius: BorderRadius.circular(20),
                border: active
                    ? null
                    : Border.all(color: AppColors.loginInputBorder, width: 1),
              ),
              child: Text(
                cat,
                style: AppTypography.style(size: 14, active: active),
              ),
            ),
          );
        },
      ),
    );
  }

  // =====================================================
  // BLOG CARD
  // =====================================================
  Widget _buildBlogCard(BlogModel blog) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.loginInputBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowSoft02,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1.75,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  blog.imageUrl,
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
                  bottom: 8,
                  left: 8,
                  child: _categoryBadge(blog.category),
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: GestureDetector(
                    onTap: () => _toggleBookmark(blog),
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceOverlay90,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        blog.isBookmarked
                            ? Icons.bookmark
                            : Icons.bookmark_border,
                        size: 14,
                        color: blog.isBookmarked
                            ? AppColors.primary
                            : AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    blog.title,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(size: 14),
                  ),
                  SizedBox(height: 4),
                  Expanded(
                    child: Text(
                      blog.description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.style(size: 14),
                    ),
                  ),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 10,
                        color: AppColors.textSecondary,
                      ),
                      SizedBox(width: 3),
                      Flexible(
                        child: Text(
                          blog.publishedAt,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.style(size: 14),
                        ),
                      ),
                      SizedBox(width: 6),
                      Icon(
                        Icons.access_time,
                        size: 10,
                        color: AppColors.textSecondary,
                      ),
                      SizedBox(width: 3),
                      Flexible(
                        child: Text(
                          blog.readingTime,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.style(size: 14),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  // Read More button
                  GestureDetector(
                    onTap: () => _openBlog(blog),
                    child: Container(
                      height: 30,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Read More',
                            style: AppTypography.style(size: 14),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward,
                            size: 12,
                            color: AppColors.textOnPrimary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryBadge(String category) {
    Color bg;
    Color fg;
    switch (category.toLowerCase()) {
      case 'community':
        bg = AppColors.mint;
        fg = AppColors.primary;
        break;
      case 'wellness':
        bg = AppColors.categoryWellnessBg;
        fg = AppColors.categoryWellnessFg;
        break;
      case 'learning':
        bg = AppColors.categoryLearningBg;
        fg = AppColors.categoryLearningFg;
        break;
      case 'self-care':
        bg = AppColors.categorySelfCareBg;
        fg = AppColors.categorySelfCareFg;
        break;
      case 'professional growth':
        bg = AppColors.categoryProfessionalGrowthBg;
        fg = AppColors.categoryProfessionalGrowthFg;
        break;
      default:
        bg = AppColors.imageFallbackBg;
        fg = AppColors.textSecondary;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(category, style: AppTypography.style(size: 14, color: fg)),
    );
  }
}
