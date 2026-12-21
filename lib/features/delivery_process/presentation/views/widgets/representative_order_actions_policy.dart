import 'package:flutter/foundation.dart';

import '../../../../order/data/models/order_model.dart';

export '../../../domain/representative_order_action.dart';
import '../../../domain/representative_order_action.dart';
import '../../../domain/representative_order_flow_policy.dart';

/// Presentation adapter for the existing API model.
class RepresentativeOrderActionsPolicy {
  const RepresentativeOrderActionsPolicy._();

  static RepresentativeOrderAction actionFor(OrderModel order) =>
      RepresentativeOrderFlowPolicy.actionForValues(
        trackingStatus: order.trackingStatus,
        method: order.receiptAndDeliveryMethods,
        isCancelled: order.isCancelled == true,
      );
}

class PickupTimeValidationResult {
  final bool isAllowed;
  final String? message;
  final DateTime? allowedFrom;

  const PickupTimeValidationResult({
    required this.isAllowed,
    this.message,
    this.allowedFrom,
  });
}

const Duration _businessUtcOffset = Duration(hours: 3);

DateTime _asBusinessWallClock(DateTime value) {
  if (!value.isUtc) return value;

  final adjusted = value.add(_businessUtcOffset);
  return DateTime(
    adjusted.year,
    adjusted.month,
    adjusted.day,
    adjusted.hour,
    adjusted.minute,
    adjusted.second,
    adjusted.millisecond,
    adjusted.microsecond,
  );
}

DateTime _businessNow() => _asBusinessWallClock(DateTime.now().toUtc());

DateTime? resolveCustomerPickupStartTime(OrderModel order) {
  // PickupTimeFrom is the authoritative start returned for the whole order.
  // Group-specific times are only fallbacks for older/split-order responses.
  if (order.pickupTimeFrom != null) {
    return _asBusinessWallClock(order.pickupTimeFrom!);
  }

  final items = order.items ?? const [];
  final hasUrgent = items.any((item) => item.isUrgent == true);
  final hasRegular = items.any((item) => item.isUrgent != true);

  DateTime? pickupStartTime;
  if (hasUrgent && hasRegular) {
    final startTimes = <DateTime>[
      if (order.urgentPickupTimeFrom != null) order.urgentPickupTimeFrom!,
      if (order.regularPickupTimeFrom != null) order.regularPickupTimeFrom!,
    ];

    if (startTimes.isNotEmpty) {
      // A mixed order is picked up once, so all included pickup groups must
      // have reached their allowed start time.
      pickupStartTime = startTimes.reduce((a, b) => a.isAfter(b) ? a : b);
    }
  } else if (hasUrgent && order.urgentPickupTimeFrom != null) {
    pickupStartTime = order.urgentPickupTimeFrom;
  } else if (hasRegular && order.regularPickupTimeFrom != null) {
    pickupStartTime = order.regularPickupTimeFrom;
  }

  return pickupStartTime == null ? null : _asBusinessWallClock(pickupStartTime);
}

PickupTimeValidationResult validateCustomerPickupTime(
  OrderModel order, {
  required bool isArabic,
  DateTime? currentTime,
}) {
  final pickupStartTime = resolveCustomerPickupStartTime(order);

  if (pickupStartTime == null) {
    if (kDebugMode) {
      debugPrint(
        'Blocked customer pickup: missing pickup start time for order ${order.id}.',
      );
    }
    return PickupTimeValidationResult(
      isAllowed: false,
      message:
          isArabic
              ? 'موعد استلام الطلب غير متاح حاليًا. يرجى تحديث بيانات الطلب.'
              : 'The pickup time is unavailable. Please refresh the order details.',
    );
  }

  final now =
      currentTime == null ? _businessNow() : _asBusinessWallClock(currentTime);
  final canPickup = !now.isBefore(pickupStartTime);
  if (!canPickup) {
    final hour =
        pickupStartTime.hour % 12 == 0 ? 12 : pickupStartTime.hour % 12;
    final minute = pickupStartTime.minute.toString().padLeft(2, '0');
    final period =
        isArabic
            ? (pickupStartTime.hour < 12 ? 'ص' : 'م')
            : (pickupStartTime.hour < 12 ? 'AM' : 'PM');
    final formattedTime = '$hour:$minute $period';

    return PickupTimeValidationResult(
      isAllowed: false,
      message:
          isArabic
              ? 'يمكن استلام الطلب بداية من الساعة $formattedTime.'
              : 'Pickup is available starting at $formattedTime.',
      allowedFrom: pickupStartTime,
    );
  }

  return PickupTimeValidationResult(
    isAllowed: true,
    allowedFrom: pickupStartTime,
  );
}
