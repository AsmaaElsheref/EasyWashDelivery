import 'package:dio/dio.dart';

/// Prefer the server's localized error, then let the caller supply a fallback.
String? apiErrorMessage(Object error) {
  if (error is! DioException) return null;
  final language = error.requestOptions.headers['lang'];
  final data = error.response?.data;
  final suffix = language == 'ar' ? 'Ar' : 'En';
  final nested = data is Map ? data['error'] : null;
  final candidates = [
    if (data is Map) ...[
      data['Message$suffix'],
      data['message$suffix'],
      data['Message'],
      data['message'],
      if (nested is Map) nested['message'],
    ],
    if (data is String) data,
  ];
  for (final value in candidates.whereType<String>()) {
    final text = value.trim();
    if (text.isEmpty || text.startsWith('<')) continue;
    if (language == 'en' && RegExp('[ء-ي]').hasMatch(text)) continue;
    return text;
  }
  return null;
}
