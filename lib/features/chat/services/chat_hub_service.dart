/// خدمة اتصال SignalR الخاصة بالشات في تطبيق المندوب.
///
/// - تستخدم هَب `/chatHub` مع تمرير التوكن عبر [HttpConnectionOptions.accessTokenFactory].
/// - تنضم لمجموعة المحادثة عبر `JoinConversation` وتغادرها عبر `LeaveConversation`.
/// - تستقبل الرسائل الجديدة من حدث `ReceiveMessage`.
library;

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:signalr_netcore/signalr_client.dart';

import '../../../core/config/app_environment.dart';
import '../../../core/constants/constants.dart';

class ChatHubService {
  ChatHubService({this.onMessage, this.onConnectionChanged});

  /// يُنادى عند وصول رسالة جديدة من السيرفر.
  final void Function(Map<String, dynamic> payload)? onMessage;

  /// يُنادى عند تغيّر حالة الاتصال (متصل / غير متصل).
  final void Function(bool connected)? onConnectionChanged;

  HubConnection? _connection;
  bool _starting = false;
  int? _currentConversationId;

  bool get isConnected => _connection?.state == HubConnectionState.Connected;

  /// فتح الاتصال بالهَب (آمن للاستدعاء أكثر من مرة).
  Future<void> connect() async {
    if (_starting || isConnected) return;
    if (Constants.token.isEmpty) {
      // لا يمكن الاتصال بدون توكن؛ تبقى الواجهة تعمل عبر REST.
      if (kDebugMode) {
        debugPrint('ChatHub: skipped connect because the token is empty');
      }
      return;
    }
    _starting = true;
    try {
      final connection = HubConnectionBuilder()
          .withUrl(
            AppEnvironmentConfig.chatHubUrl,
            options: HttpConnectionOptions(
              accessTokenFactory: () async => Constants.token,
              requestTimeout: 30000,
              logMessageContent: false,
            ),
          )
          .withAutomaticReconnect(
            retryDelays: const [0, 2000, 5000, 10000, 30000],
          )
          .build();

      connection.on('ReceiveMessage', (args) {
        final payload = _extractPayload(args);
        if (payload != null) {
          onMessage?.call(payload);
        }
      });

      connection.onreconnecting(({error}) {
        onConnectionChanged?.call(false);
        if (kDebugMode) {
          debugPrint('ChatHub reconnecting: $error');
        }
      });

      connection.onreconnected(({connectionId}) {
        onConnectionChanged?.call(true);
        // إعادة الانضمام للمحادثة المفتوحة بعد إعادة الاتصال.
        final conversationId = _currentConversationId;
        if (conversationId != null) {
          joinConversation(conversationId);
        }
      });

      connection.onclose(({error}) {
        onConnectionChanged?.call(false);
        if (kDebugMode) {
          debugPrint('ChatHub closed: $error');
        }
      });

      await connection.start();
      _connection = connection;
      onConnectionChanged?.call(true);
    } catch (error) {
      if (kDebugMode) {
        debugPrint('ChatHub connect failed: $error');
      }
      onConnectionChanged?.call(false);
    } finally {
      _starting = false;
    }
  }

  /// الانضمام لمجموعة محادثة لاستقبال رسائلها.
  Future<void> joinConversation(int conversationId) async {
    if (conversationId <= 0) return;
    _currentConversationId = conversationId;
    final connection = _connection;
    if (connection == null) return;
    try {
      if (connection.state != HubConnectionState.Connected) {
        await connection.start();
      }
      await connection.invoke('JoinConversation', args: <Object>[conversationId]);
    } catch (error) {
      if (kDebugMode) {
        debugPrint('ChatHub joinConversation failed: $error');
      }
    }
  }

  /// مغادرة مجموعة محادثة.
  Future<void> leaveConversation(int conversationId) async {
    if (conversationId <= 0) return;
    if (_currentConversationId == conversationId) {
      _currentConversationId = null;
    }
    final connection = _connection;
    if (connection == null) return;
    try {
      if (connection.state == HubConnectionState.Connected) {
        await connection.invoke('LeaveConversation', args: <Object>[conversationId]);
      }
    } catch (error) {
      if (kDebugMode) {
        debugPrint('ChatHub leaveConversation failed: $error');
      }
    }
  }

  /// استخراج جسم الرسالة من وسائط SignalR مع دعم أكثر من شكل للبيانات.
  Map<String, dynamic>? _extractPayload(List<Object?>? args) {
    if (args == null || args.isEmpty) return null;
    final first = args.first;
    if (first is Map<String, dynamic>) return first;
    if (first is Map) return Map<String, dynamic>.from(first);
    if (first is String && first.trimLeft().startsWith('{')) {
      try {
        final decoded = jsonDecode(first);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  Future<void> dispose() async {
    final connection = _connection;
    _connection = null;
    _currentConversationId = null;
    if (connection != null) {
      try {
        await connection.stop();
      } catch (_) {
        // تجاهل أخطاء الإغلاق.
      }
    }
  }
}
