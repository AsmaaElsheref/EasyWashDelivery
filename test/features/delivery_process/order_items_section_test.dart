import 'package:app/features/delivery_process/presentation/views/widgets/order_items_section.dart';
import 'package:app/features/order/data/models/order_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget buildSubject({
    required List<OrderItems> items,
    required bool canSeeItemPrices,
  }) {
    return MaterialApp(
      locale: const Locale('en'),
      home: Scaffold(
        body: SingleChildScrollView(
          child: OrderItemsContent(
            items: items,
            canSeeItemPrices: canSeeItemPrices,
          ),
        ),
      ),
    );
  }

  OrderItems item({
    int id = 1,
    int branchId = 10,
    String? branch = 'Main branch',
    String pieceType = 'Blue Jacket',
    int quantity = 1,
    double? price = 350,
  }) {
    return OrderItems(
      id: id,
      branchId: branchId,
      branch: branch,
      pieceType: pieceType,
      service: 'Laundry Service',
      categoryName: 'Men',
      mainSection: 'Clothes',
      numberOfPieces: quantity,
      isUrgent: false,
      price: price,
    );
  }

  testWidgets('per-order representative sees items and item prices', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildSubject(items: [item()], canSeeItemPrices: true),
    );

    expect(find.text('Blue Jacket × 1'), findsOneWidget);
    expect(find.text('Laundry Service'), findsOneWidget);
    expect(find.text('Price: SAR 350'), findsOneWidget);
  });

  testWidgets('salaried representative sees items without any price row', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildSubject(items: [item()], canSeeItemPrices: false),
    );

    expect(find.text('Blue Jacket × 1'), findsOneWidget);
    expect(find.textContaining('Price:'), findsNothing);
    expect(find.textContaining('SAR'), findsNothing);
  });

  testWidgets('quantity two is displayed in one item card', (tester) async {
    await tester.pumpWidget(
      buildSubject(items: [item(quantity: 2)], canSeeItemPrices: true),
    );

    expect(find.text('Blue Jacket × 2'), findsOneWidget);
    expect(find.text('Price: SAR 350'), findsOneWidget);
  });

  testWidgets('multiple branches retain all items and apply pricing to each', (
    tester,
  ) async {
    await tester.pumpWidget(
      buildSubject(
        items: [
          item(id: 1, branchId: 10, branch: 'North branch'),
          item(
            id: 2,
            branchId: 20,
            branch: 'South branch',
            pieceType: 'White Shirt',
            price: 90,
          ),
          item(id: 3, branchId: 0, branch: null, pieceType: 'Trousers'),
        ],
        canSeeItemPrices: true,
      ),
    );

    expect(find.text('North branch'), findsWidgets);
    expect(find.text('South branch'), findsWidgets);
    expect(find.text('Other branch'), findsWidgets);
    expect(find.text('Blue Jacket × 1'), findsWidgets);
    expect(find.text('White Shirt × 1'), findsOneWidget);
    expect(find.text('Trousers × 1'), findsOneWidget);
    expect(find.textContaining('Price:'), findsNWidgets(3));
  });
}
