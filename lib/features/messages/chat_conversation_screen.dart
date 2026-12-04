// lib/features/messages/chat_conversation_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';

class ChatConversationScreen extends StatefulWidget {
  final String contactName;
  final String? contactAvatarUrl;

  const ChatConversationScreen({
    super.key,
    this.contactName = 'Dr. Sarah Mitchell',
    this.contactAvatarUrl,
  });

  @override
  State<ChatConversationScreen> createState() => _ChatConversationScreenState();
}

class _ChatConversationScreenState extends State<ChatConversationScreen> {
  final _messageCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  static final _defaultAvatarUrl =
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=200&q=80';

  late final List<_ChatMessage> _messages;

  @override
  void initState() {
    super.initState();
    _messages = [
      _ChatMessage(
        text:
            'Hi! I wanted to follow up on the resources you shared last week.',
        timestamp: '9:15 AM',
        isIncoming: true,
      ),
      _ChatMessage(
        text: 'Hi Dr. Sarah! Of course. Did you get a chance to review them?',
        timestamp: '9:17 AM',
        isIncoming: false,
      ),
      _ChatMessage(
        text:
            'Yes, they are really helpful. Our team found the trauma-informed guidance especially useful.',
        timestamp: '9:20 AM',
        isIncoming: true,
      ),
      _ChatMessage(
        text:
            "That's great to hear! I'm happy to share additional resources if needed.",
        timestamp: '9:22 AM',
        isIncoming: false,
      ),
      _ChatMessage(
        text:
            'Actually, could we schedule a quick call this week to discuss implementing the IM-CAT protocols?',
        timestamp: '9:24 AM',
        isIncoming: true,
      ),
      _ChatMessage(
        text:
            "Absolutely! I'm available Thursday afternoon or Friday morning. Which works best for you?",
        timestamp: '9:26 AM',
        isIncoming: false,
      ),
      _ChatMessage(
        text: "Thursday at 2 PM works for me. I'll send a calendar invite.",
        timestamp: '9:28 AM',
        isIncoming: true,
      ),
    ];
  }

  @override
  void dispose() {
    _messageCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  // =====================================================
  // ACTIONS
  // =====================================================
  void _handleSend() {
    final text = _messageCtrl.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(
        _ChatMessage(text: text, timestamp: _formatNow(), isIncoming: false),
      );
    });
    _messageCtrl.clear();
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _formatNow() {
    final now = DateTime.now();
    final h = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final m = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $period';
  }

