/// إنشاء تذكرة دعم فني جديدة من تطبيق المندوب.
library;

import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:flutter/material.dart';

import '../../../../core/theme.dart';
import '../../data/chat_service.dart';
import '../../data/models/chat_models.dart';
import 'chat_room_page.dart';

class NewSupportTicketPage extends StatefulWidget {
  const NewSupportTicketPage({super.key});

  @override
  State<NewSupportTicketPage> createState() => _NewSupportTicketPageState();
}

class _NewSupportTicketPageState extends State<NewSupportTicketPage> {
  final ChatService _service = ChatService.instance;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  int _category = TicketCategories.labels.keys.first;
  bool _submitting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _submitting = true);
    try {
      final ticket = await _service.insertTicket(
        category: _category,
        title: _titleController.text,
        description: _descriptionController.text,
      );
      if (!mounted) return;
      if (ticket == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('تعذر إنشاء تذكرة الدعم.'.tr())),
        );
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم إنشاء تذكرة الدعم بنجاح.'.tr())),
      );
      await _openTicketChat(ticket);
      if (!mounted) return;
      Navigator.of(context).pop(ticket);
    } catch (error) {
      if (!mounted) return;
      final message = error is ChatApiException ? error.message : 'تعذر إنشاء تذكرة الدعم.'.tr();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _openTicketChat(SupportTicketModel ticket) async {
    try {
      final conversation = await _service.getConversationByTicket(ticket.id);
      if (!mounted || conversation == null) return;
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
    } catch (_) {
      // لو لم يتم تعيين موظف دعم بعد، تبقى التذكرة محفوظة وتظهر في القائمة.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: Text('تذكرة دعم جديدة'.tr()),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            DropdownButtonFormField<int>(
              value: _category,
              decoration: InputDecoration(
                labelText: 'تصنيف المشكلة'.tr(),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: TicketCategories.labels.entries
                  .map(
                    (entry) => DropdownMenuItem<int>(
                      value: entry.key,
                      child: Text(entry.value.tr()),
                    ),
                  )
                  .toList(),
              onChanged: _submitting
                  ? null
                  : (value) {
                      if (value != null) setState(() => _category = value);
                    },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _titleController,
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                labelText: 'عنوان المشكلة'.tr(),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'يرجى إدخال عنوان المشكلة.'.tr();
                }
                if (value.trim().length < 4) {
                  return 'العنوان قصير جداً.'.tr();
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              minLines: 4,
              maxLines: 8,
              decoration: InputDecoration(
                labelText: 'تفاصيل المشكلة'.tr(),
                alignLabelWithHint: true,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              validator: (value) {
                if (value == null || value.trim().length < 10) {
                  return 'يرجى كتابة تفاصيل المشكلة (10 أحرف على الأقل).'.tr();
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _submitting ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: _submitting
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                      )
                    : Text('إرسال التذكرة'.tr()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
