import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../data/delivery_notifications_service.dart';
import '../../data/models/delivery_notification_model.dart';
import '../../services/notification_hub_service.dart';
import '../../../../core/utils/refresh_signals.dart';
import '../../../product_orders/data/product_orders_service.dart';
import '../../../product_orders/presentation/views/product_order_details_page.dart';
import '../../../product_orders/presentation/views/product_orders_page.dart';

/// مركز إشعارات المندوب: يقرأ الإشعارات المحفوظة في الباك اند ويستقبل الجديد
/// لحظيًا عبر `/notificationHub` (حدث `NewNotification`).
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  static const DeliveryNotificationsService _service =
      DeliveryNotificationsService();

  /// لفتح تفاصيل طلب منتجات مباشرة عند الضغط على إشعارها.
  static const ProductOrdersService _productOrdersService =
      ProductOrdersService();

  final NotificationHubService _hubService = NotificationHubService();

  List<DeliveryNotificationModel> _notifications = const [];
  bool _isLoading = true;
  String? _error;
  int _unreadCount = 0;

  @override
  void initState() {
    super.initState();
    _load();
    _hubService.onNotification = (notification) {
      if (!mounted) return;
      setState(() {
        _notifications = [notification, ..._notifications];
        if (!notification.isRead) _unreadCount += 1;
      });
    };
    _hubService.connect();
  }

  @override
  void dispose() {
    _hubService.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final items = await _service.getMyNotifications();

      if (!mounted) return;

      setState(() {
        _notifications = items;
        _unreadCount = items.where((item) => !item.isRead).length;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _error = error.toString();
      });
    }
  }

  Future<void> _markAsRead(DeliveryNotificationModel notification) async {
    if (notification.isRead) return;

    try {
      await _service.markAsRead(notification.id);
    } catch (_) {
      return;
    }

    if (!mounted) return;

    setState(() {
      _notifications = _notifications
          .map(
            (item) => item.id == notification.id
                ? item.copyWith(isRead: true, readAt: DateTime.now())
                : item,
          )
          .toList();
      _unreadCount = _notifications.where((item) => !item.isRead).length;
    });
  }

  Future<void> _markAllAsRead() async {
    try {
      await _service.markAllAsRead();
    } catch (_) {
      return;
    }

    if (!mounted) return;

    setState(() {
      _notifications = _notifications
          .map((item) => item.isRead ? item : item.copyWith(isRead: true))
          .toList();
      _unreadCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text('notifications'.tr()),
            if (_unreadCount > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _unreadCount > 99 ? '99+' : '$_unreadCount',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'markAllAsRead'.tr(),
            onPressed: _markAllAsRead,
            icon: const Icon(Iconsax.tick_circle),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Iconsax.warning_2, size: 48, color: Colors.grey[400]),
              const SizedBox(height: 12),
              Text('تعذر تحميل الإشعارات'.tr(), textAlign: TextAlign.center),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _load, child: Text('إعادة المحاولة'.tr())),
            ],
          ),
        ),
      );
    }

    if (_notifications.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Iconsax.notification, size: 56, color: Colors.grey[400]),
            const SizedBox(height: 12),
            Text(
              'لا توجد إشعارات'.tr(),
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _notifications.length,
        itemBuilder: (context, index) =>
            _buildNotificationCard(_notifications[index]),
      ),
    );
  }

  IconData _iconFor(DeliveryNotificationModel notification) {
    switch (notification.type) {
      case 3:
        return Iconsax.shopping_bag;
      case 4:
        return Iconsax.truck;
      case 5:
        return Iconsax.calendar;
      case 6:
        return Iconsax.message_question;
      case 8:
        return Iconsax.wallet_3;
      default:
        return Iconsax.notification;
    }
  }

  Widget _buildNotificationCard(DeliveryNotificationModel notification) {
    const color = Color(0xFF0274C6);
    final createdAt = notification.createdAt?.toLocal();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: notification.isRead ? 0 : 2,
      color: notification.isRead ? Colors.white : color.withValues(alpha: 0.05),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(_iconFor(notification), color: color),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                notification.title.isNotEmpty
                    ? notification.title
                    : 'notifications'.tr(),
                style: TextStyle(
                  fontWeight:
                      notification.isRead ? FontWeight.w500 : FontWeight.bold,
                ),
              ),
            ),
            if (!notification.isRead)
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(notification.message),
            if (createdAt != null) ...[
              const SizedBox(height: 4),
              Text(
                DateFormat.yMd(
                  Localizations.localeOf(context).languageCode,
                ).add_jm().format(createdAt),
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ],
        ),
        onTap: () => _openNotification(notification),
      ),
    );
  }

  /// الضغط على الإشعار: تعليمه كمقروء ثم الانتقال للشاشة المرتبطة به.
  Future<void> _openNotification(DeliveryNotificationModel notification) async {
    await _markAsRead(notification);
    if (!mounted) return;

    // إشعارات طلبات المنتجات (Type = 10 / Module = 4) → فتح صفحة تفاصيل الطلب
    // مباشرة (بها زر «قبول الطلب»)، وإن لم يوجد الطلب نفتح قائمة طلبات المنتجات.
    if (notification.type == 10 || notification.module == 4) {
      DeliveryRefreshSignals.bumpProductOrders();
      final referenceId = notification.referenceId ?? 0;
      if (referenceId <= 0) return;

      final order = await _productOrdersService.findById(referenceId);
      if (!mounted) return;

      if (order != null) {
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ProductOrderDetailsPage(order: order),
          ),
        );
        if (mounted) _load();
      } else {
        await Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const ProductOrdersPage()),
        );
        if (mounted) _load();
      }
    }
  }
}