  void _handleCall() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Voice call — coming soon')));
  }

  void _handleVideoCall() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Video call — coming soon')));
  }

  void _handleOverflow() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(
                Icons.person_outline,
                color: AppColors.privateMessagesNavy,
              ),
              title: Text('View profile', style: AppTypography.style(size: 14)),
              onTap: () {
                Navigator.pop(ctx);
                _showSnack('Profile — coming soon');
              },
            ),
            ListTile(
              leading: Icon(Icons.search, color: AppColors.privateMessagesNavy),
              title: Text(
                'Search in conversation',
                style: AppTypography.style(size: 14),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _showSnack('Search — coming soon');
              },
            ),
            ListTile(
              leading: Icon(Icons.block, color: AppColors.destructiveRed),
              title: Text(
                'Block contact',
                style: AppTypography.style(
                  size: 14,
                  color: AppColors.destructiveRed,
                ),
              ),
              onTap: () {
                Navigator.pop(ctx);
                _showSnack('Blocked');
              },
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _handleAttach() {
    _showSnack('Attachment — coming soon');
  }

  void _handleEmoji() {
    _showSnack('Emoji picker — coming soon');
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: AppColors.chatOutgoingBubble,
      ),
    );
  }

  // =====================================================
  // BUILD
  // =====================================================
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: EdgeInsets.fromLTRB(12, 12, 12, 12),
              itemCount: _messages.length + 1,
              itemBuilder: (context, index) {
                // First item: date separator
                if (index == 0) {
                  return _buildDateSeparator();
                }
                final msg = _messages[index - 1];
                return _buildMessageRow(msg);
              },
            ),
          ),
          _buildComposer(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    final topInset = MediaQuery.of(context).padding.top;

    return PreferredSize(
      preferredSize: Size.fromHeight(kToolbarHeight + topInset),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.chatHeaderStart, AppColors.chatHeaderEnd],
          ),
        ),
        padding: EdgeInsets.only(top: topInset),
        child: Row(
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back, size: 20, color: AppColors.surface),
              onPressed: () => AppRouter.goBack(context),
            ),
            // Avatar
            ClipOval(
              child: Image.network(
                widget.contactAvatarUrl ?? _defaultAvatarUrl,
                width: 32,
                height: 32,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 32,
                  height: 32,
                  color: AppColors.chatAvatarFallbackBg,
                  child: Icon(Icons.person, size: 18, color: AppColors.surface),
                ),
              ),
            ),
            SizedBox(width: 10),
            // Name
            Expanded(
              child: Text(
                widget.contactName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.style(size: 14),
              ),
            ),

            IconButton(
              icon: Icon(Icons.more_vert, size: 20, color: AppColors.surface),
              onPressed: _handleOverflow,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSeparator() {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.chatDatePill,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text('Today', style: AppTypography.style(size: 14)),
        ),
      ),
    );
  }

  Widget _buildMessageRow(_ChatMessage msg) {
    final screenWidth = MediaQuery.of(context).size.width;
    final maxBubbleWidth = screenWidth * (msg.isIncoming ? 0.68 : 0.65);

    if (msg.isIncoming) {
      return Padding(
        padding: EdgeInsets.only(bottom: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            ClipOval(
              child: Image.network(
                widget.contactAvatarUrl ?? _defaultAvatarUrl,
                width: 30,
                height: 30,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 30,
                  height: 30,
                  color: AppColors.chatAvatarFallbackBg,
                  child: Icon(
                    Icons.person,
                    size: 16,
                    color: AppColors.privateMessagesMuted,
                  ),
                ),
              ),
            ),
            SizedBox(width: 8),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxBubbleWidth),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.chatIncomingBubble,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        msg.text,
                        style: AppTypography.style(size: 14),
                      ),
                    ),
                  ),
                  SizedBox(height: 4),
                  Padding(
                    padding: EdgeInsets.only(left: 4),
                    child: Text(
                      msg.timestamp,
                      style: AppTypography.style(size: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // Outgoing
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxBubbleWidth),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.chatOutgoingBubble,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(msg.text, style: AppTypography.style(size: 14)),
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(msg.timestamp, style: AppTypography.style(size: 14)),
                    SizedBox(width: 4),
                    Icon(
                      Icons.done_all,
                      size: 12,
                      color: AppColors.chatCheckBlue,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComposer() {
    return Container(
      padding: EdgeInsets.fromLTRB(12, 8, 12, 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.chatComposerBorder, width: 0.5),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Attachment button
            GestureDetector(
              onTap: _handleAttach,
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.chatIncomingBubble,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.attach_file,
                  size: 18,
                  color: AppColors.privateMessagesMuted,
                ),
              ),
            ),
            SizedBox(width: 8),
            // Text field
            Expanded(
              child: Container(
                constraints: BoxConstraints(minHeight: 40),
                padding: EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: AppColors.chatIncomingBubble,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageCtrl,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _handleSend(),
                        style: AppTypography.style(size: 14),
                        decoration: InputDecoration(
                          hintText: 'Type a message...',
                          hintStyle: AppTypography.style(size: 14),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: _handleEmoji,
                      child: Icon(
                        Icons.emoji_emotions_outlined,
                        size: 20,
                        color: AppColors.privateMessagesMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 8),
            // Send button
            GestureDetector(
              onTap: _handleSend,
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.chatOutgoingBubble,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.send_rounded,
                  size: 18,
                  color: AppColors.surface,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// DATA MODEL
// =====================================================
class _ChatMessage {
  final String text;
  final String timestamp;
  final bool isIncoming;

  _ChatMessage({
    required this.text,
    required this.timestamp,
    required this.isIncoming,
  });
}
