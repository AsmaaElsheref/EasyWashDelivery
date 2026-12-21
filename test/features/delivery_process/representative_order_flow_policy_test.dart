import 'package:app/features/delivery_process/domain/order_tracking_status.dart';
import 'package:app/features/delivery_process/domain/receipt_and_delivery_method.dart';
import 'package:app/features/delivery_process/domain/representative_order_action.dart';
import 'package:app/features/delivery_process/domain/representative_order_flow_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final full = ReceiptAndDeliveryMethod.pickupAndDeliveryByRepresentative.value;
  final customerPickup =
      ReceiptAndDeliveryMethod.customerPickupFromLaundry.value;

  test('uses the existing backend mapping without enum index assumptions', () {
    expect(full, 1);
    expect(customerPickup, 3);
    expect(OrderTrackingStatus.laundryCompleted.value, 3);
    expect(OrderTrackingStatus.deliveredToLaundry.value, 2);
  });

  test('full representative flow keeps the waiting assignment active', () {
    const expected = [
      RepresentativeOrderAction.pickupFromCustomer,
      RepresentativeOrderAction.deliverToLaundry,
      RepresentativeOrderAction.waitingForLaundry,
      RepresentativeOrderAction.pickupFromLaundry,
      RepresentativeOrderAction.deliverToCustomer,
      RepresentativeOrderAction.deliverToCustomer,
      RepresentativeOrderAction.delivered,
    ];
    for (final status in OrderTrackingStatus.values) {
      expect(
        RepresentativeOrderFlowPolicy.actionForValues(
          method: full,
          trackingStatus: status.value,
        ),
        expected[status.value],
      );
      expect(
        RepresentativeOrderFlowPolicy.isActive(
          method: full,
          trackingStatus: status.value,
        ),
        status != OrderTrackingStatus.deliveredToCustomer,
      );
    }
  });

  test('customer collection task ends at laundry and never reopens', () {
    for (var status = 2; status <= 6; status++) {
      expect(
        RepresentativeOrderFlowPolicy.actionForValues(
          method: customerPickup,
          trackingStatus: status,
        ),
        RepresentativeOrderAction.completedAtLaundry,
      );
      expect(
        RepresentativeOrderFlowPolicy.isRepresentativeTaskCompleted(
          method: customerPickup,
          trackingStatus: status,
        ),
        isTrue,
      );
      expect(
        RepresentativeOrderFlowPolicy.isActive(
          method: customerPickup,
          trackingStatus: status,
        ),
        isFalse,
      );
      expect(
        RepresentativeOrderFlowPolicy.canPickupFromLaundry(
          method: customerPickup,
          trackingStatus: status,
        ),
        isFalse,
      );
      expect(
        RepresentativeOrderFlowPolicy.canDeliverToCustomer(
          method: customerPickup,
          trackingStatus: status,
        ),
        isFalse,
      );
    }
    expect(RepresentativeOrderFlowPolicy.stages(customerPickup), [
      RepresentativeOrderAction.pickupFromCustomer,
      RepresentativeOrderAction.deliverToLaundry,
    ]);
  });

  test(
    'all combinations deny return actions except full flow at valid states',
    () {
      for (final method in <int?>[null, 0, 1, 2, 3, 4, 99]) {
        for (final status in <int?>[null, -1, 0, 1, 2, 3, 4, 5, 6, 99]) {
          expect(
            RepresentativeOrderFlowPolicy.canPickupFromLaundry(
              method: method,
              trackingStatus: status,
            ),
            method == full && status == 3,
          );
          expect(
            RepresentativeOrderFlowPolicy.canDeliverToCustomer(
              method: method,
              trackingStatus: status,
            ),
            method == full && (status == 4 || status == 5),
          );
        }
      }
    },
  );

  test('cancellation, missing values and skipping steps are blocked', () {
    for (final method in [1, 2, 3, 4]) {
      for (final status in OrderTrackingStatus.values) {
        expect(
          RepresentativeOrderFlowPolicy.canAcceptOrder(
            method: method,
            trackingStatus: status.value,
          ),
          (method == full || method == customerPickup) &&
              status == OrderTrackingStatus.awaitingCustomerPickup,
        );
      }
    }
    expect(
      RepresentativeOrderFlowPolicy.canPerform(
        action: RepresentativeOrderAction.deliverToCustomer,
        method: full,
        trackingStatus: 3,
      ),
      isFalse,
    );
    expect(
      RepresentativeOrderFlowPolicy.canPerform(
        action: RepresentativeOrderAction.deliverToLaundry,
        method: full,
        trackingStatus: 0,
      ),
      isFalse,
    );
    expect(
      RepresentativeOrderFlowPolicy.canPerform(
        action: RepresentativeOrderAction.deliverToCustomer,
        method: full,
        trackingStatus: 4,
        isCancelled: true,
      ),
      isFalse,
    );
    expect(
      RepresentativeOrderFlowPolicy.actionForValues(
        method: full,
        trackingStatus: null,
      ),
      RepresentativeOrderAction.none,
    );
  });
}
