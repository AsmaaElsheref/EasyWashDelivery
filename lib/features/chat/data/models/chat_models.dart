/// نماذج بيانات الشات والدعم الفني في تطبيق المندوب.
///
/// ملاحظة: الباك اند يرجع أسماء الخصائص PascalCase (PropertyNamingPolicy = null)
/// لذلك كل التحويلات تتعامل مع الحالتين PascalCase و camelCase.
library;
import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;

int _toInt(dynamic value, {int fallback = 0}) {
  if (value == null) return fallback;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value.toString()) ?? fallback;
}

double? _toDouble(dynamic value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString());
}

DateTime? _toDate(dynamic value) {
  if (value == null) return null;
  return DateTime.tryParse(value.toString())?.toLocal();
}

String _toText(dynamic value, [String fallback = '']) {
  if (value == null) return fallback;
  return value.toString();
}

dynamic _pick(Map<String, dynamic> json, String pascal, [String? camel]) {
  if (json.containsKey(pascal)) return json[pascal];
  final camelKey = camel ?? (pascal.substring(0, 1).toLowerCase() + pascal.substring(1));
  return json[camelKey];
}

/// أنواع المحادثات كما هي في الباك اند.
class ConversationTypes {
  static const int delivery = 1; // العميل ↔ المندوب
  static const int laundry = 2; // المندوب ↔ المغسلة
  static const int supportTicket = 3; // المستخدم ↔ الدعم الفني
}

/// حالات تذكرة الدعم.
class TicketStatuses {
  static const int open = 1;
  static const int pending = 2;
  static const int inProgress = 3;
  static const int resolved = 4;
  static const int closed = 5;

  static String label(int status) {
    switch (status) {
      case open:
        return 'مفتوحة'.tr();
      case pending:
        return 'قيد الانتظار'.tr();
      case inProgress:
        return 'جاري المعالجة'.tr();
      case resolved:
        return 'تم الحل'.tr();
      case closed:
        return 'مغلقة'.tr();
      default:
        return 'غير معروف'.tr();
    }
  }
}

/// تصنيفات تذكرة الدعم.
class TicketCategories {
  static const Map<int, String> labels = {
    1: 'مشكلة في الدفع',
    2: 'مشكلة في رفع الملفات',
    3: 'مشكلة في التوصيل',
    4: 'مشكلة في الاستلام',
    5: 'قطعة تالفة',
    6: 'استرداد مبلغ',
    99: 'أخرى',
  };
}

class ChatAttachmentModel {
  ChatAttachmentModel({
    required this.id,
    required this.fileName,
    required this.fileUrl,
    required this.contentType,
  });

  final int id;
  final String fileName;
  final String fileUrl;
  final String contentType;

  bool get isImage {
    final lower = fileName.toLowerCase();
    return contentType.toLowerCase().startsWith('image') ||
        lower.endsWith('.png') ||
        lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.webp');
  }

  factory ChatAttachmentModel.fromJson(Map<String, dynamic> json) {
    return ChatAttachmentModel(
      id: _toInt(_pick(json, 'Id')),
      fileName: _toText(_pick(json, 'FileName')),
      fileUrl: _toText(_pick(json, 'FileUrl')),
      contentType: _toText(_pick(json, 'ContentType')),
    );
  }

  Map<String, dynamic> toJson() => {
        'FileName': fileName,
        'FileUrl': fileUrl,
        'ContentType': contentType,
      };
}

class ChatMessageModel {
  ChatMessageModel({
    required this.id,
    required this.conversationId,
    required this.senderUserId,
    required this.senderName,
    required this.senderImageUrl,
    this.text,
    this.latitude,
    this.longitude,
    this.createdAt,
    this.attachments = const [],
  });

  final int id;
  final int conversationId;
  final String senderUserId;
  final String senderName;
  final String senderImageUrl;
  final String? text;
  final double? latitude;
  final double? longitude;
  final DateTime? createdAt;
  final List<ChatAttachmentModel> attachments;

  bool get hasLocation =>
      latitude != null && longitude != null && (latitude != 0 || longitude != 0);

  bool get hasAttachments => attachments.isNotEmpty;

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    final rawAttachments = _pick(json, 'Attachments');
    return ChatMessageModel(
      id: _toInt(_pick(json, 'Id')),
      conversationId: _toInt(_pick(json, 'ConversationId')),
      senderUserId: _toText(_pick(json, 'SenderUserId')),
      senderName: _toText(_pick(json, 'SenderUser')),
      senderImageUrl: _toText(_pick(json, 'SenderUserImageUrl')),
      text: (_pick(json, 'Text') ?? '').toString().trim().isEmpty
          ? null
          : _toText(_pick(json, 'Text')),
      latitude: _toDouble(_pick(json, 'Latitude')),
      longitude: _toDouble(_pick(json, 'Longitude')),
      createdAt: _toDate(_pick(json, 'CreatedAt')),
      attachments: rawAttachments is List
          ? rawAttachments
              .whereType<Map>()
              .map((e) => ChatAttachmentModel.fromJson(Map<String, dynamic>.from(e)))
              .toList()
          : const [],
    );
  }
}

