/// قائمة محادثات المندوب (العميل / المغسلة / الدعم الفني).
library;

import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme.dart';
import '../../data/chat_service.dart';
import '../../data/models/chat_models.dart';
import '../../utils/chat_identity.dart';
import 'chat_room_page.dart';
import 'support_tickets_page.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  final ChatService _service = ChatService.instance;

  List<ChatConversationModel> _conversations = <ChatConversationModel>[];
  String? _currentUserId;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _currentUserId = ChatIdentity.currentUserId;
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final conversations = await _service.getConversations();
      if (!mounted) return;
      setState(() {
        _conversations = conversations;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error is ChatApiException ? error.message : 'تعذر تحميل المحادثات.'.tr();
        _loading = false;
      });
    }
  }

  Future<void> _openConversation(ChatConversationModel conversation) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ChatRoomPage(
          conversationId: conversation.id,
          title: conversation.partnerName(_currentUserId),
          conversationType: conversation.type,
        ),
      ),
    );
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: Text('المحادثات'.tr()),
        actions: [
          IconButton(
            tooltip: 'تذاكر الدعم'.tr(),
            icon: const Icon(Icons.support_agent),
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SupportTicketsPage()),
              );
              _load();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        color: primaryColor,
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator(color: primaryColor));
    }
    if (_error != null) {
      return ListView(
        children: [
          const SizedBox(height: 120),
          Icon(Icons.error_outline, size: 48, color: Colors.red.shade300),
          const SizedBox(height: 12),
          Center(child: Text(_error!, textAlign: TextAlign.center)),
          const SizedBox(height: 16),
          Center(
            child: ElevatedButton(
              onPressed: _load,
              style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
              child: Text('إعادة المحاولة'.tr()),
            ),
          ),
        ],
      );
    }
    if (_conversations.isEmpty) {
      return ListView(
        children: [
          SizedBox(height: 140),
          Icon(Icons.chat_bubble_outline, size: 56, color: Colors.black26),
          SizedBox(height: 12),
          Center(
            child: Text(
              'لا توجد محادثات بعد.\nيمكنك بدء محادثة من تفاصيل الطلب.'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
          ),
        ],
      );
    }
    return ListView.separated(
      itemCount: _conversations.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final conversation = _conversations[index];
        return _ConversationTile(
          conversation: conversation,
          currentUserId: _currentUserId,
          onTap: () => _openConversation(conversation),
        );
      },
    );
  }
}

class _ConversationTile extends StatelessWidget {
  const _ConversationTile({
    required this.conversation,
    required this.currentUserId,
    required this.onTap,
  });

  final ChatConversationModel conversation;
  final String? currentUserId;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lastMessage = conversation.lastMessage;
    final imageUrl = conversation.user2Id == currentUserId
        ? conversation.user1ImageUrl
        : conversation.user2ImageUrl;
    final time = conversation.lastMessageAt;

    return ListTile(
      onTap: onTap,
      leading: CircleAvatar(
        radius: 24,
        backgroundColor: primaryColor.withOpacity(0.1),
        backgroundImage: imageUrl.isNotEmpty ? NetworkImage(imageUrl) : null,
        child: imageUrl.isEmpty
            ? Icon(_iconForType(conversation.type), color: primaryColor)
            : null,
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(
              conversation.partnerName(currentUserId),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          Text(
            conversation.typeLabel,
            style: const TextStyle(fontSize: 10, color: Colors.black45),
          ),
        ],
      ),
      subtitle: Text(
        _preview(lastMessage),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 12, color: Colors.black54),
      ),
      trailing: time == null
          ? null
          : Text(
              _formatDate(time),
              style: const TextStyle(fontSize: 10, color: Colors.black45),
            ),
    );
  }

  IconData _iconForType(int type) {
    switch (type) {
      case ConversationTypes.laundry:
        return Icons.local_laundry_service;
      case ConversationTypes.supportTicket:
        return Icons.support_agent;
      default:
        return Icons.person;
    }
  }

  String _preview(ChatMessageModel? message) {
    if (message == null) return 'لا توجد رسائل'.tr();
    if (message.text != null && message.text!.trim().isNotEmpty) return message.text!;
    if (message.hasLocation) return '📍 مشاركة موقع'.tr();
    if (message.hasAttachments) return '📷 مرفق'.tr();
    return 'رسالة'.tr();
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final sameDay = date.year == now.year && date.month == now.month && date.day == now.day;
    if (sameDay) {
      return DateFormat('hh:mm a').format(date);
    }
    return DateFormat('yyyy/MM/dd').format(date);
  }
}

/// فتح محادثة مباشرة (يُستخدم من صفحات الطلبات).
Future<void> openChatRoom(
  BuildContext context, {
  required int conversationId,
  String? title,
  int? conversationType,
}) async {
  if (conversationId <= 0) {
    Fluttertoast.showToast(msg: 'تعذر بدء المحادثة.'.tr());
    return;
  }
  await Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => ChatRoomPage(
        conversationId: conversationId,
        title: title,
        conversationType: conversationType,
      ),
    ),
  );
}
