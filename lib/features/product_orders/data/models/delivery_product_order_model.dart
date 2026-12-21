/// نموذج طلب منتج يظهر للمندوب في تبويب «طلبات المنتجات».
class DeliveryProductOrderModel {
  final int id;
  final String orderNo;
  final String userName;
  final String phoneNumber;
  final double totalAmount;
  final int status;
  final String notes;
  final String address;
  final double deliveryFee;
  final double distanceKm;
  final double? customerLatitude;
  final double? customerLongitude;
  final int? deliveryRepresentativeId;
  final DateTime? createDateTime;
  final DateTime? deliveredAt;
  final List<DeliveryProductOrderItemModel> items;

  const DeliveryProductOrderModel({
    this.id = 0,
    this.orderNo = '',
    this.userName = '',
    this.phoneNumber = '',
    this.totalAmount = 0,
    this.status = 1,
    this.notes = '',
    this.address = '',
    this.deliveryFee = 0,
    this.distanceKm = 0,
    this.customerLatitude,
    this.customerLongitude,
    this.deliveryRepresentativeId,
    this.createDateTime,
    this.deliveredAt,
    this.items = const [],
  });

  static int _toInt(dynamic v, [int fallback = 0]) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    return int.tryParse('${v ?? ''}') ?? fallback;
  }

  static double _toDouble(dynamic v, [double fallback = 0]) {
    if (v is num) return v.toDouble();
    return double.tryParse('${v ?? ''}') ?? fallback;
  }

  static String _toText(dynamic v) => '${v ?? ''}';

  String itemsSummaryFor(String languageCode) => items
      .map((item) => '${item.quantity} × ${item.displayNameFor(languageCode)}')
      .join(languageCode == 'ar' ? '، ' : ', ');

  static dynamic _pick(Map<String, dynamic> m, List<String> keys) {
    for (final k in keys) {
      if (m.containsKey(k)) return m[k];
    }
    return null;
  }

  factory DeliveryProductOrderModel.fromJson(dynamic json) {
    final map = json is Map<String, dynamic> ? json : <String, dynamic>{};
    final itemsRaw = _pick(map, ['Items', 'items']);
    return DeliveryProductOrderModel(
      id: _toInt(_pick(map, ['Id', 'id'])),
      orderNo: _toText(_pick(map, ['OrderNo', 'orderNo'])),
      userName: _toText(_pick(map, ['UserName', 'userName'])),
      phoneNumber: _toText(_pick(map, ['PhoneNumber', 'phoneNumber'])),
      totalAmount: _toDouble(_pick(map, ['TotalAmount', 'totalAmount'])),
      status: _toInt(_pick(map, ['Status', 'status']), 1),
      notes: _toText(_pick(map, ['Notes', 'notes'])),
      address: _toText(_pick(map, ['Address', 'address'])),
      deliveryFee: _toDouble(_pick(map, ['DeliveryFee', 'deliveryFee'])),
      distanceKm: _toDouble(_pick(map, ['DistanceKm', 'distanceKm'])),
      customerLatitude:
          _pick(map, ['CustomerLatitude', 'customerLatitude']) == null
              ? null
              : _toDouble(_pick(map, ['CustomerLatitude', 'customerLatitude'])),
      customerLongitude:
          _pick(map, ['CustomerLongitude', 'customerLongitude']) == null
              ? null
              : _toDouble(
                  _pick(map, ['CustomerLongitude', 'customerLongitude'])),
      deliveryRepresentativeId: _pick(
                map,
                ['DeliveryRepresentativeId', 'deliveryRepresentativeId'],
              ) ==
              null
          ? null
          : _toInt(
              _pick(map, ['DeliveryRepresentativeId', 'deliveryRepresentativeId']),
            ),
      createDateTime: _pick(map, ['CreateDateTime', 'createDateTime']) == null
          ? null
          : DateTime.tryParse(
              _toText(_pick(map, ['CreateDateTime', 'createDateTime'])),
            ),
      deliveredAt: _pick(map, ['DeliveredAt', 'deliveredAt']) == null
          ? null
          : DateTime.tryParse(
              _toText(_pick(map, ['DeliveredAt', 'deliveredAt'])),
            ),
      items: itemsRaw is List
          ? itemsRaw
              .whereType<Map>()
              .map(
                (e) => DeliveryProductOrderItemModel.fromJson(
                  e.cast<String, dynamic>(),
                ),
              )
              .toList()
          : const [],
    );
  }
}

class DeliveryProductOrderItemModel {
  final int productId;
  final String productNameAr;
  final String productNameEn;
  final int quantity;
  final double unitPrice;

  const DeliveryProductOrderItemModel({
    this.productId = 0,
    this.productNameAr = '',
    this.productNameEn = '',
    this.quantity = 0,
    this.unitPrice = 0,
  });

  String displayNameFor(String languageCode) {
    final arabic = languageCode == 'ar';
    final preferred = arabic ? productNameAr : productNameEn;
    final fallback = arabic ? productNameEn : productNameAr;
    if (preferred.trim().isNotEmpty) return preferred;
    if (fallback.trim().isNotEmpty) return fallback;
    return arabic ? 'منتج #$productId' : 'Product #$productId';
  }

  static dynamic _pick(Map<String, dynamic> m, List<String> keys) {
    for (final k in keys) {
      if (m.containsKey(k)) return m[k];
    }
    return null;
  }

  factory DeliveryProductOrderItemModel.fromJson(dynamic json) {
    final map = json is Map<String, dynamic> ? json : <String, dynamic>{};
    return DeliveryProductOrderItemModel(
      productId: (() {
        final v = _pick(map, ['ProductId', 'productId']);
        return v is int
            ? v
            : (v is num ? v.toInt() : int.tryParse('${v ?? ''}') ?? 0);
      })(),
      productNameAr: '${_pick(map, ['ProductNameAr', 'productNameAr']) ?? ''}',
      productNameEn: '${_pick(map, ['ProductNameEn', 'productNameEn']) ?? ''}',
      quantity: (() {
        final v = _pick(map, ['Quantity', 'quantity']);
        return v is int
            ? v
            : (v is num ? v.toInt() : int.tryParse('${v ?? ''}') ?? 0);
      })(),
      unitPrice: (() {
        final v = _pick(map, ['UnitPrice', 'unitPrice']);
        return v is num
            ? v.toDouble()
            : double.tryParse('${v ?? ''}') ?? 0;
      })(),
    );
  }
}
