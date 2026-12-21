enum OrderDisplayStatus {
  assigned,
  receivedFromCustomer,
  arrivedAtLaundry,
  laundryCompleted,
  receivedFromLaundry,
  leftLaundry,
  deliveredToCustomer,
  cancelled,
  unknown,
}

OrderDisplayStatus resolveOrderDisplayStatus({
  bool orderCancelled = false,
  bool deliveryProcessCancelled = false,
  int? trackingStatus,
  bool deliveryConfirmed = false,
  int? deliveryProcessStatus,
}) {
  if (trackingStatus == 6 || deliveryConfirmed || deliveryProcessStatus == 3) {
    return OrderDisplayStatus.deliveredToCustomer;
  }
  if (orderCancelled || deliveryProcessCancelled) {
    return OrderDisplayStatus.cancelled;
  }

  return switch (trackingStatus) {
    0 => OrderDisplayStatus.assigned,
    1 => OrderDisplayStatus.receivedFromCustomer,
    2 => OrderDisplayStatus.arrivedAtLaundry,
    3 => OrderDisplayStatus.laundryCompleted,
    4 => OrderDisplayStatus.receivedFromLaundry,
    5 => OrderDisplayStatus.leftLaundry,
    _ => switch (deliveryProcessStatus) {
      1 => OrderDisplayStatus.assigned,
      2 => OrderDisplayStatus.leftLaundry,
      _ => OrderDisplayStatus.unknown,
    },
  };
}

String orderDisplayStatusLabel(
  OrderDisplayStatus status, {
  required bool isArabic,
}) {
  return switch (status) {
    OrderDisplayStatus.assigned => isArabic ? 'تم التعيين' : 'Assigned',
    OrderDisplayStatus.receivedFromCustomer =>
      isArabic ? 'تم الاستلام من العميل' : 'Received from customer',
    OrderDisplayStatus.arrivedAtLaundry =>
      isArabic ? 'وصل إلى المغسلة' : 'Arrived at laundry',
    OrderDisplayStatus.laundryCompleted =>
      isArabic ? 'جاهز في المغسلة' : 'Ready at laundry',
    OrderDisplayStatus.receivedFromLaundry =>
      isArabic ? 'تم الاستلام من المغسلة' : 'Received from laundry',
    OrderDisplayStatus.leftLaundry =>
      isArabic ? 'في الطريق إلى العميل' : 'On the way to customer',
    OrderDisplayStatus.deliveredToCustomer =>
      isArabic ? 'تم التسليم للعميل' : 'Delivered to customer',
    OrderDisplayStatus.cancelled => isArabic ? 'ملغي' : 'Cancelled',
    OrderDisplayStatus.unknown => isArabic ? 'غير معروف' : 'Unknown',
  };
}

String resolvePaymentMethodLabel(int? paymentMethod, {required bool isArabic}) {
  return switch (paymentMethod) {
    1 => isArabic ? 'بطاقة ائتمان' : 'Credit card',
    2 => isArabic ? 'دفع إلكتروني' : 'Online payment',
    3 => isArabic ? 'محفظة إلكترونية' : 'Digital wallet',
    _ => isArabic ? 'غير محدد' : 'Not specified',
  };
}

String? formatStoredDistance(double? distanceKm, {required bool isArabic}) {
  if (distanceKm == null || !distanceKm.isFinite || distanceKm <= 0) {
    return null;
  }
  return '${distanceKm.toStringAsFixed(1)} ${isArabic ? 'كم' : 'km'}';
}
