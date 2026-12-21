import 'package:app/core/errors/api_message.dart';
import 'package:app/features/chat/presentation/views/new_support_ticket_page.dart';
import 'package:app/features/notifications/data/models/delivery_notification_model.dart';
import 'package:app/features/product_orders/data/models/delivery_product_order_model.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'test_catalogs.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final catalogs = TestCatalogs();
  final arabic = RegExp(r'[\u0600-\u06ff]');

  test('translation keys and placeholders match and English has no Arabic', () {
    final ar = catalogs.read('ar');
    final en = catalogs.read('en');
    final fields = RegExp(r'\{\w+\}');
    Set<String> arguments(String value) =>
        fields.allMatches(value).map((m) => m[0]!).toSet();
    expect(en.keys.toSet(), ar.keys.toSet());
    for (final key in en.keys) {
      expect(en[key].trim(), isNotEmpty, reason: key);
      expect(arabic.hasMatch(en[key]), isFalse, reason: key);
      expect(arguments(en[key]), arguments(ar[key]), reason: key);
    }
  });

  test('products, notifications and errors prefer the requested language', () {
    const order = DeliveryProductOrderModel(
      items: [
        DeliveryProductOrderItemModel(
          productNameAr: 'صابون',
          productNameEn: 'Soap',
          quantity: 2,
        ),
        DeliveryProductOrderItemModel(productId: 7, quantity: 1),
      ],
    );
    expect(order.itemsSummaryFor('en'), '2 × Soap, 1 × Product #7');
    expect(order.itemsSummaryFor('ar'), '2 × صابون، 1 × منتج #7');
    final notification = DeliveryNotificationModel.fromJson({
      'Title': 'طلب جديد',
      'TitleEn': 'New order',
      'messageEn': 'Ready for pickup',
    }, languageCode: 'en');
    expect(notification.title, 'New order');
    expect(notification.message, 'Ready for pickup');
    final request = RequestOptions(headers: {'lang': 'en'});
    final error = DioException(
      requestOptions: request,
      response: Response(
        requestOptions: request,
        data: {
          'Message': 'لم يتم قبول الطلب',
          'MessageEn': 'Order not accepted',
        },
      ),
    );
    expect(apiErrorMessage(error), 'Order not accepted');
  });

  testWidgets('support form, validation, and dynamic labels in English', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('ar')],
        startLocale: const Locale('en'),
        fallbackLocale: const Locale('ar'),
        saveLocale: false,
        path: 'assets/translation',
        assetLoader: catalogs,
        child: Builder(
          builder:
              (context) => MaterialApp(
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                home: const NewSupportTicketPage(),
              ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('New support ticket'), findsOneWidget);
    expect(find.text('Payment issue'), findsOneWidget);
    await tester.tap(find.text('Submit ticket'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a subject.'), findsOneWidget);
    expect(find.textContaining(arabic), findsNothing);
    expect(
      'otpSent'.tr(namedArgs: {'count': '6', 'phone': '1234'}),
      'A 6-digit verification code was sent to 1234.',
    );
    expect('priceSar'.tr(namedArgs: {'price': '2.00'}), 'SAR 2.00');
  });
}
