/// شاشة المحادثة (الشات) في تطبيق المندوب.
///
/// تدعم:
/// - الرسائل النصية.
/// - إرسال الصور (صور القطع عند الاستلام مثالً).
/// - مشاركة الموقع (تغيير موقع الاستلام/التسليم).
/// - الرسائل الجاهزة من الباك اند (`PresetMessage`).
/// - استقبال الرسائل الجديدة لحظياً عبر SignalR مع بديل REST عند فشل الاتصال.
library;

import 'dart:async';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/endpoint.dart';
import '../../../../core/theme.dart';
import '../../data/chat_service.dart';
import '../../data/models/chat_models.dart';
import '../../services/chat_hub_service.dart';
import '../../utils/chat_identity.dart';

class ChatRoomPage extends StatefulWidget {
  const ChatRoomPage({
    super.key,
    required this.conversationId,
    this.title,
    this.subtitle,
    this.conversationType,
  });

  final int conversationId;
  final String? title;
  final String? subtitle;

  /// نوع المحادثة يُستخدم لجلب الرسائل الجاهزة المناسبة (مندوب/مغسلة/دعم).
  final int? conversationType;

  @override
  State<ChatRoomPage> createState() => _ChatRoomPageState();
}

class _ChatRoomPageState extends State<ChatRoomPage> {
  final ChatService _service = ChatService.instance;
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late final ChatHubService _hubService;

  List<ChatMessageModel> _messages = <ChatMessageModel>[];
  List<PresetMessageModel> _presets = <PresetMessageModel>[];
  ChatConversationModel? _conversation;
  String? _currentUserId;

  bool _loading = true;
  bool _sending = false;
  bool _uploading = false;
  bool _connected = false;

  @override
  void initState() {
    super.initState();
    _currentUserId = ChatIdentity.currentUserId;
    _hubService = ChatHubService(
      onMessage: _handleIncomingMessage,
      onConnectionChanged: (connected) {
        if (!mounted) return;
        setState(() => _connected = connected);
      },
    );
    _initialize();
  }

  @override
  void dispose() {
    _hubService.leaveConversation(widget.conversationId);
    _hubService.dispose();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _initialize() async {
    setState(() => _loading = true);
    try {
      final conversation = await _service.getConversation(widget.conversationId);
      final messages = await _service.getMessages(widget.conversationId);
      // تعليم المحادثة كمقروءة حتى ينخفض عدّاد الرسائل غير المقروءة فوراً.
      await _service.markConversationAsRead(widget.conversationId);
      final presets = await _service.getPresetMessages(
        conversation?.type ?? widget.conversationType ?? ConversationTypes.delivery,
      );
      if (!mounted) return;
      setState(() {
        _conversation = conversation;
        _messages = _sorted(messages);
        _presets = presets;
        _loading = false;
      });
      _scrollToBottom(animate: false);
      await _startRealtime();
    } catch (error) {
      if (!mounted) return;
      setState(() => _loading = false);
      _showError(error, 'تعذر تحميل المحادثة.'.tr());
    }
  }

  Future<void> _startRealtime() async {
    await _hubService.connect();
    await _hubService.joinConversation(widget.conversationId);
  }

  List<ChatMessageModel> _sorted(List<ChatMessageModel> messages) {
    final result = List<ChatMessageModel>.from(messages);
    result.sort((a, b) {
      final aDate = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final bDate = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return aDate.compareTo(bDate);
    });
    return result;
  }

  void _handleIncomingMessage(Map<String, dynamic> payload) {
    if (!mounted) return;
    final message = ChatMessageModel.fromJson(payload);
    if (message.conversationId != widget.conversationId) return;
    if (message.id > 0 && _messages.any((element) => element.id == message.id)) {
      return;
    }
    setState(() => _messages = _sorted([..._messages, message]));
    _scrollToBottom();
  }

  void _scrollToBottom({bool animate = true}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      final position = _scrollController.position.maxScrollExtent;
      if (animate) {
        _scrollController.animateTo(
          position,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      } else {
        _scrollController.jumpTo(position);
      }
    });
  }

