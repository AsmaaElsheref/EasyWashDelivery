/// إشعار محفوظ في الباك اند (مركز الإشعارات) — نسخة تطبيق المندوب.
class DeliveryNotificationModel {
  const DeliveryNotificationModel({
    required this.id,
    required this.title,
    required this.message,
    this.type = 0,
    this.module = 0,
    this.referenceId,
    this.isRead = false,
    this.readAt,
    this.createdAt,
  });

  final int id;
  final String title;
  final String message;
  final int type;
  final int module;
  final int? referenceId;
  final bool isRead;
  final DateTime? readAt;
  final DateTime? createdAt;

  static int _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse('${value ?? ''}') ?? 0;
  }

  static bool _asBool(dynamic value) {
    if (value is bool) return value;
    final raw = '${value ?? ''}'.toLowerCase();
    return raw == 'true' || raw == '1';
  }

  static DateTime? _asDate(dynamic value) {
    if (value is DateTime) return value;
    final raw = value?.toString();
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw);
  }

  factory DeliveryNotificationModel.fromJson(
    Map<String, dynamic> json, {
    String? languageCode,
  }) {
    final referenceRaw = json['referenceId'] ?? json['ReferenceId'];
    String localized(String key) {
      final lower = key[0].toLowerCase() + key.substring(1);
      final suffix = languageCode == 'ar' ? 'Ar' : 'En';
      final preferred = json['$lower$suffix'] ?? json['$key$suffix'];
      if (languageCode != null &&
          preferred is String &&
          preferred.trim().isNotEmpty) {
        return preferred;
      }
      return (json[lower] ?? json[key] ?? '').toString();
    }

    return DeliveryNotificationModel(
      id: _asInt(json['id'] ?? json['Id']),
      title: localized('Title'),
      message: localized('Message'),
      type: _asInt(json['type'] ?? json['Type']),
      module: _asInt(json['module'] ?? json['Module']),
      referenceId: referenceRaw == null ? null : _asInt(referenceRaw),
      isRead: _asBool(json['isRead'] ?? json['IsRead']),
      readAt: _asDate(json['readAt'] ?? json['ReadAt']),
      createdAt: _asDate(json['createDateTime'] ?? json['CreateDateTime']),
    );
  }

  DeliveryNotificationModel copyWith({bool? isRead, DateTime? readAt}) {
    return DeliveryNotificationModel(
      id: id,
      title: title,
      message: message,
      type: type,
      module: module,
      referenceId: referenceId,
      isRead: isRead ?? this.isRead,
      readAt: readAt ?? this.readAt,
      createdAt: createdAt,
    );
  }
}
