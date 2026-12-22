import 'package:app/features/delivery_process/presentation/views/widgets/active_orders_header.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/localization/test_catalogs.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('view all active orders button invokes navigation callback', (
    tester,
  ) async {
    var callbackInvocations = 0;

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('ar'), Locale('en')],
        path: 'assets/translation',
        assetLoader: TestCatalogs(),
        startLocale: const Locale('en'),
        fallbackLocale: const Locale('ar'),
        child: Builder(
          builder:
              (context) => MaterialApp(
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                home: Scaffold(
                  body: ActiveOrdersHeader(
                    onViewAllPressed: () => callbackInvocations++,
                  ),
                ),
              ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(find.text('Active Orders'), findsOneWidget);
    final viewAll = find.widgetWithText(TextButton, 'View all');
    expect(viewAll, findsOneWidget);
    expect(callbackInvocations, 0);
    await tester.tap(viewAll);
    await tester.pump();

    expect(callbackInvocations, 1);
  });
}
