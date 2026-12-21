/// أدوات مساعدة للتعرف على هوية المستخدم الحالي داخل الشات.
library;

import 'dart:convert';

import '../../../core/constants/constants.dart';

class ChatIdentity {
  const ChatIdentity._();

  static String? _cached;

  /// معرّف الهوية (UserId) من التوكن — نفس القيمة التي يخزّنها الباك اند في
  /// `User1Id` / `User2Id` / `SenderUserId` داخل رسائل الشات.
  static String? get currentUserId {
    if (_cached != null) return _cached;
    final token = Constants.token;
    if (token.isEmpty) return null;
    final parts = token.split('.');
    if (parts.length < 2) return null;
    try {
      final normalized = base64Url.normalize(parts[1]);
      final payload = jsonDecode(utf8.decode(base64Url.decode(normalized)));
      if (payload is Map) {
        final value = payload['UserId'] ??
            payload['userId'] ??
            payload['nameid'] ??
            payload['http://schemas.xmlsoap.org/ws/2005/05/identity/claims/nameidentifier'];
        if (value != null) {
          _cached = value.toString();
          return _cached;
        }
      }
    } catch (_) {
      // توكن غير صالح — نرجع null ليعرض الشات الرسائل بدون تمييز جهة الإرسال.
    }
    return null;
  }
}
