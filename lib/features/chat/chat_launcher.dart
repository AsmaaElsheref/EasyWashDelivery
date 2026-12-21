/// نقاط الدخول الموحّدة لفتح محادثات الشات من صفحات الطلبات.
library;

import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../core/theme.dart';
import 'data/chat_service.dart';
import 'data/models/chat_models.dart';
import 'presentation/views/chat_list_page.dart';

class ChatLauncher {
  const ChatLauncher._();

  /// محادثة العميل المرتبطة بالطلب (العميل ↔ المندوب).
  static Future<void> openCustomerChat(BuildContext context, int orderId) async {
    await _runWithLoader(
      context,
      () => ChatService.instance.getOrCreateCustomerConversation(orderId),
      title: 'محادثة العميل'.tr(),
      type: ConversationTypes.delivery,
      fallbackError: 'تعذر بدء المحادثة مع العميل.'.tr(),
    );
  }

  /// محادثة المغسلة المرتبطة بالطلب (المندوب ↔ المغسلة).
  static Future<void> openLaundryChat(BuildContext context, int orderId) async {
    await _runWithLoader(
      context,
      () => ChatService.instance.getOrCreateLaundryConversation(orderId),
      title: 'محادثة المغسلة'.tr(),
      type: ConversationTypes.laundry,
      fallbackError: 'تعذر بدء المحادثة مع المغسلة.'.tr(),
    );
  }

  /// قائمة محادثات المندوب.
  static Future<void> openInbox(BuildContext context) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ChatListPage()),
    );
  }

  static Future<void> _runWithLoader(
    BuildContext context,
    Future<ChatConversationModel?> Function() loader, {
    required String title,
    required int type,
    required String fallbackError,
  }) async {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: Card(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: SizedBox(
              height: 26,
              width: 26,
              child: CircularProgressIndicator(strokeWidth: 2.5, color: primaryColor),
            ),
          ),
        ),
      ),
    );
    try {
      final conversation = await loader();
      if (!context.mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      if (conversation == null) {
        Fluttertoast.showToast(msg: fallbackError);
        return;
      }
      await openChatRoom(
        context,
        conversationId: conversation.id,
        title: title,
        conversationType: type,
      );
    } catch (error) {
      if (!context.mounted) return;
      Navigator.of(context, rootNavigator: true).pop();
      final message = error is ChatApiException ? error.message : fallbackError;
      Fluttertoast.showToast(msg: message);
    }
  }
}
