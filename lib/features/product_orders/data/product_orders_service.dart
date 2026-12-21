import 'package:app/core/constants/endpoint.dart';
import 'package:app/core/data_provider/remote/dio_helper.dart';

import 'models/delivery_product_order_model.dart';

/// خدمة طلبات المنتجات الخاصة بالمندوب.
class ProductOrdersService {
  const ProductOrdersService();

  static List<dynamic> _asList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      final inner = data['data'] ?? data['Data'] ?? data['items'] ?? data['Items'];
      if (inner is List) return inner;
    }
    return const [];
  }

  /// الطلبات المتاحة للقبول (لم يقبلها أي مندوب بعد).
  Future<List<DeliveryProductOrderModel>> getAvailable() async {
    final response = await DioHelper.getData(
      url: EndPoints.getProductOrdersAvailableForDelivery,
    );
    return _asList(response.data)
        .whereType<Map>()
        .map((e) => DeliveryProductOrderModel.fromJson(e.cast<String, dynamic>()))
        .toList();
  }

  /// الطلبات الموكلة للمندوب الحالي (قيد التوصيل).
  Future<List<DeliveryProductOrderModel>> getAssigned() async {
    final response = await DioHelper.getData(
      url: EndPoints.getProductOrdersAssignedForCurrentUser,
    );
    return _asList(response.data)
        .whereType<Map>()
        .map((e) => DeliveryProductOrderModel.fromJson(e.cast<String, dynamic>()))
        .toList();
  }

  /// الطلبات التي سلّمها المندوب الحالي (تاب «المنتجات» في السجل).
  Future<List<DeliveryProductOrderModel>> getHistory() async {
    final response = await DioHelper.getData(
      url: EndPoints.getProductOrdersHistory,
    );
    return _asList(response.data)
        .whereType<Map>()
        .map((e) => DeliveryProductOrderModel.fromJson(e.cast<String, dynamic>()))
        .toList();
  }

  /// قبول الطلب: ينسبه للمندوب الحالي (يرجّع DTO عند النجاح، ويرمي على الخطأ).
  Future<bool> accept(int id) async {
    await DioHelper.putData(
      url: '${EndPoints.acceptProductOrder}$id',
      data: <String, dynamic>{},
    );
    return true;
  }

  /// البحث عن طلب منتجات بالمعرّف من قوائم المندوب (المسندة ثم المتاحة ثم السجل).
  /// يُستخدم عند الضغط على إشعار طلب منتجات لفتح صفحة التفاصيل مباشرة.
  Future<DeliveryProductOrderModel?> findById(int id) async {
    if (id <= 0) return null;

    Future<DeliveryProductOrderModel?> search(
      Future<List<DeliveryProductOrderModel>> Function() loader,
    ) async {
      try {
        final list = await loader();
        for (final order in list) {
          if (order.id == id) return order;
        }
      } catch (_) {
        // نتجاهل فشل مصدر واحد ونكمل بالبقية.
      }
      return null;
    }

    return await search(getAssigned) ??
        await search(getAvailable) ??
        await search(getHistory);
  }

  /// تسليم الطلب للعميل (يرجّع DTO عند النجاح، ويرمي على الخطأ).
  Future<bool> deliver(int id) async {
    await DioHelper.putData(
      url: '${EndPoints.deliverProductOrder}$id',
      data: <String, dynamic>{},
    );
    return true;
  }
}
