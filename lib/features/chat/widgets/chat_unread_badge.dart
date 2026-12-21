import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../chat_launcher.dart';
import '../data/chat_service.dart';

/// عدّاد المحادثات التي بها رسائل جديدة للمندوب.
///
/// يعتمد الآن على `Conversation/GetUnreadCountForCurrentUser` من الباك إند
/// (مؤشر قراءة حقيقي لكل طرف)، بدل الاستدلال من آخر رسالة.
class ChatUnreadTracker {
  ChatUnreadTracker._();

  static final ValueNotifier<int> count = ValueNotifier<int>(0);

  static DateTime _lastRefresh = DateTime.fromMillisecondsSinceEpoch(0);

  static Future<void> refresh({bool force = false}) async {
    final now = DateTime.now();
    if (!force && now.difference(_lastRefresh).inSeconds < 5) return;
    _lastRefresh = now;

    try {
      count.value = await ChatService.instance.getUnreadCount();
    } catch (_) {
      // تجاهل أخطاء الشبكة حتى لا تكسر شريط التطبيق.
    }
  }
}

/// زر المحادثات مع شارة عدد الرسائل الجديدة.
class ChatUnreadIconButton extends StatefulWidget {
  const ChatUnreadIconButton({super.key});

  @override
  State<ChatUnreadIconButton> createState() => _ChatUnreadIconButtonState();
}

class _ChatUnreadIconButtonState extends State<ChatUnreadIconButton> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    ChatUnreadTracker.refresh(force: true);
    _timer = Timer.periodic(const Duration(seconds: 45), (_) {
      ChatUnreadTracker.refresh(force: true);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _open() async {
    await ChatLauncher.openInbox(context);
    ChatUnreadTracker.refresh(force: true);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: ChatUnreadTracker.count,
      builder: (context, unread, _) {
        return Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              tooltip: 'chat'.tr(),
              icon: const Icon(Icons.forum_outlined),
              onPressed: _open,
            ),
            if (unread > 0)
              Positioned(
                top: 6,
                right: 6,
                child: IgnorePointer(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1,
                    ),
                    constraints: const BoxConstraints(minWidth: 17),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      unread > 99 ? '99+' : '$unread',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
