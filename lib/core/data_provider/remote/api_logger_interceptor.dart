import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiLoggerInterceptor extends Interceptor {
  static const _logName = 'API';

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      log(
        '''
══════════════════════════════════════════════════
🚀 API REQUEST
══════════════════════════════════════════════════
METHOD : ${options.method}
URL    : ${options.uri}

HEADERS:
${_pretty(_sanitizeHeaders(options.headers))}

QUERY:
${_pretty(options.queryParameters)}

BODY:
${_prettyBody(options.data)}
══════════════════════════════════════════════════
''',
        name: _logName,
      );
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(
    Response response,
    ResponseInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      log(
        '''
══════════════════════════════════════════════════
✅ API RESPONSE
══════════════════════════════════════════════════
STATUS : ${response.statusCode}
URL    : ${response.requestOptions.uri}

DATA:
${_pretty(response.data)}
══════════════════════════════════════════════════
''',
        name: _logName,
      );
    }

    super.onResponse(response, handler);
  }

  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) {
    if (kDebugMode) {
      log(
        '''
══════════════════════════════════════════════════
❌ API ERROR
══════════════════════════════════════════════════
METHOD : ${err.requestOptions.method}
URL    : ${err.requestOptions.uri}

STATUS :
${err.response?.statusCode}

MESSAGE :
${err.message}

RESPONSE :
${_pretty(err.response?.data)}

TYPE :
${err.type}
══════════════════════════════════════════════════
''',
        name: _logName,
      );
    }

    super.onError(err, handler);
  }

  static Map<String, dynamic> _sanitizeHeaders(Map<String, dynamic> headers) {
    return headers.map((key, value) {
      if (key.toLowerCase() == 'authorization' && value is String) {
        return MapEntry(key, _maskToken(value));
      }
      return MapEntry(key, value);
    });
  }

  static String _maskToken(String authHeader) {
    if (authHeader.startsWith('Bearer ') && authHeader.length > 20) {
      debugPrint('Token ==> $authHeader');
      return 'Bearer ***${authHeader.substring(authHeader.length - 4)}';
    }
    return '***';
  }

  static String _prettyBody(dynamic data) {
    if (data == null) return 'null';

    if (data is FormData) {
      final fields = data.fields.map((e) => '${e.key}: ${e.value}').join('\n');
      final files = data.files
          .map((e) => '${e.key}: ${e.value.filename ?? 'file'}')
          .join('\n');
      return 'FormData\nFields:\n$fields\nFiles:\n$files';
    }

    return _pretty(data);
  }

  static String _pretty(dynamic data) {
    try {
      if (data is String) {
        final decoded = jsonDecode(data);
        return const JsonEncoder.withIndent('  ').convert(decoded);
      }
      return const JsonEncoder.withIndent('  ').convert(data);
    } catch (_) {
      return data.toString();
    }
  }
}
