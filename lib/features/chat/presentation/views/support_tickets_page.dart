/// شاشة تذاكر الدعم الفني الخاصة بالمندوب.
library;

import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme.dart';
import '../../data/chat_service.dart';
import '../../data/models/chat_models.dart';
import 'chat_room_page.dart';
import 'new_support_ticket_page.dart';

class SupportTicketsPage extends StatefulWidget {
  const SupportTicketsPage({super.key});

  @override
  State<SupportTicketsPage> createState() => _SupportTicketsPageState();
}

class _SupportTicketsPageState extends State<SupportTicketsPage> {
  final ChatService _service = ChatService.instance;

  List<SupportTicketModel> _tickets = <SupportTicketModel>[];
  bool _loading = true;
  bool _openingChat = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final tickets = await _service.getTickets();
      if (!mounted) return;
      setState(() {
        _tickets = tickets;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error is ChatApiException ? error.message : 'تعذر تحميل تذاكر الدعم.'.tr();
        _loading = false;
      });
    }
  }

  Future<void> _createTicket() async {
    final created = await Navigator.of(context).push<SupportTicketModel>(
      MaterialPageRoute(builder: (_) => const NewSupportTicketPage()),
    );
    if (created != null) {
      _load();
    }
  }

  Future<void> _openTicketChat(SupportTicketModel ticket) async {
    if (_openingChat) return;
    setState(() => _openingChat = true);
    try {
      final conversation = await _service.getConversationByTicket(ticket.id);
      if (!mounted) return;
      if (conversation == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('لم يتم تعيين موظف دعم لهذه التذكرة بعد.'.tr())),
        );
        return;
      }
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ChatRoomPage(
            conversationId: conversation.id,
            title: 'الدعم الفني'.tr(),
            subtitle: ticket.title,
            conversationType: ConversationTypes.supportTicket,
          ),
        ),
      );
      _load();
    } catch (error) {
      if (!mounted) return;
      final message = error is ChatApiException ? error.message : 'تعذر فتح محادثة التذكرة.'.tr();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) setState(() => _openingChat = false);
    }
  }

  Future<void> _closeTicket(SupportTicketModel ticket) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('إغلاق التذكرة'.tr()),
        content: Text('هل أنت متأكد من إغلاق هذه التذكرة؟ لن تستطيع متابعة المحادثة بعدها.'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('إلغاء'.tr()),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('إغلاق'.tr(), style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await _service.closeTicket(ticket.id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم إغلاق التذكرة بنجاح.'.tr())),
      );
      _load();
    } catch (error) {
      if (!mounted) return;
      final message = error is ChatApiException ? error.message : 'تعذر إغلاق التذكرة.'.tr();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: Text('تذاكر الدعم الفني'.tr()),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _createTicket,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: Text('تذكرة جديدة'.tr()),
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
    if (_tickets.isEmpty) {
      return ListView(
        children: [
          SizedBox(height: 140),
          Icon(Icons.support_agent, size: 56, color: Colors.black26),
          SizedBox(height: 12),
          Center(
            child: Text(
              'لا توجد تذاكر دعم حتى الآن.\nاضغط «تذكرة جديدة» للتواصل مع الدعم.'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54),
            ),
          ),
        ],
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 90),
      itemCount: _tickets.length,
      itemBuilder: (context, index) {
        final ticket = _tickets[index];
        return _TicketCard(
          ticket: ticket,
          onTap: () => _openTicketChat(ticket),
          onClose: ticket.status == TicketStatuses.closed ? null : () => _closeTicket(ticket),
        );
      },
    );
  }
}

class _TicketCard extends StatelessWidget {
  const _TicketCard({required this.ticket, required this.onTap, this.onClose});

  final SupportTicketModel ticket;
  final VoidCallback onTap;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      ticket.title.isEmpty ? 'ticketNumber'.tr(namedArgs: {'number': ticket.id.toString()}) : ticket.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                  ),
                  _StatusChip(status: ticket.status, label: ticket.statusLabel),
                ],
              ),
              const SizedBox(height: 6),
              if (ticket.description.isNotEmpty)
                Text(
                  ticket.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.category_outlined, size: 14, color: Colors.black45),
                  const SizedBox(width: 4),
                  Text(
                    ticket.categoryLabel,
                    style: const TextStyle(fontSize: 11, color: Colors.black45),
                  ),
                  const Spacer(),
                  if (ticket.closedAt != null)
                    Text(
                      'ticketClosedOn'.tr(namedArgs: {'date': DateFormat('yyyy/MM/dd').format(ticket.closedAt!)}),
                      style: const TextStyle(fontSize: 11, color: Colors.black45),
                    ),
                  if (onClose != null)
                    IconButton(
                      tooltip: 'إغلاق التذكرة'.tr(),
                      onPressed: onClose,
                      icon: const Icon(Icons.lock_outline, size: 18),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status, required this.label});

  final int status;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      TicketStatuses.open => Colors.blue,
      TicketStatuses.pending => Colors.orange,
      TicketStatuses.inProgress => Colors.purple,
      TicketStatuses.resolved => Colors.green,
      TicketStatuses.closed => Colors.grey,
      _ => Colors.grey,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w600),
      ),
    );
  }
}