  Future<void> _sendText() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _sending) return;
    setState(() => _sending = true);
    try {
      final message = await _service.sendMessage(
        conversationId: widget.conversationId,
        text: text,
      );
      _messageController.clear();
      if (!mounted) return;
      if (message != null && !_messages.any((element) => element.id == message.id)) {
        setState(() => _messages = _sorted([..._messages, message]));
        _scrollToBottom();
      }
    } catch (error) {
      _showError(error, 'تعذر إرسال الرسالة.'.tr());
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _pickAndSendImage() async {
    if (_uploading) return;
    final picker = ImagePicker();
    final XFile? picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );
    if (picked == null) return;
    await _uploadAndSend(File(picked.path));
  }

  Future<void> _takeAndSendPhoto() async {
    if (_uploading) return;
    final picker = ImagePicker();
    final XFile? picked = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 70,
    );
    if (picked == null) return;
    await _uploadAndSend(File(picked.path));
  }

  Future<void> _uploadAndSend(File file) async {
    setState(() => _uploading = true);
    try {
      final attachment = await _service.uploadAttachment(file);
      if (attachment == null) {
        throw ChatApiException('تعذر رفع المرفق.'.tr());
      }
      final message = await _service.sendMessage(
        conversationId: widget.conversationId,
        text: _messageController.text.trim().isEmpty ? null : _messageController.text.trim(),
        attachments: [attachment],
      );
      _messageController.clear();
      if (message != null && mounted && !_messages.any((element) => element.id == message.id)) {
        setState(() => _messages = _sorted([..._messages, message]));
        _scrollToBottom();
      }
    } catch (error) {
      _showError(error, 'تعذر إرسال الصورة.'.tr());
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _shareCurrentLocation() async {
    setState(() => _sending = true);
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw ChatApiException('خدمة الموقع غير مفعّلة على الجهاز.'.tr());
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw ChatApiException('لم يتم السماح بالوصول إلى الموقع.'.tr());
      }
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      final message = await _service.sendMessage(
        conversationId: widget.conversationId,
        text: 'موقعي الحالي'.tr(),
        latitude: position.latitude,
        longitude: position.longitude,
      );
      if (message != null && mounted && !_messages.any((element) => element.id == message.id)) {
        setState(() => _messages = _sorted([..._messages, message]));
        _scrollToBottom();
      }
    } catch (error) {
      _showError(error, 'تعذر مشاركة الموقع.'.tr());
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  Future<void> _showPresetSheet() async {
    if (_presets.isEmpty) {
      Fluttertoast.showToast(msg: 'لا توجد رسائل جاهزة متاحة حالياً.'.tr());
      return;
    }
    final selected = await showModalBottomSheet<PresetMessageModel>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Text(
                  'رسائل جاهزة'.tr(),
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _presets.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final preset = _presets[index];
                    return ListTile(
                      leading: const Icon(Icons.chat_bubble_outline, color: primaryColor),
                      title: Text(preset.content),
                      onTap: () => Navigator.of(context).pop(preset),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
    if (selected == null) return;
    _messageController.text = selected.content;
    await _sendText();
  }

  void _showError(Object error, String fallback) {
    final message = error is ChatApiException ? error.message : fallback;
    Fluttertoast.showToast(msg: message);
  }

  String get _title {
    if (widget.title != null && widget.title!.trim().isNotEmpty) return widget.title!;
    final conversation = _conversation;
    if (conversation == null) return 'المحادثة'.tr();
    return conversation.partnerName(_currentUserId);
  }

  String? get _subtitle {
    if (widget.subtitle != null && widget.subtitle!.trim().isNotEmpty) return widget.subtitle;
    final conversation = _conversation;
    if (conversation == null) return null;
    if (conversation.type == ConversationTypes.delivery && conversation.orderNo != null) {
      return 'orderNumber'.tr(namedArgs: {'number': conversation.orderNo.toString()});
    }
    if (conversation.type == ConversationTypes.laundry && conversation.orderNo != null) {
      return 'orderNumber'.tr(namedArgs: {'number': conversation.orderNo.toString()});
    }
    if (conversation.type == ConversationTypes.supportTicket) {
      return conversation.ticketTitle ?? 'الدعم الفني'.tr();
    }
    return conversation.typeLabel;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            if (_subtitle != null)
              Text(
                _subtitle!,
                style: const TextStyle(fontSize: 12, color: Colors.white70),
              ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 12),
            child: Icon(
              _connected ? Icons.wifi : Icons.wifi_off,
              size: 18,
              color: _connected ? Colors.greenAccent : Colors.white70,
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: primaryColor))
          : Column(
              children: [
                Expanded(child: _buildMessagesList()),
                if (_uploading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    child: LinearProgressIndicator(minHeight: 2, color: primaryColor),
                  ),
                _buildComposer(),
              ],
            ),
    );
  }

  Widget _buildMessagesList() {
    if (_messages.isEmpty) {
      return Center(
        child: Text(
          'لا توجد رسائل بعد، ابدأ المحادثة الآن.'.tr(),
          style: TextStyle(color: Colors.black54),
        ),
      );
    }
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      itemCount: _messages.length,
      itemBuilder: (context, index) {
        final message = _messages[index];
        final isMine = _currentUserId != null && message.senderUserId == _currentUserId;
        final showSender = !isMine &&
            (index == 0 || _messages[index - 1].senderUserId != message.senderUserId);
        return _MessageBubble(
          message: message,
          isMine: isMine,
          showSenderName: showSender,
        );
      },
    );
  }

  Widget _buildComposer() {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            IconButton(
              tooltip: 'رسائل جاهزة'.tr(),
              onPressed: _sending ? null : _showPresetSheet,
              icon: const Icon(Icons.quickreply_outlined, color: primaryColor),
            ),
            PopupMenuButton<String>(
              tooltip: 'مرفقات'.tr(),
              enabled: !_uploading,
              onSelected: (value) {
                if (value == 'gallery') {
                  _pickAndSendImage();
                } else if (value == 'camera') {
                  _takeAndSendPhoto();
                } else if (value == 'location') {
                  _shareCurrentLocation();
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(value: 'gallery', child: Text('إرسال صورة من المعرض'.tr())),
                PopupMenuItem(value: 'camera', child: Text('التقاط صورة'.tr())),
                PopupMenuItem(value: 'location', child: Text('مشاركة موقعي الحالي'.tr())),
              ],
              icon: const Icon(Icons.attach_file, color: primaryColor),
            ),
            Expanded(
              child: TextField(
                controller: _messageController,
                minLines: 1,
                maxLines: 4,
                textInputAction: TextInputAction.newline,
                decoration: InputDecoration(
                  hintText: 'اكتب رسالتك...'.tr(),
                  isDense: true,
                  filled: true,
                  fillColor: const Color(0xFFF2F4F7),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 6),
            _sending
                ? const Padding(
                    padding: EdgeInsets.all(10),
                    child: SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(strokeWidth: 2, color: primaryColor),
                    ),
                  )
                : IconButton(
                    onPressed: _sendText,
                    icon: const Icon(Icons.send, color: primaryColor),
                    tooltip: 'إرسال'.tr(),
                  ),
          ],
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.message,
    required this.isMine,
    required this.showSenderName,
  });

  final ChatMessageModel message;
  final bool isMine;
  final bool showSenderName;

  @override
  Widget build(BuildContext context) {
    final alignment = isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final bubbleColor = isMine ? primaryColor : Colors.white;
    final textColor = isMine ? Colors.white : Colors.black87;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: alignment,
        children: [
          if (showSenderName && message.senderName.trim().isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 2, right: 6, left: 6),
              child: Text(
                message.senderName,
                style: const TextStyle(fontSize: 11, color: Colors.black54),
              ),
            ),
          Row(
            mainAxisAlignment: isMine ? MainAxisAlignment.end : MainAxisAlignment.start,
            children: [
              Flexible(
                child: Container(
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.75,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: bubbleColor,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(14),
                      topRight: const Radius.circular(14),
                      bottomLeft: Radius.circular(isMine ? 14 : 2),
                      bottomRight: Radius.circular(isMine ? 2 : 14),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (message.text != null && message.text!.trim().isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            message.text!,
                            style: TextStyle(color: textColor, fontSize: 14, height: 1.4),
                          ),
                        ),
                      if (message.hasLocation)
                        _LocationBubble(
                          latitude: message.latitude!,
                          longitude: message.longitude!,
                          isMine: isMine,
                        ),
                      for (final attachment in message.attachments)
                        _AttachmentBubble(attachment: attachment, isMine: isMine),
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          _formatTime(message.createdAt),
                          style: TextStyle(
                            fontSize: 10,
                            color: isMine ? Colors.white70 : Colors.black45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime? date) {
    if (date == null) return '';
    try {
      return DateFormat('hh:mm a').format(date);
    } catch (_) {
      return '';
    }
  }
}

class _AttachmentBubble extends StatelessWidget {
  const _AttachmentBubble({required this.attachment, required this.isMine});

  final ChatAttachmentModel attachment;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final url = EndPoints.resolveFileUrl(attachment.fileUrl);
    if (!attachment.isImage) {
      return ListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        leading: Icon(
          Icons.insert_drive_file,
          color: isMine ? Colors.white : primaryColor,
        ),
        title: Text(
          attachment.fileName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: isMine ? Colors.white : Colors.black87, fontSize: 12),
        ),
        onTap: () => _openUrl(url),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: GestureDetector(
          onTap: () => _openUrl(url),
          child: Image.network(
            url,
            width: 200,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Container(
                width: 200,
                height: 140,
                alignment: Alignment.center,
                color: Colors.black12,
                child: const CircularProgressIndicator(strokeWidth: 2),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 200,
                height: 120,
                alignment: Alignment.center,
                color: Colors.black12,
                child: const Icon(Icons.broken_image_outlined, color: Colors.black38),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _LocationBubble extends StatelessWidget {
  const _LocationBubble({
    required this.latitude,
    required this.longitude,
    required this.isMine,
  });

  final double latitude;
  final double longitude;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    final color = isMine ? Colors.white : primaryColor;
    return InkWell(
      onTap: () => _openUrl(
        'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude',
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.location_on, color: color, size: 18),
          const SizedBox(width: 4),
          Text(
            'فتح الموقع على الخريطة'.tr(),
            style: TextStyle(
              color: color,
              fontSize: 12,
              decoration: TextDecoration.underline,
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _openUrl(String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null) return;
  try {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {
    Fluttertoast.showToast(msg: 'تعذر فتح الرابط.'.tr());
  }
}
