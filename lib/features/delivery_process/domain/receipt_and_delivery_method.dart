/// Existing API mapping, also used by FullOrderDetailsCard._receiptMethod:
/// 1: توصيل من خلال مندوب, 2: تسليم للمغسلة,
/// 3: استلام من المغسلة, 4: تسليم واستلام من المغسلة.
enum ReceiptAndDeliveryMethod {
  pickupAndDeliveryByRepresentative(1),
  customerDropOffAtLaundry(2),
  customerPickupFromLaundry(3),
  customerDropOffAndPickupAtLaundry(4);

  const ReceiptAndDeliveryMethod(this.value);
  final int value;

  static ReceiptAndDeliveryMethod? fromValue(int? value) {
    for (final method in values) {
      if (method.value == value) return method;
    }
    return null;
  }
}
