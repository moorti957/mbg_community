import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/navigation/app_router.dart';

class CommunityChatScreen extends StatefulWidget {
  final bool showBackButton;
  const CommunityChatScreen({super.key, this.showBackButton = false});

  @override
  State<CommunityChatScreen> createState() => _CommunityChatScreenState();
}

class _CommunityChatScreenState extends State<CommunityChatScreen> {
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  List<ChatItem> _filteredChats = [];

  // Sample chat data
  final List<ChatItem> _allChats = [
    ChatItem(
      id: '1',
      title: 'General Community',
      message: 'Jessica: Thank you for sharing that resource!',
      time: '10:30 AM',
      unreadCount: 8,
      avatarColor: AppColors.primaryGreen,
      initials: 'GC',
      messages: [
        ChatMessage(
          text: 'Hi everyone! Welcome to the General Community chat.',
          isMe: false,
          time: '10:00 AM',
        ),
        ChatMessage(
          text: 'I found a great resource on mental health awareness.',
          isMe: false,
          time: '10:15 AM',
        ),
        ChatMessage(
          text: 'Thank you for sharing that resource!',
          isMe: false,
          time: '10:30 AM',
        ),
      ],
    ),
    ChatItem(
      id: '2',
      title: 'Peer Support',
      message: "Michael: That's a great approach!",
      time: '9:15 AM',
      unreadCount: 4,
      avatarColor: AppColors.primary,
      initials: 'PS',
      messages: [
        ChatMessage(
          text: 'Has anyone tried the new peer support approach?',
          isMe: false,
          time: '9:00 AM',
        ),
        ChatMessage(
          text: "That's a great approach! I'll try it.",
          isMe: false,
          time: '9:15 AM',
        ),
      ],
    ),
    ChatItem(
      id: '3',
      title: 'Crisis Support',
      message: 'Amanda: Need input on a situation.',
      time: 'Yesterday',
      unreadCount: 15,
      avatarColor: AppColors.primary,
      initials: 'CS',
      messages: [
        ChatMessage(
          text: "I'm dealing with a crisis situation at work.",
          isMe: false,
          time: 'Yesterday 2:00 PM',
        ),
        ChatMessage(
          text: 'Need input on a situation. Any advice?',
          isMe: false,
          time: 'Yesterday 2:30 PM',
        ),
        ChatMessage(
          text: 'I can help. What\'s going on?',
          isMe: true,
          time: 'Yesterday 3:00 PM',
        ),
      ],
    ),
    ChatItem(
      id: '4',
      title: 'Resource Sharing',
      message: 'David: New housing resource added.',
      time: 'Yesterday',
      unreadCount: 6,
      avatarColor: AppColors.primary,
      initials: 'RS',
      messages: [
        ChatMessage(
          text: 'I found a new housing resource for our clients.',
          isMe: false,
          time: 'Yesterday 1:00 PM',
        ),
        ChatMessage(
          text: 'New housing resource added. Check it out!',
          isMe: false,
          time: 'Yesterday 1:30 PM',
        ),
      ],
    ),
    ChatItem(
      id: '5',
      title: 'Self-Care & Wellness',
      message: 'Sarah: Remember to take care of yourself!',
      time: 'Mon',
      unreadCount: 3,
      avatarColor: AppColors.primary,
      initials: 'SW',
      messages: [
        ChatMessage(
          text: 'Self-care is so important in our profession.',
          isMe: false,
          time: 'Monday 9:00 AM',
        ),
        ChatMessage(
          text: 'Remember to take care of yourself!',
          isMe: false,
          time: 'Monday 10:00 AM',
        ),
        ChatMessage(
          text: 'Thank you for the reminder Sarah!',
          isMe: true,
          time: 'Monday 10:30 AM',
        ),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _filteredChats = _allChats;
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
      _filterChats();
    });
  }

  void _filterChats() {
    if (_searchQuery.isEmpty) {
      _filteredChats = _allChats;
    } else {
      _filteredChats = _allChats.where((chat) {
        return chat.title.toLowerCase().contains(_searchQuery) ||
            chat.message.toLowerCase().contains(_searchQuery);
      }).toList();
    }
  }

