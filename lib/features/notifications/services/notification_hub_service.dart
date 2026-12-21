/// خدمة اتصال SignalR الخاصة بمركز الإشعارات في تطبيق المندوب.
///
/// - تستخدم هَب `/notificationHub` مع تمرير التوكن عبر
///   [HttpConnectionOptions.accessTokenFactory].
/// - تستقبل حدث `NewNotification` الذي يدفعه الباك اند عند إنشاء أي إشعار
///   (طلب جديد، راتب، ...) وتحوّله إلى [DeliveryNotificationModel].
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:signalr_netcore/signalr_client.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/constants/constants.dart';
import '../../../core/data_provider/remote/dio_helper.dart';
import '../data/models/delivery_notification_model.dart';

class NotificationHubService {
  NotificationHubService({this.onNotification, this.onConnectionChanged});

  /// يُنادى عند وصول إشعار جديد من السيرفر.
  void Function(DeliveryNotificationModel notification)? onNotification;

  /// يُنادى عند تغيّر حالة الاتصال.
  void Function(bool connected)? onConnectionChanged;

  static const String _eventName = 'NewNotification';

  HubConnection? _connection;
  bool _starting = false;
  bool _disposed = false;

  bool get isConnected => _connection?.state == HubConnectionState.Connected;

  /// فتح الاتصال بالهَب (آمن للاستدعاء أكثر من مرة).
  Future<void> connect() async {
    if (_disposed || _starting || isConnected) return;

    final token = Constants.token.isNotEmpty
        ? Constants.token
        : (DioHelper.authToken ?? '');
    if (token.isEmpty) {
      if (kDebugMode) {
        debugPrint('NotificationHub: skipped connect because the token is empty');
      }
      return;
    }

    _starting = true;

    try {
      final connection = HubConnectionBuilder()
          .withUrl(
            '${AppEnvironmentConfig.realtimeOrigin}notificationHub',
            options: HttpConnectionOptions(
              accessTokenFactory: () async => token,
              logMessageContent: false,
            ),
          )
          .withAutomaticReconnect()
          .build();

      connection.on(_eventName, (arguments) {
        if (_disposed || arguments == null || arguments.isEmpty) return;
        final raw = arguments.first;
        if (raw is! Map) return;
        try {
          onNotification?.call(
            DeliveryNotificationModel.fromJson(
              raw.map((key, value) => MapEntry('$key', value)),
              languageCode: DioHelper.dio.options.headers['lang']?.toString(),
            ),
          );
        } catch (error) {
          if (kDebugMode) {
            debugPrint('NotificationHub: parse failed ($error)');
          }
        }
      });

      connection.onreconnecting(({error}) {
        onConnectionChanged?.call(false);
      });
      connection.onreconnected(({connectionId}) {
        onConnectionChanged?.call(true);
      });
      connection.onclose(({error}) {
        onConnectionChanged?.call(false);
      });

      await connection.start();
      _connection = connection;
      onConnectionChanged?.call(true);
    } catch (error) {
      if (kDebugMode) {
        debugPrint('NotificationHub: connect failed ($error)');
      }
      onConnectionChanged?.call(false);
    } finally {
      _starting = false;
    }
  }

  Future<void> disconnect() async {
    final connection = _connection;
    _connection = null;
    if (connection == null) return;
    try {
      await connection.stop();
    } catch (_) {
      // تجاهل أخطاء الإغلاق.
    }
    onConnectionChanged?.call(false);
  }

  Future<void> dispose() async {
    _disposed = true;
    await disconnect();
  }
}
