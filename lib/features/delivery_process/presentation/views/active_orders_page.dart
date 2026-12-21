import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/widgets/order_section.dart';

class ActiveOrdersPage extends StatelessWidget {
  const ActiveOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('الطلبات النشطة'.tr())),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: OrdersSection(showHeader: false),
      ),
    );
  }
}
