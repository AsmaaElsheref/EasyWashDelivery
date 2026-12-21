import 'order_tracking_status.dart';
import 'receipt_and_delivery_method.dart';
import 'representative_order_action.dart';

/// Shared rules for representative actions, progress and order lists.
/// Unknown/missing values fail closed; laundry processing is still an active
/// assignment for a representative who must return the order to the customer.
class RepresentativeOrderFlowPolicy {
  const RepresentativeOrderFlowPolicy._();

  static bool isPickupAndDeliveryByRepresentative(int? method) =>
      ReceiptAndDeliveryMethod.fromValue(method) ==
      ReceiptAndDeliveryMethod.pickupAndDeliveryByRepresentative;

  static bool endsAtLaundry(int? method) =>
      ReceiptAndDeliveryMethod.fromValue(method) ==
      ReceiptAndDeliveryMethod.customerPickupFromLaundry;

  static bool canAcceptOrder({
    required int? method,
    required int? trackingStatus,
    bool isCancelled = false,
  }) =>
      !isCancelled &&
      (isPickupAndDeliveryByRepresentative(method) || endsAtLaundry(method)) &&
      OrderTrackingStatus.fromValue(trackingStatus) ==
          OrderTrackingStatus.awaitingCustomerPickup;

  static bool isRepresentativeTaskCompleted({
    required int? method,
    required int? trackingStatus,
  }) {
    final status = OrderTrackingStatus.fromValue(trackingStatus);
    if (status == null) return false;
    if (isPickupAndDeliveryByRepresentative(method)) {
      return status == OrderTrackingStatus.deliveredToCustomer;
    }
    // Later laundry lifecycle states do not reopen an already finished task.
    return endsAtLaundry(method) &&
        status.value >= OrderTrackingStatus.deliveredToLaundry.value;
  }

  static bool isActive({
    required int? method,
    required int? trackingStatus,
    bool isCancelled = false,
  }) =>
      !isCancelled &&
      (isPickupAndDeliveryByRepresentative(method) || endsAtLaundry(method)) &&
      OrderTrackingStatus.fromValue(trackingStatus) != null &&
      !isRepresentativeTaskCompleted(
        method: method,
        trackingStatus: trackingStatus,
      );

  static bool canPickupFromLaundry({
    required int? method,
    required int? trackingStatus,
  }) =>
      isPickupAndDeliveryByRepresentative(method) &&
      OrderTrackingStatus.fromValue(trackingStatus) ==
          OrderTrackingStatus.laundryCompleted;

  static bool canDeliverToCustomer({
    required int? method,
    required int? trackingStatus,
  }) =>
      isPickupAndDeliveryByRepresentative(method) &&
      (OrderTrackingStatus.fromValue(trackingStatus) ==
              OrderTrackingStatus.receivedFromLaundry ||
          OrderTrackingStatus.fromValue(trackingStatus) ==
              OrderTrackingStatus.onTheWayToCustomer);

  static RepresentativeOrderAction actionForValues({
    required int? method,
    required int? trackingStatus,
    bool isCancelled = false,
  }) {
    if (isCancelled) return RepresentativeOrderAction.none;
    if (isRepresentativeTaskCompleted(
      method: method,
      trackingStatus: trackingStatus,
    )) {
      return endsAtLaundry(method)
          ? RepresentativeOrderAction.completedAtLaundry
          : RepresentativeOrderAction.delivered;
    }
    if (!isActive(method: method, trackingStatus: trackingStatus)) {
      return RepresentativeOrderAction.none;
    }
    return switch (OrderTrackingStatus.fromValue(trackingStatus)) {
      OrderTrackingStatus.awaitingCustomerPickup =>
        RepresentativeOrderAction.pickupFromCustomer,
      OrderTrackingStatus.receivedFromCustomer =>
        RepresentativeOrderAction.deliverToLaundry,
      OrderTrackingStatus.deliveredToLaundry =>
        RepresentativeOrderAction.waitingForLaundry,
      OrderTrackingStatus.laundryCompleted =>
        RepresentativeOrderAction.pickupFromLaundry,
      OrderTrackingStatus.receivedFromLaundry ||
      OrderTrackingStatus
          .onTheWayToCustomer => RepresentativeOrderAction.deliverToCustomer,
      _ => RepresentativeOrderAction.none,
    };
  }

  static bool canPerform({
    required RepresentativeOrderAction action,
    required int? method,
    required int? trackingStatus,
    bool isCancelled = false,
  }) =>
      const {
        RepresentativeOrderAction.pickupFromCustomer,
        RepresentativeOrderAction.deliverToLaundry,
        RepresentativeOrderAction.pickupFromLaundry,
        RepresentativeOrderAction.deliverToCustomer,
      }.contains(action) &&
      actionForValues(
            method: method,
            trackingStatus: trackingStatus,
            isCancelled: isCancelled,
          ) ==
          action;

  static List<RepresentativeOrderAction> stages(int? method) {
    if (isPickupAndDeliveryByRepresentative(method)) {
      return const [
        RepresentativeOrderAction.pickupFromCustomer,
        RepresentativeOrderAction.deliverToLaundry,
        RepresentativeOrderAction.waitingForLaundry,
        RepresentativeOrderAction.pickupFromLaundry,
        RepresentativeOrderAction.deliverToCustomer,
      ];
    }
    if (endsAtLaundry(method)) {
      return const [
        RepresentativeOrderAction.pickupFromCustomer,
        RepresentativeOrderAction.deliverToLaundry,
      ];
    }
    return const [];
  }
}
