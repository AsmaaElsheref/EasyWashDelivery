import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:flutter/material.dart';

import '../features/product_orders/presentation/views/product_orders_page.dart';
import 'running_order_page.dart';

/// شاشة «طلباتي» للمندوب — بها تبويبان:
/// «طلبات الغسيل» (الطلبات النشطة) و«المنتجات» (طلبات توصيل المنتجات).
class MyOrdersTabsPage extends StatelessWidget {
  const MyOrdersTabsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            color: theme.scaffoldBackgroundColor,
            child: TabBar(
              labelColor: theme.primaryColor,
              unselectedLabelColor: Colors.grey.shade600,
              indicatorColor: theme.primaryColor,
              tabs: [
                Tab(text: 'طلبات الغسيل'.tr()),
                Tab(text: 'المنتجات'.tr()),
              ],
            ),
          ),
          const Expanded(
            child: TabBarView(
              children: [
                RunningOrderPage(),
                ProductOrdersPage(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
