import '../features/delivery_process/data/models/order_model.dart';
/*bool isUrgentOrder(OrderForDeliveryProcessModel order) {
  return order.items?.any((item) => item.isUrgent == true) ?? false;
}
class PickupData {
  final String? location;
  final DateTime? from;
  final DateTime? to;

  PickupData({this.location, this.from, this.to});
}

PickupData getPickupData(OrderForDeliveryProcessModel order) {
  final isUrgent = isUrgentOrder(order);

  if (isUrgent) {
    return PickupData(
      location: order.urgentPickupLocation,
      from: order.urgentPickupTimeFrom,
      to: order.urgentpickupTimeTo,
    );
  } else {
    return PickupData(
      location: order.regularPickuplocation,
      from: order.regularPickupTimeFrom,
      to: order.regularPickupTimeTo,
    );
  }
}*/