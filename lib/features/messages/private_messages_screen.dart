// lib/features/messages/private_messages_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/features/messages/chat_conversation_screen.dart';

class PrivateMessagesScreen extends StatefulWidget {
  const PrivateMessagesScreen({super.key});

  @override
  State<PrivateMessagesScreen> createState() => _PrivateMessagesScreenState();
}

class _PrivateMessagesScreenState extends State<PrivateMessagesScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  // =====================================================
  // MOCK CONVERSATIONS
  // =====================================================
  final List<_Conversation> _conversations = [
    _Conversation(
      name: 'Dr. Sarah Mitchell',
      preview:
          'Thanks for sharing the resources. This will be really helpful for our team.',
      timestamp: '10:24 AM',
      unread: 2,
      avatarUrl:
          'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&q=80',
      isOnline: true,
    ),
    _Conversation(
      name: 'James Carter',
      preview: "Let's schedule a time to discuss the new training module.",
      timestamp: '9:15 AM',
      unread: 1,
      avatarUrl:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&q=80',
      isOnline: true,
    ),
    _Conversation(
      name: 'Alex Morgan',
      preview: "I've reviewed the draft. Looks great!",
      timestamp: 'Yesterday',
      avatarUrl:
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=200&q=80',
    ),
    _Conversation(
      name: 'Care Team – Chicago',
      preview: 'Reminder: our meeting is at 3 PM today.',
      timestamp: 'Yesterday',
      isGroup: true,
    ),
    _Conversation(
      name: 'Dr. Michael Reyes',
      preview: 'Can you share the updated protocol document?',
      timestamp: 'Oct 15',
      avatarUrl:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200&q=80',
    ),
    _Conversation(
      name: 'Lisa Wong',
      preview: "Absolutely! I'll send it over this afternoon.",
      timestamp: 'Oct 14',
      avatarUrl:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200&q=80',
    ),
    _Conversation(
      name: 'Supervisors Group',
      preview: 'Great discussion today. Thank you all!',
      timestamp: 'Oct 13',
      isGroup: true,
    ),
    _Conversation(
      name: 'Karen Blake',
      preview: 'I appreciate your support with this.',
      timestamp: 'Oct 12',
      avatarUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&q=80',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _searchCtrl.addListener(() {
      setState(() => _query = _searchCtrl.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<_Conversation> get _filtered {
    if (_query.isEmpty) return _conversations;
    return _conversations.where((c) {
      return c.name.toLowerCase().contains(_query) ||
          c.preview.toLowerCase().contains(_query);
    }).toList();
  }

  void _openConversation(_Conversation c) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatConversationScreen(
          contactName: c.name,
          contactAvatarUrl: c.avatarUrl,
        ),
      ),
    );
  }

  void _openCompose() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Compose new message'),
        backgroundColor: AppColors.teal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    final conversations = _filtered;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(child: _buildConversationList(conversations)),
        ],
      ),
    );
  }

  // =====================================================
  // HEADER
  // =====================================================
  Widget _buildHeader(BuildContext context) {
    final topInset = MediaQuery.of(context).padding.top;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.privateMessagesHeaderTeal,
            AppColors.privateMessagesHeaderTealDark,
          ],
        ),
      ),
      padding: EdgeInsets.fromLTRB(20, topInset + 12, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Private Messages',
                      style: AppTypography.style(size: 14),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Connect with colleagues, staff, and your network.',
                      style: AppTypography.style(size: 14),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12),
              GestureDetector(
                onTap: _openCompose,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.privateMessagesComposeFill,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.edit_outlined,
                    size: 20,
                    color: AppColors.surface,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          // Search
          Container(
            height: 40,
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.privateMessagesSearchFill,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(Icons.search_rounded, size: 18, color: AppColors.surface),
                SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _searchCtrl,
                    textAlignVertical: TextAlignVertical.center,
                    style: AppTypography.style(size: 14),
                    decoration: InputDecoration(
                      hintText: 'Search messages, names, or groups...',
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
                  ),
                ),
                if (_searchCtrl.text.isNotEmpty)
                  GestureDetector(
                    onTap: _searchCtrl.clear,
                    child: Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: AppColors.surface,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // CONVERSATION LIST
  // =====================================================
  Widget _buildConversationList(List<_Conversation> conversations) {
    if (conversations.isEmpty) {
      return Center(
        child: Text(
          'No conversations match your search.',
          style: AppTypography.style(size: 14),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: ListView.separated(
        padding: EdgeInsets.zero,
        itemCount: conversations.length,
        separatorBuilder: (_, __) => Divider(
          height: 1,
          thickness: 1,
          indent: 68,
          endIndent: 16,
          color: AppColors.privateMessagesDivider,
        ),
        itemBuilder: (context, i) {
          final c = conversations[i];
          return _buildConversationRow(context, c);
        },
      ),
    );
  }

  Widget _buildConversationRow(BuildContext context, _Conversation c) {
    return InkWell(
      onTap: () => _openConversation(c),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            _buildAvatar(c),
            SizedBox(width: 12),
            // Name + preview
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    c.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(size: 14),
                  ),
                  SizedBox(height: 2),
                  Text(
                    c.preview,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.style(size: 14),
                  ),
                ],
              ),
            ),
            SizedBox(width: 8),
            // Timestamp + badge
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(c.timestamp, style: AppTypography.style(size: 14)),
                if (c.unread > 0) ...[
                  SizedBox(height: 6),
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: AppColors.privateMessagesHeaderTeal,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${c.unread}',
                      style: AppTypography.style(size: 14),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(_Conversation c) {
    return SizedBox(
      width: 44,
      height: 44,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: c.isGroup
                  ? AppColors.privateMessagesGroupIconBg
                  : AppColors.privateMessagesAvatarBg,
            ),
            clipBehavior: Clip.antiAlias,
            child: c.isGroup
                ? Icon(
                    Icons.groups_rounded,
                    size: 22,
                    color: AppColors.privateMessagesHeaderTeal,
                  )
                : Image.network(
                    c.avatarUrl ?? '',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Icon(
                      Icons.person,
                      size: 22,
                      color: AppColors.privateMessagesMuted,
                    ),
                  ),
          ),
          if (c.isOnline)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: AppColors.privateMessagesOnlineGreen,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.surface, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// =====================================================
// DATA MODEL
// =====================================================
class _Conversation {
  final String name;
  final String preview;
  final String timestamp;
  final int unread;
  final String? avatarUrl;
  final bool isGroup;
  final bool isOnline;

  _Conversation({
    required this.name,
    required this.preview,
    required this.timestamp,
    this.unread = 0,
    this.avatarUrl,
    this.isGroup = false,
    this.isOnline = false,
  });
}
