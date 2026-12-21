import 'package:app/features/delivery_process/presentation/views/widgets/representative_order_actions_policy.dart';
import 'package:app/features/order/data/models/order_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('validateCustomerPickupTime', () {
    final pickupStart = DateTime(2026, 7, 22, 19, 14);

    OrderModel regularOrder({DateTime? pickupTimeFrom}) {
      return OrderModel(
        id: 1,
        items: [OrderItems(isUrgent: false)],
        regularPickupTimeFrom: pickupTimeFrom ?? pickupStart,
      );
    }

    test('blocks before the pickup start time', () {
      final result = validateCustomerPickupTime(
        regularOrder(),
        isArabic: false,
        currentTime: DateTime(2026, 7, 22, 19, 13),
      );

      expect(result.isAllowed, isFalse);
      expect(result.message, 'Pickup is available starting at 7:14 PM.');
    });

    test('allows at the pickup start time', () {
      final result = validateCustomerPickupTime(
        regularOrder(),
        isArabic: false,
        currentTime: DateTime(2026, 7, 22, 19, 14),
      );

      expect(result.isAllowed, isTrue);
    });

    test('allows after the pickup start time', () {
      final result = validateCustomerPickupTime(
        regularOrder(),
        isArabic: false,
        currentTime: DateTime(2026, 7, 22, 19, 17),
      );

      expect(result.isAllowed, isTrue);
    });

    test('remains allowed after the former pickup end time', () {
      final order = regularOrder();
      order.regularPickupTimeTo = DateTime(2026, 7, 22, 20);

      final result = validateCustomerPickupTime(
        order,
        isArabic: false,
        currentTime: DateTime(2026, 7, 22, 23),
      );

      expect(result.isAllowed, isTrue);
    });

    test('converts a UTC API date to the UTC+3 business clock once', () {
      final utcStart = DateTime.parse('2026-07-22T17:14:00Z');
      final resolved = resolveCustomerPickupStartTime(
        regularOrder(pickupTimeFrom: utcStart),
      );

      expect(resolved, DateTime(2026, 7, 22, 20, 14));
      expect(resolved!.isUtc, isFalse);
    });

    test('does not convert an API local date again', () {
      final localStart = DateTime.parse('2026-07-22T19:14:00');
      final resolved = resolveCustomerPickupStartTime(
        regularOrder(pickupTimeFrom: localStart),
      );

      expect(resolved, localStart);
    });

    test('allows the reported 11:37 pickup at 12:32 business time', () {
      final order = OrderModel.fromJson({
        'Id': 1,
        'Items': [
          {'IsUrgent': false},
        ],
        'PickupTimeFrom': '2026-07-30T11:37:00',
        'PickupTimeTo': '2026-07-30T13:35:00',
      });

      final result = validateCustomerPickupTime(
        order,
        isArabic: true,
        // 09:32 UTC is 12:32 on the UTC+3 business clock.
        currentTime: DateTime.utc(2026, 7, 30, 9, 32),
      );

      expect(result.isAllowed, isTrue);
      expect(result.allowedFrom, DateTime(2026, 7, 30, 11, 37));
    });

    test('handles an invalid API date safely', () {
      final order = OrderModel.fromJson({
        'Id': 1,
        'Items': [
          {'IsUrgent': false},
        ],
        'RegularPickupTimeFrom': 'not-a-date',
      });

      final result = validateCustomerPickupTime(
        order,
        isArabic: false,
        currentTime: DateTime(2026, 7, 22, 19, 17),
      );

      expect(result.isAllowed, isFalse);
      expect(
        result.message,
        'The pickup time is unavailable. Please refresh the order details.',
      );
    });
  });

  group('resolveCustomerPickupStartTime', () {
    test('uses PickupTimeFrom before group-specific pickup fields', () {
      final pickupStart = DateTime(2026, 7, 30, 11, 37);
      final order = OrderModel(
        items: [OrderItems(isUrgent: false)],
        pickupTimeFrom: pickupStart,
        regularPickupTimeFrom: DateTime(2026, 7, 31, 11, 37),
      );

      expect(resolveCustomerPickupStartTime(order), pickupStart);
    });

    test('selects the urgent pickup field for an urgent order', () {
      final urgentStart = DateTime(2026, 7, 22, 19, 14);
      final order = OrderModel(
        items: [OrderItems(isUrgent: true)],
        urgentPickupTimeFrom: urgentStart,
        regularPickupTimeFrom: DateTime(2026, 7, 22, 20),
      );

      expect(resolveCustomerPickupStartTime(order), urgentStart);
    });

    test('selects the regular pickup field for a regular order', () {
      final regularStart = DateTime(2026, 7, 22, 19, 14);
      final order = OrderModel(
        items: [OrderItems(isUrgent: false)],
        urgentPickupTimeFrom: DateTime(2026, 7, 22, 20),
        regularPickupTimeFrom: regularStart,
      );

      expect(resolveCustomerPickupStartTime(order), regularStart);
    });

    test('uses the later group start for a mixed order', () {
      final order = OrderModel(
        items: [OrderItems(isUrgent: true), OrderItems(isUrgent: false)],
        urgentPickupTimeFrom: DateTime(2026, 7, 22, 19, 14),
        regularPickupTimeFrom: DateTime(2026, 7, 22, 19, 30),
      );

      expect(
        resolveCustomerPickupStartTime(order),
        DateTime(2026, 7, 22, 19, 30),
      );
    });
  });
}
