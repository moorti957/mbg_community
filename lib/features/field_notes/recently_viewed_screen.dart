
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

class RecentlyViewedScreen extends StatefulWidget {
  const RecentlyViewedScreen({super.key});

  @override
  State<RecentlyViewedScreen> createState() =>
      _RecentlyViewedScreenState();
}

class _RecentlyViewedScreenState extends State<RecentlyViewedScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  bool _searchOpen = false;
  String _query = '';

  final List<Map<String, dynamic>> _resources = [
    {
      'category': 'MENTAL HEALTH',
      'title': 'Understanding Trauma-Informed Care',
      'description':
      'Learn the foundations of trauma-informed support.',
      'time': '8 min read',
      'icon': Icons.psychology_outlined,
    },
    {
      'category': 'FIELD GUIDANCE',
      'title': 'Building Trust with Clients',
      'description':
      'Practical ways to build meaningful client relationships.',
      'time': '6 min read',
      'icon': Icons.handshake_outlined,
    },
    {
      'category': 'COMMUNICATION',
      'title': 'Effective Communication Skills',
      'description':
      'Improve communication in challenging situations.',
      'time': '5 min read',
      'icon': Icons.forum_outlined,
    },
    {
      'category': 'SUPPORT TOOLS',
      'title': 'Client Assessment Guidelines',
      'description':
      'A helpful guide for client assessment and support.',
      'time': '10 min read',
      'icon': Icons.assignment_outlined,
    },
    {
      'category': 'PROFESSIONAL DEVELOPMENT',
      'title': 'Maintaining Professional Boundaries',
      'description':
      'Understand healthy and professional boundaries.',
      'time': '7 min read',
      'icon': Icons.shield_outlined,
    },
    {
      'category': 'FIELD NOTES',
      'title': 'Managing Difficult Conversations',
      'description':
      'Strategies for handling sensitive conversations.',
      'time': '9 min read',
      'icon': Icons.chat_bubble_outline_rounded,
    },
    {
      'category': 'WELLNESS',
      'title': 'Self-Care for Support Professionals',
      'description':
      'Simple practices to support your personal wellness.',
      'time': '4 min read',
      'icon': Icons.spa_outlined,
    },
    {
      'category': 'CASE STUDIES',
      'title': 'Supporting Clients Through Change',
      'description':
      'Explore practical approaches to client transitions.',
      'time': '11 min read',
      'icon': Icons.menu_book_outlined,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  TextStyle _text(
      double size, {
        Color? color,
        FontWeight weight = FontWeight.w400,
        double height = 1.35,
      }) {
    return AppTypography.style(
      fontSize: size,
      color: color ?? AppColors.textPrimary,
      fontWeight: weight,
      height: height,
    );
  }

  void _toggleSearch() {
    setState(() {
      _searchOpen = !_searchOpen;

      if (!_searchOpen) {
        _searchController.clear();
        _query = '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = (width / 360).clamp(0.92, 1.08).toDouble();
    final hPad = width >= 600 ? 24.0 : 18.0 * u;

    final filtered = _resources.where((item) {
      final searchText =
      '${item['title']} ${item['category']} ${item['description']}'
          .toLowerCase();

      return searchText.contains(_query.toLowerCase());
    }).toList();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: AppColors.surface,
        body: SafeArea(
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: MbgAppHeader.pagePadding(
                  context,
                  bottom: 0,
                ).copyWith(bottom: 0),
                child: MbgAppHeader(
                  title: 'Recently Viewed',
                  onBell: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Notifications'),
                      ),
                    );
                  },
                  onProfile: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Profile'),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 20 * u),

              // Count + Search
              Padding(
                padding: EdgeInsets.fromLTRB(
                  hPad,
                  0,
                  hPad,
                  12 * u,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${filtered.length} recently viewed resources',
                        style: _text(
                          13 * u,
                          color: AppColors.textBody,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Material(
                      color: _searchOpen
                          ? AppColors.primary
                          : AppColors.primaryBg,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: _toggleSearch,
                        child: SizedBox(
                          width: 36 * u,
                          height: 36 * u,
                          child: Icon(
                            _searchOpen
                                ? Icons.close_rounded
                                : Icons.search_rounded,
                            color: _searchOpen
                                ? AppColors.surface
                                : AppColors.primary,
                            size: 19 * u,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Search field
              if (_searchOpen)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    hPad,
                    0,
                    hPad,
                    14 * u,
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() => _query = value);
                    },
                    decoration: InputDecoration(
                      hintText: 'Search recently viewed...',
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                      ),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.close),
                      )
                          : null,
                      filled: true,
                      fillColor: AppColors.primaryBg,
                      contentPadding:
                      const EdgeInsets.symmetric(vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

              // Resource cards
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.history_rounded,
                          size: 48,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'No resources found',
                          style: _text(
                            17,
                            weight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Try searching with another title or category.',
                          textAlign: TextAlign.center,
                          style: _text(
                            13,
                            color: AppColors.textBody,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                    : ListView.separated(
                  keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.fromLTRB(
                    hPad,
                    4 * u,
                    hPad,
                    MediaQuery.viewPaddingOf(context).bottom + 24,
                  ),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) =>
                      SizedBox(height: 12 * u),
                  itemBuilder: (context, index) {
                    final item = filtered[index];

                    return _RecentlyViewedCard(
                      category: item['category'],
                      title: item['title'],
                      description: item['description'],
                      time: item['time'],
                      icon: item['icon'],
                      u: u,
                      onTap: () {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          SnackBar(
                            content: Text(
                              'Connect "${item['title']}" to your resource detail screen.',
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecentlyViewedCard extends StatelessWidget {
  const _RecentlyViewedCard({
    required this.category,
    required this.title,
    required this.description,
    required this.time,
    required this.icon,
    required this.u,
    required this.onTap,
  });

  final String category;
  final String title;
  final String description;
  final String time;
  final IconData icon;
  final double u;
  final VoidCallback onTap;

  TextStyle _text(
      double size, {
        Color? color,
        FontWeight weight = FontWeight.w400,
        double height = 1.35,
      }) {
    return AppTypography.style(
      fontSize: size,
      color: color ?? AppColors.textPrimary,
      fontWeight: weight,
      height: height,
    );
  }

  @override
  Widget build(BuildContext context) {
    final thumb = 92 * u;

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16 * u),
        side: BorderSide(color: AppColors.borderLight),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(12 * u),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail
              ClipRRect(
                borderRadius: BorderRadius.circular(12 * u),
                child: Container(
                  width: thumb,
                  height: thumb,
                  color: AppColors.primaryBg,
                  alignment: Alignment.center,
                  child: Icon(
                    icon,
                    size: 34 * u,
                    color: AppColors.primary,
                  ),
                ),
              ),

              SizedBox(width: 12 * u),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _text(
                        10.5 * u,
                        color: AppColors.primary,
                        weight: FontWeight.w700,
                      ).copyWith(letterSpacing: 0.6),
                    ),

                    SizedBox(height: 5 * u),

                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: _text(
                        14 * u,
                        weight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),

                    SizedBox(height: 4 * u),

                    Text(
                      description,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _text(
                        12 * u,
                        color: AppColors.textBody,
                      ),
                    ),

                    SizedBox(height: 9 * u),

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
                            time,
                            style: _text(
                              11.5 * u,
                              color: AppColors.textBody,
                              weight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Text(
                          'Read',
                          style: _text(
                            12.5 * u,
                            color: AppColors.primary,
                            weight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 3 * u),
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
