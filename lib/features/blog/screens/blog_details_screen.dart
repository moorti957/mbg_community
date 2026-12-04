// lib/features/blog/screens/blog_details_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';
import '../models/blog_model.dart';

class BlogDetailsScreen extends StatefulWidget {
  final BlogModel blog;

  const BlogDetailsScreen({super.key, required this.blog});

  @override
  State<BlogDetailsScreen> createState() => _BlogDetailsScreenState();
}

class _BlogDetailsScreenState extends State<BlogDetailsScreen> {
  late BlogModel _blog;

  @override
  void initState() {
    super.initState();
    _blog = widget.blog;
  }

  void _toggleBookmark() {
    setState(() {
      _blog = _blog.copyWith(isBookmarked: !_blog.isBookmarked);
    });
  }

  void _handleShare() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Share: ${_blog.title}'),
        backgroundColor: AppColors.primary,
      ),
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

    final fullTitle = _blog.fullTitle ?? _blog.title;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 20, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context, _blog),
        ),
        title: Text('Blog', style: AppTypography.style(size: 14)),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(
              _blog.isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              size: 20,
              color: _blog.isBookmarked
                  ? AppColors.primary
                  : AppColors.textPrimary,
            ),
            onPressed: _toggleBookmark,
          ),
          IconButton(
            icon: Icon(
              Icons.share_outlined,
              size: 18,
              color: AppColors.textPrimary,
            ),
            onPressed: _handleShare,
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cover image
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: AspectRatio(
                  aspectRatio: 1.75,
                  child: Image.network(
                    _blog.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => ColoredBox(
                      color: AppColors.imageFallbackBg,
                      child: Icon(
                        Icons.image_outlined,
                        size: 40,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 16),

              // Category
              _buildCategoryBadge(_blog.category),
              SizedBox(height: 10),

              // Title
              Text(fullTitle, style: AppTypography.style(size: 14)),
              SizedBox(height: 10),

              // Meta
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 12,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(width: 4),
                  Text(_blog.publishedAt, style: AppTypography.style(size: 14)),
                  SizedBox(width: 14),
                  Icon(
                    Icons.access_time,
                    size: 12,
                    color: AppColors.textSecondary,
                  ),
                  SizedBox(width: 4),
                  Text(_blog.readingTime, style: AppTypography.style(size: 14)),
                ],
              ),
              SizedBox(height: 16),

              // Author
              _buildAuthorRow(),
              SizedBox(height: 14),

              // Divider
              Container(height: 1, color: AppColors.loginInputBorder),
              SizedBox(height: 16),

              // Body paragraphs
              ..._blog.bodyParagraphs.map(
                (p) => Padding(
                  padding: EdgeInsets.only(bottom: 16),
                  child: Text(p, style: AppTypography.style(size: 14)),
                ),
              ),

              SizedBox(height: 8),

              // Callout panel
              _buildCalloutPanel(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryBadge(String category) {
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
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(category, style: AppTypography.style(size: 14, color: fg)),
    );
  }

  Widget _buildAuthorRow() {
    return Row(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: AppColors.mint,
          backgroundImage:
              (_blog.authorAvatarUrl != null &&
                  _blog.authorAvatarUrl!.isNotEmpty)
              ? NetworkImage(_blog.authorAvatarUrl!)
              : null,
          child:
              (_blog.authorAvatarUrl == null || _blog.authorAvatarUrl!.isEmpty)
              ? Icon(Icons.person, size: 20, color: AppColors.primary)
              : null,
        ),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _blog.authorName ?? 'Dr. Emily Carter',
                style: AppTypography.style(size: 14),
              ),
              SizedBox(height: 1),
              Text(
                _blog.authorTitle ?? 'Clinical Psychologist & Wellness Coach',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.style(size: 14),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCalloutPanel() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.mint,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.mintDecorBorder, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Illustration
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.surfaceOverlay70,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.favorite_border_rounded,
              size: 22,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'A place that feels:',
                  style: AppTypography.style(size: 14),
                ),
                SizedBox(height: 6),
                _BulletText('human, steady,'),
                _BulletText('simple to navigate,'),
                _BulletText('and meaningful to the people it supports.'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BulletText extends StatelessWidget {
  final String text;
  const _BulletText(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 4,
            height: 4,
            margin: EdgeInsets.only(top: 6, right: 6),
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(child: Text(text, style: AppTypography.style(size: 14))),
        ],
      ),
    );
  }
}
