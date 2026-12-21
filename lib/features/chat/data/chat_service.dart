/// طبقة الاتصال بباك اند الشات والدعم الفني في تطبيق المندوب.
///
/// كل الدوال ترمي [ChatApiException] برسالة مترجمة قابلة للعرض للمستخدم
/// عند فشل الطلب، حتى تستطيع الواجهات عرض Toast مناسب.
library;

import 'dart:io';

import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:dio/dio.dart';

import '../../../core/constants/endpoint.dart';
import '../../../core/errors/api_message.dart';
import '../../../core/data_provider/remote/dio_helper.dart';
import 'models/chat_models.dart';

class ChatApiException implements Exception {
  ChatApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ChatService {
  ChatService._();

  static final ChatService instance = ChatService._();

  /// استخراج رسالة الخطأ من DioException بشكل مفهوم للمستخدم.
  Never _fail(Object error, String fallback) {
    if (error is ChatApiException) {
      throw error;
    }
    if (error is DioException) {
      final message = apiErrorMessage(error);
      if (message != null) throw ChatApiException(message);
      if (error.response?.statusCode == 401 || error.response?.statusCode == 403) {
        throw ChatApiException('غير مصرح لك بالوصول إلى هذه المحادثة.'.tr());
      }
      if (error.response?.statusCode == 404) {
        throw ChatApiException('العنصر المطلوب غير موجود.'.tr());
      }
    }
    throw ChatApiException(fallback);
  }

  List<ChatConversationModel> _parseConversations(dynamic data) {
    if (data is List) {
      return data
          .whereType<Map>()
          .map((e) => ChatConversationModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      final inner = map['Items'] ?? map['items'] ?? map['Data'] ?? map['data'];
      if (inner is List) {
        return _parseConversations(inner);
      }
    }
    return [];
  }

  List<ChatMessageModel> _parseMessages(dynamic data) {
    if (data is List) {
      return data
          .whereType<Map>()
          .map((e) => ChatMessageModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    return [];
  }

  List<SupportTicketModel> _parseTickets(dynamic data) {
    if (data is List) {
      return data
          .whereType<Map>()
          .map((e) => SupportTicketModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    return [];
  }

  /// محادثات المستخدم الحالي (مندوب أو دعم).
  Future<List<ChatConversationModel>> getConversations({int pageNumber = 1, int pageSize = 30}) async {
    try {
      final response = await DioHelper.getData(
        url: '${EndPoints.baseUrl}${EndPoints.getChatConversations}',
        queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber},
      );
      return _parseConversations(response.data);
    } catch (error) {
      _fail(error, 'تعذر تحميل المحادثات، يرجى المحاولة مرة أخرى.'.tr());
    }
  }

  Future<ChatConversationModel?> getConversation(int conversationId) async {
    try {
      final response = await DioHelper.getData(
        url: '${EndPoints.baseUrl}${EndPoints.getChatConversationById}$conversationId',
      );
      if (response.data is Map) {
        return ChatConversationModel.fromJson(Map<String, dynamic>.from(response.data as Map));
      }
      return null;
    } catch (error) {
      _fail(error, 'تعذر تحميل المحادثة، يرجى المحاولة مرة أخرى.'.tr());
    }
  }

  Future<ChatConversationModel?> getConversationByTicket(int ticketId) async {
    try {
      final response = await DioHelper.getData(
        url: '${EndPoints.baseUrl}${EndPoints.getChatConversationByTicket}$ticketId',
      );
      if (response.data is Map) {
        return ChatConversationModel.fromJson(Map<String, dynamic>.from(response.data as Map));
      }
      return null;
    } catch (error) {
      _fail(error, 'تعذر تحميل محادثة التذكرة.'.tr());
    }
  }

  /// محادثة العميل المرتبطة بالطلب (العميل ↔ المندوب).
  Future<ChatConversationModel?> getOrCreateCustomerConversation(int orderId) async {
    try {
      final response = await DioHelper.postData(
        url: '${EndPoints.baseUrl}${EndPoints.getOrCreateCustomerConversation}$orderId',
        data: const {},
      );
      if (response.data is Map) {
        return ChatConversationModel.fromJson(Map<String, dynamic>.from(response.data as Map));
      }
      return null;
    } catch (error) {
      _fail(error, 'تعذر بدء المحادثة مع العميل.'.tr());
    }
  }

  /// محادثة المغسلة المرتبطة بالطلب (المندوب ↔ المغسلة).
  Future<ChatConversationModel?> getOrCreateLaundryConversation(int orderId) async {
    try {
      final response = await DioHelper.postData(
        url: '${EndPoints.baseUrl}${EndPoints.getOrCreateLaundryConversation}$orderId',
        data: const {},
      );
      if (response.data is Map) {
        return ChatConversationModel.fromJson(Map<String, dynamic>.from(response.data as Map));
      }
      return null;
    } catch (error) {
      _fail(error, 'تعذر بدء المحادثة مع المغسلة.'.tr());
    }
  }

  Future<List<ChatMessageModel>> getMessages(int conversationId) async {
    try {
      final response = await DioHelper.getData(
        url: '${EndPoints.baseUrl}${EndPoints.getChatMessagesByConversation}$conversationId',
      );
      return _parseMessages(response.data);
    } catch (error) {
      _fail(error, 'تعذر تحميل الرسائل.'.tr());
    }
  }

  /// عدد الرسائل غير المقروءة للمستخدم الحالي (من الباك إند).
  Future<int> getUnreadCount() async {
    try {
      final response = await DioHelper.getData(
        url: '${EndPoints.baseUrl}${EndPoints.getChatUnreadCount}',
      );
      final data = response.data;
      if (data is int) return data;
      if (data is String && int.tryParse(data) != null) return int.parse(data);
      return 0;
    } catch (_) {
      // لا نُفشل الشارة لو فشل عدّاد القراءة.
      return 0;
    }
  }

  /// تعليم كل رسائل محادثة كمقروءة للمستخدم الحالي.
  Future<void> markConversationAsRead(int conversationId) async {
    try {
      await DioHelper.putData(
        url: '${EndPoints.baseUrl}${EndPoints.markChatConversationRead}$conversationId',
        data: const {},
      );
    } catch (_) {
      // تجاهل: لا نعطّل المحادثة لو فشل تحديث حالة القراءة.
    }
  }

  Future<ChatMessageModel?> sendMessage({
    required int conversationId,
    String? text,
    double? latitude,
    double? longitude,
    List<ChatAttachmentModel> attachments = const [],
  }) async {
    try {
      final response = await DioHelper.postData(
        url: '${EndPoints.baseUrl}${EndPoints.sendChatRoomMessage}',
        data: {
          'ConversationId': conversationId,
          if (text != null && text.trim().isNotEmpty) 'Text': text.trim(),
          if (latitude != null && longitude != null) 'Latitude': latitude,
          if (latitude != null && longitude != null) 'Longitude': longitude,
          if (attachments.isNotEmpty)
            'Attachments': attachments.map((e) => e.toJson()).toList(),
        },
      );
      if (response.data is Map) {
        return ChatMessageModel.fromJson(Map<String, dynamic>.from(response.data as Map));
      }
      return null;
    } catch (error) {
      _fail(error, 'تعذر إرسال الرسالة.'.tr());
    }
  }

  Future<List<PresetMessageModel>> getPresetMessages(int type) async {
    try {
      final response = await DioHelper.getData(
        url: '${EndPoints.baseUrl}${EndPoints.getPresetMessages}',
        queryParameters: {'type': type},
      );
      final data = response.data;
      if (data is List) {
        return data
            .whereType<Map>()
            .map((e) => PresetMessageModel.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
      return [];
    } catch (_) {
      // الرسائل الجاهزة كماليات؛ لا نعطّل المحادثة لو فشل تحميلها.
      return [];
    }
  }

  Future<List<SupportTicketModel>> getTickets({
    int pageNumber = 1,
    int pageSize = 30,
    String filter = '',
  }) async {
    try {
      final response = await DioHelper.getData(
        url: '${EndPoints.baseUrl}${EndPoints.getSupportTickets}',
        queryParameters: {'pageSize': pageSize, 'pageNumber': pageNumber, 'filter': filter},
      );
      return _parseTickets(response.data);
    } catch (error) {
      _fail(error, 'تعذر تحميل تذاكر الدعم.'.tr());
    }
  }

  Future<SupportTicketModel?> insertTicket({
    required int category,
    required String title,
    required String description,
  }) async {
    try {
      final response = await DioHelper.postData(
        url: '${EndPoints.baseUrl}${EndPoints.insertSupportTicket}',
        data: {
          'Category': category,
          'Title': title.trim(),
          'Description': description.trim(),
        },
      );
      final data = response.data;
      if (data is Map) {
        return SupportTicketModel.fromJson(Map<String, dynamic>.from(data));
      }
      return null;
    } catch (error) {
      _fail(error, 'تعذر إنشاء تذكرة الدعم.'.tr());
    }
  }

  Future<bool> closeTicket(int ticketId) async {
    try {
      await DioHelper.putData(
        url: '${EndPoints.baseUrl}${EndPoints.closeSupportTicket}$ticketId',
        data: const {},
      );
      return true;
    } catch (error) {
      _fail(error, 'تعذر إغلاق تذكرة الدعم.'.tr());
    }
  }

  /// رفع صورة/ملف للمحادثة وإرجاع بيانات المرفق لإرساله مع الرسالة.
  Future<ChatAttachmentModel?> uploadAttachment(File file) async {
    try {
      final fileName = file.path.split(Platform.pathSeparator).last.split('/').last;
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(file.path, filename: fileName),
      });
      final response = await DioHelper.postFormData(
        url: '${EndPoints.baseUrl}${EndPoints.uploadChatAttachment}',
        data: formData,
      );
      final path = response.data is String ? (response.data as String) : '';
      if (path.isEmpty) {
        throw ChatApiException('تعذر رفع المرفق.'.tr());
      }
      final cleanPath = path.replaceAll('"', '');
      return ChatAttachmentModel(
        id: 0,
        fileName: fileName,
        fileUrl: cleanPath,
        contentType: _contentTypeFor(fileName),
      );
    } catch (error) {
      _fail(error, 'تعذر رفع المرفق.'.tr());
    }
  }

  String _contentTypeFor(String fileName) {
    final lower = fileName.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
    if (lower.endsWith('.webp')) return 'image/webp';
    if (lower.endsWith('.pdf')) return 'application/pdf';
    return 'application/octet-stream';
  }
}
