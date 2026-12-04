import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/navigation/app_router.dart';

class GroupsScreen extends StatefulWidget {
  final bool showBackButton;

  const GroupsScreen({super.key, this.showBackButton = false});

  @override
  State<GroupsScreen> createState() => _GroupsScreenState();
}

class _GroupsScreenState extends State<GroupsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _selectedFilterIndex = 0; // 0: All, 1: Joined, 2: My Groups
  List<GroupItem> _filteredGroups = [];

  final List<GroupItem> _allGroups = [
    GroupItem(
      id: '1',
      name: 'Mental Health & Wellness',
      memberCount: 1345,
      iconColor: AppColors.primary,
      initials: 'MH',
      isJoined: true,
      isOwned: false,
    ),
    GroupItem(
      id: '2',
      name: 'Substance Use Recovery',
      memberCount: 1002,
      iconColor: AppColors.primary,
      initials: 'SU',
      isJoined: true,
      isOwned: false,
    ),
    GroupItem(
      id: '3',
      name: 'Housing & Homelessness',
      memberCount: 875,
      iconColor: AppColors.primary,
      initials: 'HH',
      isJoined: false,
      isOwned: false,
    ),
    GroupItem(
      id: '4',
      name: 'Trauma-Informed Care',
      memberCount: 1567,
      iconColor: AppColors.primary,
      initials: 'TC',
      isJoined: true,
      isOwned: true,
    ),
    GroupItem(
      id: '5',
      name: 'Youth & Family Services',
      memberCount: 943,
      iconColor: AppColors.primary,
      initials: 'YF',
      isJoined: false,
      isOwned: false,
    ),
    GroupItem(
      id: '6',
      name: 'Crisis Intervention',
      memberCount: 1129,
      iconColor: AppColors.primary,
      initials: 'CI',
      isJoined: true,
      isOwned: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _filteredGroups = _allGroups;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.toLowerCase();
      _applyFilters();
    });
  }

  void _applyFilters() {
    var filtered = List<GroupItem>.from(_allGroups);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((group) {
        return group.name.toLowerCase().contains(_searchQuery);
      }).toList();
    }

    // Apply tab filter
    switch (_selectedFilterIndex) {
      case 1: // Joined
        filtered = filtered.where((group) => group.isJoined).toList();
        break;
      case 2: // My Groups
        filtered = filtered.where((group) => group.isOwned).toList();
        break;
      default: // All Groups
        break;
    }

    setState(() {
      _filteredGroups = filtered;
    });
  }

  void _handleGroupTap(GroupItem group) {
    AppRouter.navigateToGroupDetail(context, group);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.loginBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(context),

            SizedBox(height: 12.0),

            // Search Bar
            _buildSearchBar(),

            SizedBox(height: 14.0),

            // Filter Tabs
            _buildFilterTabs(),

            SizedBox(height: 16.0),

            // Groups List
            Expanded(child: _buildGroupsList(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          // Back button - only when opened from another screen
          if (widget.showBackButton) ...[
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 40.0,
                height: 40.0,
                child: Center(
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    color: AppColors.darkGray,
                    size: 20.0,
                  ),
                ),
              ),
            ),
            SizedBox(width: 4.0),
          ],

          // Discussion Groups
          Expanded(
            child: Text(
              'Discussion Groups',
              style: AppTypography.style(
                fontSize: 18.0,
                color: AppColors.darkGray,
              ).copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      child: Container(
        height: 50.0,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 14.0),

            Icon(Icons.search, color: AppColors.mediumGray, size: 22.0),

            SizedBox(width: 10.0),

            Expanded(
              child: TextField(
                controller: _searchController,

                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                    _applyFilters();
                  });
                },

                cursorColor: AppColors.primaryGreen,

                decoration: InputDecoration(
                  hintText: 'Search groups',

                  hintStyle: AppTypography.bodyMedium(
                    fontSize: 14.0,
                    color: AppColors.mediumGray,
                  ),

                  // IMPORTANT:
                  // TextField के अंदर कोई अलग background नहीं
                  filled: false,
                  fillColor: Colors.transparent,

                  // सभी borders remove
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,

                  // Text को vertically center रखने के लिए
                  contentPadding: EdgeInsets.symmetric(vertical: 14.0),

                  isDense: true,
                ),

                style: AppTypography.bodyMedium(
                  fontSize: 14.0,
                  color: AppColors.darkGray,
                ),
              ),
            ),

            if (_searchController.text.isNotEmpty)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _searchController.clear();
                    _searchQuery = '';
                    _applyFilters();
                  });
                },
                child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Icon(
                    Icons.close,
                    color: AppColors.mediumGray,
                    size: 18.0,
                  ),
                ),
              ),

            SizedBox(width: 6.0),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    final List<String> tabs = ['All Groups', 'Joined', 'My Groups'];

    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(tabs.length, (index) {
          final isActive = _selectedFilterIndex == index;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.0),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedFilterIndex = index;
                  _applyFilters();
                });
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.primaryGreen : AppColors.surface,
                  borderRadius: BorderRadius.circular(20.0),
                  border: isActive
                      ? null
                      : Border.all(
                          color: AppColors.loginInputBorder,
                          width: 1.0,
                        ),
                ),
                child: Text(
                  tabs[index],
                  style: AppTypography.bodyMedium(
                    fontSize: 13.0,
                    color: isActive ? AppColors.surface : AppColors.darkGray,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildGroupsList(BuildContext context) {
    if (_filteredGroups.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.group_off,
              color: AppColors.mediumGray.withOpacity(0.5),
              size: 48.0,
            ),
            SizedBox(height: 12.0),
            Text(
              'No groups found',
              style: AppTypography.bodyMedium(
                fontSize: 16.0,
                color: AppColors.mediumGray,
              ),
            ),
            SizedBox(height: 4.0),
            Text(
              _searchQuery.isNotEmpty
                  ? "Try adjusting your search terms"
                  : "Join a group to get started",
              style: AppTypography.bodyMedium(
                fontSize: 13.0,
                color: AppColors.mediumGray.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      itemCount: _filteredGroups.length,
      itemBuilder: (context, index) {
        return _buildGroupItem(context, _filteredGroups[index]);
      },
    );
  }

  Widget _buildGroupItem(BuildContext context, GroupItem group) {
    return GestureDetector(
      onTap: () => _handleGroupTap(group),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.0),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: AppColors.loginInputBorder.withOpacity(0.3),
              width: 1.0,
            ),
          ),
        ),
        child: Row(
          children: [
            // Group Icon
            Container(
              width: 44.0,
              height: 44.0,
              decoration: BoxDecoration(
                color: group.iconColor.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  group.initials,
                  style: AppTypography.style(
                    color: group.iconColor,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(width: 14.0),

            // Group Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    group.name,
                    style: AppTypography.bodyMedium(
                      fontSize: 15.0,
                      color: AppColors.darkGray,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.0),
                  Text(
                    '${group.memberCount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} Members',
                    style: AppTypography.bodyMedium(
                      fontSize: 13.0,
                      color: AppColors.mediumGray,
                    ),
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

// ============================================
// MODEL CLASS
// ============================================

class GroupItem {
  final String id;
  final String name;
  final int memberCount;
  final Color iconColor;
  final String initials;
  final bool isJoined;
  final bool isOwned;

  GroupItem({
    required this.id,
    required this.name,
    required this.memberCount,
    required this.iconColor,
    required this.initials,
    this.isJoined = false,
    this.isOwned = false,
  });
}
