import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../features/notifications/data/delivery_notifications_service.dart';
import '../../../features/chat/widgets/chat_unread_badge.dart';
import '../../../features/notifications/services/notification_hub_service.dart';
import '../../../features/notifications/presentation/views/notifications_page.dart';
import '../refresh_signals.dart';

/// شريط العنوان الرئيسي لتطبيق المندوب مع جرس الإشعارات وعدّاد غير المقروء.
class HomeAppBar extends StatefulWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key, required this.title});

  final String title;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  State<HomeAppBar> createState() => _HomeAppBarState();
}

class _HomeAppBarState extends State<HomeAppBar> {
  static const DeliveryNotificationsService _service =
      DeliveryNotificationsService();

  final NotificationHubService _hubService = NotificationHubService();

  int _unreadCount = 0;

  @override
  void initState() {
    super.initState();
    _loadUnreadCount();
    _hubService.onNotification = (notification) {
      _loadUnreadCount();
      // إشعار طلب منتجات جديد/معتمد → حدّث الرئيسية و«الطلبات النشطة» فوراً
      // بدون ما المندوب يخرج من الشاشة ويرجع.
      if (notification.type == 10 || notification.module == 4) {
        DeliveryRefreshSignals.bumpProductOrders();
      } else {
        DeliveryRefreshSignals.bumpAllOrders();
      }
    };
    _hubService.onConnectionChanged = (connected) {
      if (connected) _loadUnreadCount();
    };
    _hubService.connect();
  }

  @override
  void dispose() {
    _hubService.dispose();
    super.dispose();
  }

  Future<void> _loadUnreadCount() async {
    try {
      final count = await _service.getUnreadCount();
      if (!mounted) return;
      setState(() => _unreadCount = count);
    } catch (_) {
      // فشل جلب العدّاد لا يجب أن يعطّل الواجهة.
    }
  }

  Future<void> _openNotifications() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const NotificationsPage()),
    );
    _loadUnreadCount();
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(context.tr(widget.title)),
      actions: [
        // 💬 زر المحادثات مع شارة الرسائل الجديدة.
        const ChatUnreadIconButton(),
        Stack(
          alignment: Alignment.center,
          children: [
            IconButton(
              tooltip: 'notifications'.tr(),
              icon: const Icon(Icons.notifications),
              onPressed: _openNotifications,
            ),
            if (_unreadCount > 0)
              Positioned(
                top: 8,
                right: 6,
                child: IgnorePointer(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    constraints: const BoxConstraints(minWidth: 16),
                    child: Text(
                      _unreadCount > 99 ? '99+' : '$_unreadCount',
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
        ),
      ],
    );
  }
}
