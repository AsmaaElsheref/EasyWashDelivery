import 'package:app/core/utils/widgets/status_section.dart';
import 'package:flutter/material.dart';

import 'order_section.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({super.key, required this.onViewAllActiveOrders});

  final VoidCallback onViewAllActiveOrders;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          StatsSection(),
          SizedBox(height: 16),
          OrdersSection(onViewAllActiveOrders: onViewAllActiveOrders),
        ],
      ),
    );
  }
}
