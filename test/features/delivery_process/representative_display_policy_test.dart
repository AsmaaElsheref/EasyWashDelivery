import 'package:app/features/delivery_process/presentation/policies/order_display_policy.dart';
import 'package:app/features/profile/data/models/delivery_representative_model.dart';
import 'package:app/features/profile/domain/representative_display_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('representative pricing', () {
    test('individual representative can see the delivery fee', () {
      const representative = DeliveryRepresentativeModel(
        isIndividual: true,
        isCompanyLogistics: false,
      );

      expect(
        RepresentativePricingPolicy.canSeeDeliveryFee(representative),
        isTrue,
      );
      expect(
        RepresentativePricingPolicy.canSeeItemPrices(representative),
        isTrue,
      );
      expect(
        RepresentativePricingPolicy.canSeeServicePrices(representative),
        isFalse,
      );
    });

    test('company logistics representative sees no pricing', () {
      const representative = DeliveryRepresentativeModel(
        isIndividual: false,
        isCompanyLogistics: true,
      );

      expect(
        RepresentativePricingPolicy.canSeeDeliveryFee(representative),
        isFalse,
      );
      expect(
        RepresentativePricingPolicy.canSeeItemPrices(representative),
        isFalse,
      );
      expect(
        RepresentativePricingPolicy.canSeeServicePrices(representative),
        isFalse,
      );
    });
  });

  group('representative names', () {
    test('selects Arabic name for Arabic locale', () {
      expect(
        representativeNameForLocale(
          nameAr: 'أحمد محمد',
          nameEn: 'Ahmed Mohamed',
          isArabic: true,
        ),
        'أحمد محمد',
      );
    });

    test('selects English name for English locale', () {
      expect(
        representativeNameForLocale(
          nameAr: 'أحمد محمد',
          nameEn: 'Ahmed Mohamed',
          isArabic: false,
        ),
        'Ahmed Mohamed',
      );
    });

    test('falls back to the available response name', () {
      expect(
        representativeNameForLocale(
          nameAr: 'أحمد محمد',
          nameEn: ' ',
          isArabic: false,
        ),
        'أحمد محمد',
      );
    });

    test('returns both entered names', () {
      expect(
        representativeDisplayNames(
          nameAr: 'أحمد محمد',
          nameEn: 'Ahmed Mohamed',
        ),
        ['أحمد محمد', 'Ahmed Mohamed'],
      );
    });

    test('returns Arabic only without duplication', () {
      expect(representativeDisplayNames(nameAr: ' أحمد محمد ', nameEn: ' '), [
        'أحمد محمد',
      ]);
    });

    test('returns English only', () {
      expect(
        representativeDisplayNames(nameAr: null, nameEn: 'Ahmed Mohamed'),
        ['Ahmed Mohamed'],
      );
    });

    test('returns no names for whitespace-only values', () {
      expect(representativeDisplayNames(nameAr: ' ', nameEn: '\n'), isEmpty);
    });
  });

  group('order status', () {
    test('tracking status 6 resolves to delivered', () {
      expect(
        resolveOrderDisplayStatus(trackingStatus: 6),
        OrderDisplayStatus.deliveredToCustomer,
      );
    });

    test('explicit cancellation has priority', () {
      expect(
        resolveOrderDisplayStatus(trackingStatus: 4, orderCancelled: true),
        OrderDisplayStatus.cancelled,
      );
    });

    test('confirmed delivery wins over contradictory cancellation data', () {
      expect(
        resolveOrderDisplayStatus(
          trackingStatus: 6,
          orderCancelled: true,
          deliveryProcessCancelled: true,
          deliveryConfirmed: true,
        ),
        OrderDisplayStatus.deliveredToCustomer,
      );
    });

    test('tracking status 4 remains an active delivery stage', () {
      expect(
        resolveOrderDisplayStatus(trackingStatus: 4),
        OrderDisplayStatus.receivedFromLaundry,
      );
    });

    test('unknown status does not default to cancelled', () {
      expect(
        resolveOrderDisplayStatus(trackingStatus: 999),
        OrderDisplayStatus.unknown,
      );
    });
  });

  group('payment methods', () {
    test('supported method has the correct label', () {
      expect(resolvePaymentMethodLabel(1, isArabic: false), 'Credit card');
    });

    test('unknown and null methods never default to cash', () {
      expect(resolvePaymentMethodLabel(null, isArabic: false), 'Not specified');
      expect(resolvePaymentMethodLabel(999, isArabic: false), 'Not specified');
      expect(
        resolvePaymentMethodLabel(999, isArabic: false).toLowerCase(),
        isNot(contains('cash')),
      );
    });
  });

  group('stored distance', () {
    test('kilometers are formatted once to one decimal place', () {
      expect(formatStoredDistance(12.897, isArabic: false), '12.9 km');
      expect(formatStoredDistance(12.897, isArabic: true), '12.9 كم');
    });

    test('invalid stored distances are hidden', () {
      expect(formatStoredDistance(null, isArabic: false), isNull);
      expect(formatStoredDistance(0, isArabic: false), isNull);
      expect(formatStoredDistance(double.nan, isArabic: false), isNull);
    });
  });
}
