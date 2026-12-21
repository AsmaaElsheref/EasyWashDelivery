/// Order.TrackingStatus values, not DeliveryProcess.Status values.
enum OrderTrackingStatus {
  awaitingCustomerPickup(0),
  receivedFromCustomer(1),
  deliveredToLaundry(2),
  laundryCompleted(3),
  receivedFromLaundry(4),
  onTheWayToCustomer(5),
  deliveredToCustomer(6);

  const OrderTrackingStatus(this.value);
  final int value;

  static OrderTrackingStatus? fromValue(int? value) {
    for (final status in values) {
      if (status.value == value) return status;
    }
    return null;
  }
}