  void _handleChatTap(BuildContext context, ChatItem chat) {
    AppRouter.navigateToChatDetail(context, chat);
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

            // Search Bar (only when searching)
            if (_isSearching) _buildSearchBar(),

            SizedBox(height: 8.0),

            // Message Filter Tabs
            _buildMessageFilters(),

            SizedBox(height: 16.0),

            // Chat List
            Expanded(child: _buildChatList(context)),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingAddButton(context),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: SizedBox(
        height: 40.0,
        child: Row(
          children: [
            // Back button - केवल Quick Access से आने पर
            if (widget.showBackButton)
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

            // Community Chat
            Expanded(
              child: Text(
                'Community Chat',
                style: AppTypography.style(
                  fontSize: 18.0,
                  color: AppColors.darkGray,
                ).copyWith(fontWeight: FontWeight.w700),
                textAlign: TextAlign.left,
              ),
            ),

            // Search icon
            if (!_isSearching)
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isSearching = true;
                  });
                },
                behavior: HitTestBehavior.opaque,
                child: SizedBox(
                  width: 40.0,
                  height: 40.0,
                  child: Center(
                    child: Icon(
                      Icons.search,
                      color: AppColors.darkGray,
                      size: 24.0,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
                autofocus: true,

                onChanged: (value) {
                  setState(() {
                    _searchQuery = value.toLowerCase();
                    _filterChats();
                  });
                },

                cursorColor: AppColors.primaryGreen,

                decoration: InputDecoration(
                  hintText: 'Search messages...',

                  hintStyle: AppTypography.bodyMedium(
                    fontSize: 14.0,
                    color: AppColors.mediumGray,
                  ),

                  // No separate TextField background
                  filled: false,
                  fillColor: Colors.transparent,

                  // Remove all borders
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,

                  // Vertically center text
                  contentPadding: EdgeInsets.symmetric(vertical: 14.0),

                  isDense: true,
                ),

                style: AppTypography.bodyMedium(
                  fontSize: 14.0,
                  color: AppColors.darkGray,
                ),
              ),
            ),

            GestureDetector(
              onTap: () {
                setState(() {
                  _isSearching = false;
                  _searchController.clear();
                  _searchQuery = '';
                  _filteredChats = _allChats;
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

  Widget _buildMessageFilters() {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // All Messages - Active
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            decoration: BoxDecoration(
              color: AppColors.primaryGreen,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Text(
              'All Messages',
              style: AppTypography.bodyMedium(
                fontSize: 13.0,
                color: AppColors.surface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 10.0),
          // Direct Messages - Inactive
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20.0),
              border: Border.all(color: AppColors.loginInputBorder, width: 1.0),
            ),
            child: Text(
              'Direct Messages',
              style: AppTypography.bodyMedium(
                fontSize: 13.0,
                color: AppColors.darkGray,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChatList(BuildContext context) {
    if (_filteredChats.isEmpty && _searchQuery.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              color: AppColors.mediumGray.withOpacity(0.5),
              size: 48.0,
            ),
            SizedBox(height: 12.0),
            Text(
              'No conversations found',
              style: AppTypography.bodyMedium(
                fontSize: 16.0,
                color: AppColors.mediumGray,
              ),
            ),
            SizedBox(height: 4.0),
            Text(
              "Try adjusting your search terms",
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
      itemCount: _filteredChats.length,
      itemBuilder: (context, index) {
        return _buildChatItem(context, _filteredChats[index]);
      },
    );
  }

  Widget _buildChatItem(BuildContext context, ChatItem chat) {
    return GestureDetector(
      onTap: () => _handleChatTap(context, chat),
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
            // Avatar
            Container(
              width: 48.0,
              height: 48.0,
              decoration: BoxDecoration(
                color: chat.avatarColor.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  chat.initials,
                  style: AppTypography.style(
                    color: chat.avatarColor,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            SizedBox(width: 12.0),

            // Title and Message
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chat.title,
                    style: AppTypography.bodyMedium(
                      fontSize: 15.0,
                      color: AppColors.darkGray,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2.0),
                  Text(
                    chat.message,
                    style: AppTypography.bodyMedium(
                      fontSize: 13.0,
                      color: AppColors.mediumGray,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // Time and Unread Badge
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat.time,
                  style: AppTypography.bodyMedium(
                    fontSize: 11.0,
                    color: AppColors.mediumGray,
                  ),
                ),
                SizedBox(height: 4.0),
                if (chat.unreadCount > 0)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.0,
                      vertical: 2.0,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Text(
                      chat.unreadCount.toString(),
                      style: AppTypography.bodyMedium(
                        fontSize: 10.0,
                        color: AppColors.surface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingAddButton(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        _showAddMemberSheet(context);
      },
      backgroundColor: AppColors.primaryGreen,
      elevation: 4.0,
      shape: CircleBorder(),
      child: Icon(Icons.add, color: AppColors.surface, size: 28.0),
    );
  }

  void _showAddMemberSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      builder: (context) => AddMemberSheet(),
    );
  }
}

// ============================================
// ADD MEMBER SHEET
// ============================================

class AddMemberSheet extends StatefulWidget {
  const AddMemberSheet({super.key});

  @override
  State<AddMemberSheet> createState() => _AddMemberSheetState();
}

class _AddMemberSheetState extends State<AddMemberSheet> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  String? _nameError;
  String? _emailError;
  String? _phoneError;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _validateAndSubmit() {
    setState(() {
      _nameError = null;
      _emailError = null;
      _phoneError = null;
    });

    bool hasError = false;

    // Validate Name
    if (_nameController.text.trim().isEmpty) {
      setState(() => _nameError = 'Name is required');
      hasError = true;
    }

    // Validate Email
    final email = _emailController.text.trim();
    if (email.isEmpty) {
      setState(() => _emailError = 'Email is required');
      hasError = true;
    } else if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(email)) {
      setState(() => _emailError = 'Enter a valid email');
      hasError = true;
    }

    // Validate Phone
    if (_phoneController.text.trim().isEmpty) {
      setState(() => _phoneError = 'Phone number is required');
      hasError = true;
    }

    if (hasError) return;

    _submitMember();
  }

  void _submitMember() async {
    setState(() => _isLoading = true);

    // Simulate API call
    await Future.delayed(Duration(seconds: 1));

    if (!mounted) return;

    setState(() => _isLoading = false);
    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Member added successfully'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'Add Member',
              style: AppTypography.headingLogin(
                fontSize: 22.0,
                color: AppColors.darkGray,
              ),
            ),
            SizedBox(height: 4.0),
            Text(
              'Add someone to your community',
              style: AppTypography.bodyMedium(
                fontSize: 14.0,
                color: AppColors.mediumGray,
              ),
            ),
            SizedBox(height: 20.0),

            // Name Field
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Full Name',
                labelStyle: AppTypography.inputLabel(),
                hintText: 'Enter full name',
                hintStyle: AppTypography.inputPlaceholder(),
                errorText: _nameError,
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: AppColors.loginInputBorder,
                    width: 1.0,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: AppColors.loginInputBorder,
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: AppColors.primaryGreen,
                    width: 1.5,
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 14.0,
                ),
              ),
              style: AppTypography.inputText(),
            ),
            SizedBox(height: 12.0),

            // Email Field
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email Address',
                labelStyle: AppTypography.inputLabel(),
                hintText: 'Enter email address',
                hintStyle: AppTypography.inputPlaceholder(),
                errorText: _emailError,
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: AppColors.loginInputBorder,
                    width: 1.0,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: AppColors.loginInputBorder,
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: AppColors.primaryGreen,
                    width: 1.5,
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 14.0,
                ),
              ),
              style: AppTypography.inputText(),
            ),
            SizedBox(height: 12.0),

            // Phone Field
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Phone Number',
                labelStyle: AppTypography.inputLabel(),
                hintText: 'Enter phone number',
                hintStyle: AppTypography.inputPlaceholder(),
                errorText: _phoneError,
                filled: true,
                fillColor: AppColors.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: AppColors.loginInputBorder,
                    width: 1.0,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: AppColors.loginInputBorder,
                    width: 1.0,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(
                    color: AppColors.primaryGreen,
                    width: 1.5,
                  ),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 14.0,
                ),
              ),
              style: AppTypography.inputText(),
            ),
            SizedBox(height: 20.0),

            // Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: AppColors.loginInputBorder,
                        width: 1.0,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 14.0),
                    ),
                    child: Text(
                      'Cancel',
                      style: AppTypography.bodyMedium(
                        fontSize: 15.0,
                        color: AppColors.darkGray,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.0),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _validateAndSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryGreen,
                      foregroundColor: AppColors.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 14.0),
                      elevation: 0,
                    ),
                    child: _isLoading
                        ? SizedBox(
                            height: 20.0,
                            width: 20.0,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.0,
                              color: AppColors.surface,
                            ),
                          )
                        : Text(
                            'Add Member',
                            style: AppTypography.bodyMedium(
                              fontSize: 15.0,
                              color: AppColors.surface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.0),
          ],
        ),
      ),
    );
  }
}

// ============================================
// MODEL CLASSES
// ============================================

class ChatItem {
  final String id;
  final String title;
  final String message;
  final String time;
  final int unreadCount;
  final Color avatarColor;
  final String initials;
  final List<ChatMessage> messages;

  ChatItem({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.unreadCount,
    required this.avatarColor,
    required this.initials,
    this.messages = const [],
  });
}

class ChatMessage {
  final String text;
  final bool isMe;
  final String time;

  ChatMessage({required this.text, required this.isMe, required this.time});
}