class ChatConversationModel {
  ChatConversationModel({
    required this.id,
    required this.type,
    required this.user1Id,
    required this.user1Name,
    required this.user1ImageUrl,
    required this.user2Id,
    required this.user2Name,
    required this.user2ImageUrl,
    this.ticketId,
    this.ticketTitle,
    this.orderId,
    this.orderNo,
    this.lastMessageAt,
    this.messages = const [],
  });

  final int id;
  final int type;
  final String user1Id;
  final String user1Name;
  final String user1ImageUrl;
  final String user2Id;
  final String user2Name;
  final String user2ImageUrl;
  final int? ticketId;
  final String? ticketTitle;
  final int? orderId;
  final int? orderNo;
  final DateTime? lastMessageAt;
  final List<ChatMessageModel> messages;

  /// اسم الطرف الآخر بالنسبة للمستخدم الحالي.
  String partnerName(String? currentUserId) {
    if (currentUserId != null && currentUserId == user2Id) {
      return user1Name.isEmpty ? 'المستخدم'.tr() : user1Name;
    }
    return user2Name.isEmpty ? 'المستخدم'.tr() : user2Name;
  }

  String get typeLabel {
    switch (type) {
      case ConversationTypes.delivery:
        return 'العميل'.tr();
      case ConversationTypes.laundry:
        return 'المغسلة'.tr();
      case ConversationTypes.supportTicket:
        return 'الدعم الفني'.tr();
      default:
        return 'محادثة'.tr();
    }
  }

  ChatMessageModel? get lastMessage {
    if (messages.isEmpty) return null;
    return messages.reduce((a, b) {
      final aDate = a.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final bDate = b.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return bDate.isAfter(aDate) ? b : a;
    });
  }

  factory ChatConversationModel.fromJson(Map<String, dynamic> json) {
    final rawMessages = _pick(json, 'Messages');
    final orderNo = _pick(json, 'OrderNo');
    return ChatConversationModel(
      id: _toInt(_pick(json, 'Id')),
      type: _toInt(_pick(json, 'Type'), fallback: ConversationTypes.delivery),
      user1Id: _toText(_pick(json, 'User1Id')),
      user1Name: _toText(_pick(json, 'User1')),
      user1ImageUrl: _toText(_pick(json, 'User1ImageUrl')),
      user2Id: _toText(_pick(json, 'User2Id')),
      user2Name: _toText(_pick(json, 'User2')),
      user2ImageUrl: _toText(_pick(json, 'User2ImageUrl')),
      ticketId: _pick(json, 'TicketId') == null ? null : _toInt(_pick(json, 'TicketId')),
      ticketTitle: _pick(json, 'TicketTitle') == null ? null : _toText(_pick(json, 'TicketTitle')),
      orderId: _pick(json, 'OrderId') == null ? null : _toInt(_pick(json, 'OrderId')),
      orderNo: orderNo == null ? null : _toInt(orderNo),
      lastMessageAt: _toDate(_pick(json, 'LastMessageAt')) ?? _toDate(_pick(json, 'CreatedAt')),
      messages: rawMessages is List
          ? rawMessages
              .whereType<Map>()
              .map((e) => ChatMessageModel.fromJson(Map<String, dynamic>.from(e)))
              .toList()
          : const [],
    );
  }
}

class PresetMessageModel {
  PresetMessageModel({required this.id, required this.content, required this.priority, required this.appliesTo});

  final int id;
  final String content;
  final int priority;
  final int appliesTo;

  factory PresetMessageModel.fromJson(Map<String, dynamic> json) {
    return PresetMessageModel(
      id: _toInt(_pick(json, 'Id')),
      content: _toText(_pick(json, 'Content')),
      priority: _toInt(_pick(json, 'Priority')),
      appliesTo: _toInt(_pick(json, 'AppliesTo')),
    );
  }
}

class SupportTicketModel {
  SupportTicketModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    this.createdByUserId,
    this.createdByUser,
    this.assignedToUser,
    this.closedAt,
  });

  final int id;
  final String title;
  final String description;
  final int category;
  final int status;
  final String? createdByUserId;
  final String? createdByUser;
  final String? assignedToUser;
  final DateTime? closedAt;

  String get categoryLabel => (TicketCategories.labels[category] ?? 'أخرى').tr();

  String get statusLabel => TicketStatuses.label(status);

  factory SupportTicketModel.fromJson(Map<String, dynamic> json) {
    return SupportTicketModel(
      id: _toInt(_pick(json, 'Id')),
      title: _toText(_pick(json, 'Title')),
      description: _toText(_pick(json, 'Description')),
      category: _toInt(_pick(json, 'Category')),
      status: _toInt(_pick(json, 'Status')),
      createdByUserId: _pick(json, 'CreatedByUserId') == null
          ? null
          : _toText(_pick(json, 'CreatedByUserId')),
      createdByUser: _pick(json, 'CreatedByUser') == null ? null : _toText(_pick(json, 'CreatedByUser')),
      assignedToUser: _pick(json, 'AssignedToUser') == null
          ? null
          : _toText(_pick(json, 'AssignedToUser')),
      closedAt: _toDate(_pick(json, 'ClosedAt')),
    );
  }
}
