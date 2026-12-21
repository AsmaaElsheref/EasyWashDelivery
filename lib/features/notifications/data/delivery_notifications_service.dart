import 'package:app/core/constants/endpoint.dart';
import 'package:app/core/data_provider/remote/dio_helper.dart';
import 'package:app/features/notifications/data/models/delivery_notification_model.dart';

/// Ø®Ø¯Ù…Ø© Ù…Ø±ÙƒØ² Ø¥Ø´Ø¹Ø§Ø±Ø§Øª Ø§Ù„Ù…Ù†Ø¯ÙˆØ¨.
class DeliveryNotificationsService {
  const DeliveryNotificationsService();

  static List<dynamic> _asList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      final inner = data['data'] ?? data['Data'] ?? data['items'] ?? data['Items'];
      if (inner is List) return inner;
    }
    return const [];
  }

  Future<List<DeliveryNotificationModel>> getMyNotifications({
    int pageNumber = 1,
    int pageSize = 50,
    int? module,
    bool? unreadOnly,
    String filter = '',
  }) async {
    final response = await DioHelper.getData(
      url: EndPoints.notificationsForCurrentUser,
      queryParameters: {
        'pageSize': pageSize,
        'pageNumber': pageNumber,
        'filter': filter,
        if (module != null && module != 0) 'module': module,
        if (unreadOnly == true) 'unreadOnly': true,
      },
    );

    return _asList(response.data)
        .whereType<Map>()
        .map(
          (item) => DeliveryNotificationModel.fromJson(
            item.cast<String, dynamic>(),
            languageCode: response.requestOptions.headers['lang']?.toString(),
          ),
        )
        .toList();
  }

  Future<int> getUnreadCount() async {
    final response = await DioHelper.getData(
      url: EndPoints.notificationsUnreadCount,
    );
    final data = response.data;
    if (data is int) return data;
    if (data is num) return data.toInt();
    if (data is Map) {
      final value = data['data'] ?? data['Data'] ?? data['count'] ?? data['Count'];
      if (value is num) return value.toInt();
      if (value != null) return int.tryParse('$value') ?? 0;
    }
    return int.tryParse('${data ?? ''}') ?? 0;
  }

  Future<bool> markAsRead(int id) async {
    final response = await DioHelper.putData(
      url: '${EndPoints.notificationMarkAsRead}$id',
    );
    final data = response.data;
    if (data is bool) return data;
    if (data is Map) return data['data'] == true || data['Data'] == true;
    return true;
  }

  Future<int> markAllAsRead() async {
    final response = await DioHelper.putData(
      url: EndPoints.notificationMarkAllAsRead,
    );
    final data = response.data;
    if (data is num) return data.toInt();
    if (data is Map) {
      final value = data['data'] ?? data['Data'];
      if (value is num) return value.toInt();
    }
    return int.tryParse('${data ?? ''}') ?? 0;
  }
}
