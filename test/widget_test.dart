import 'package:app/core/utils/widgets/empty_order_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('empty orders show the message for the current order list', (
    tester,
  ) async {
    const running = 'لا يوجد طلبات جارية';
    const history = 'لا يوجد طلبات سابقة';

    Future<void> showEmptyOrders(String message) => tester.pumpWidget(
      MaterialApp(home: Scaffold(body: EmptyOrdersView(message: message))),
    );

    await showEmptyOrders(running);
    expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
    expect(find.text(running), findsOneWidget);

    await showEmptyOrders(history);
    expect(find.text(running), findsNothing);
    expect(find.text(history), findsOneWidget);
  });
}
