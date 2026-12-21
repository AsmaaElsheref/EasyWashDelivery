import 'package:flutter/services.dart' show appFlavor;

enum AppEnvironment { test, production }

abstract final class AppEnvironmentConfig {
  static const testFlavorName = 'development';
  static const productionFlavorName = 'production';

  static const testApiBaseUrl = 'http://92.205.130.158:5052/api/';
  static const productionApiBaseUrl = 'https://apis.ghaseelsahl.com/api/';

  static AppEnvironment get current => fromFlavorName(appFlavor);

  static String get apiBaseUrl => apiBaseUrlFor(current);

  /// جذر السيرفر بدون لاحقة `/api/` — تستخدمه اتصالات SignalR لأن الهَبات
  /// مُسجَّلة على جذر التطبيق (`/chatHub` وليس `/api/chatHub`).
  static String get realtimeOrigin =>
      apiBaseUrl.replaceFirst(RegExp(r'api/$'), '');

  /// رابط هَب الشات المباشر.
  static String get chatHubUrl => '${realtimeOrigin}chatHub';

  static AppEnvironment fromFlavorName(String? flavorName) {
    return switch (flavorName) {
      productionFlavorName => AppEnvironment.production,
      testFlavorName || null => AppEnvironment.test,
      _ => throw UnsupportedError('Unsupported app flavor: $flavorName'),
    };
  }

  static String apiBaseUrlFor(AppEnvironment environment) {
    return switch (environment) {
      AppEnvironment.test => testApiBaseUrl,
      AppEnvironment.production => productionApiBaseUrl,
    };
  }
}
