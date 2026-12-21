import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../core/utils/widgets/home_app_bar.dart';
import '../core/utils/widgets/home_body.dart';
import '../core/utils/widgets/home_bottom_nav_bar.dart';
import '../core/utils/widgets/home_drawer.dart';
import '../features/delivery_process/presentation/views/active_orders_page.dart';
import '../features/profile/persentation/pages/profile/profile_page.dart';
import 'earnings_page.dart';
import 'history_orders_page.dart';
import 'my_orders_tabs_page.dart';

/// Original Ui for HomePage
/*class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // استخدام factory method بدلاً من constructor مباشر
  List<Order> orders = [
    Order.sample(
      id: 'ORD-001',
      customerName: 'أحمد محمد',
      customerAddress: 'شارع الملك فهد، الرياض',
      pickupTime: '10:30 ص',
      status: 'معلقة',
      amount: 85.50,
      items: 3,
      type: 'استلام',
    ),
    Order.sample(
      id: 'ORD-002',
      customerName: 'سارة العتيبي',
      customerAddress: 'حي النخيل، جدة',
      pickupTime: '11:15 ص',
      status: 'قيد التوصيل',
      amount: 120.00,
      items: 5,
      type: 'توصيل',
    ),
    Order.sample(
      id: 'ORD-003',
      customerName: 'خالد الحربي',
      customerAddress: 'حي العليا، الرياض',
      pickupTime: '02:00 م',
      status: 'جاهزة',
      amount: 65.75,
      items: 2,
      type: 'استلام',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      HomeContent(orders: orders),
      const OrderTrackingPage(),
      const EarningsPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('الطلبات الجديدة'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // Notifications action
            },
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0274C6),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية'.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car),
            label: 'التتبع',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: 'الأرباح'.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'الملف',
          ),
        ],
      ),
    );
  }

    Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF0274C6),
                  const Color(0xFF55D0DF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Text(
                    'م',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0274C6),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'محمد علي',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'مندوب توصيل'.tr(),
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Color(0xFF0274C6)),
            title: Text('الرئيسية'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 0);
            },
          ),
          ListTile(
            leading: const Icon(Icons.directions_car, color: Color(0xFF0274C6)),
            title: Text('تتبع الطلبات'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 1);
            },
          ),
          ListTile(
            leading: const Icon(Icons.attach_money, color: Color(0xFF0274C6)),
            title: Text('الأرباح'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 2);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Color(0xFF0274C6)),
            title: Text('الملف الشخصي'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 3);
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Color(0xFF0274C6)),
            title: Text('الإعدادات'.tr()),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsPage(),
                ),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text('تسجيل الخروج'.tr(), style: TextStyle(color: Colors.red)),
            onTap: () {
              // Logout action
            },
          ),
        ],
      ),
    );
    }
}

class HomeContent extends StatelessWidget {
  final List<Order> orders;

  const HomeContent({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    final statistics = Statistics.sample();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Cards
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  title: 'إجمالي الطلبات'.tr(),
                  value: '${statistics.totalOrders}',
                  icon: Icons.shopping_bag,
                  color: const Color(0xFF0274C6),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  title: 'الأرباح اليوم'.tr(),
                  value: 'ر.س ${statistics.todayEarnings.toStringAsFixed(2)}',
                  icon: Icons.attach_money,
                  color: const Color(0xFF55D0DF),

                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  title: 'التقييم'.tr(),
                  value: '${statistics.rating}',
                  icon: Icons.star,
                  color: Colors.amber,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  title: 'ساعات العمل'.tr(),
                  value: '${statistics.workingHours}',
                  icon: Icons.timer,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Active Orders Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الطلبات النشطة',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'عرض الكل',
                  style: TextStyle(color: Color(0xFF0274C6)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Active Orders List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              return _buildOrderCard(context, orders[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, Order order) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order.id,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: order.getTypeColor().withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.type,
                    style: TextStyle(
                      color: order.getTypeColor(),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.person, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text(order.customerName),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(child: Text(order.customerAddress)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.timer, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text('${order.pickupTime} للوصول'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.attach_money, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text('ر.س ${order.amount.toStringAsFixed(2)}'),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: order.getStatusColor().withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order.status,
                    style: TextStyle(
                      color: order.getStatusColor(),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderDetailsPage(order: order),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF0274C6)),
                    ),
                    child: Text(
                      'عرض التفاصيل',
                      style: TextStyle(color: Color(0xFF0274C6)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OrderTrackingPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0274C6),
                    ),
                    child: Text('قبول الطلب'.tr()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}*/
/// HomePage After Refactor
class HomePage extends StatefulWidget {
  final int initialIndex;

  const HomePage({super.key, this.initialIndex = 0});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> _titles = [
    "الرئيسية",
    "طلباتي",
    "السجل",
    "الأرباح والإحصائيات",
    "الملف الشخصي",
  ];
  late int _selectedIndex;
  void changeTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openAllActiveOrders() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const ActiveOrdersPage()));
  }

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;

    final pages = [
      HomeBody(
        key: ValueKey('home_body_${locale.languageCode}'),
        onViewAllActiveOrders: _openAllActiveOrders,
      ),
      MyOrdersTabsPage(key: ValueKey('my_orders_tabs_${locale.languageCode}')),
      HistoryOrderPage(key: ValueKey('history_orders_${locale.languageCode}')),
      EarningsPage(key: ValueKey('earnings_${locale.languageCode}')),
      ProfilePage(key: ValueKey('profile_${locale.languageCode}')),
    ];

    return Scaffold(
      appBar: HomeAppBar(title: _titles[_selectedIndex]),
      drawer: const HomeDrawer(),
      body: KeyedSubtree(
        key: ValueKey('selected_page_${locale.languageCode}_$_selectedIndex'),
        child: pages[_selectedIndex],
      ),
      bottomNavigationBar: HomeBottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: changeTab,
      ),
    );
  }
}
/*class OrderCard extends StatelessWidget {
  final OrderModel order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(order.id.toString()),
            Text(order.user ?? ''),
          ],
        ),
      ),
    );
  }
}*/
/*class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  /// ✅ تحديد الوقت حسب الحالة

  // استخدام factory method بدلاً من constructor مباشر
  List<Order> orders = [
    Order.sample(
      id: 'ORD-001',
      customerName: 'أحمد محمد',
      customerAddress: 'شارع الملك فهد، الرياض',
      pickupTime: '10:30 ص',
      status: 'معلقة',
      amount: 85.50,
      items: 3,
      type: 'استلام',
    ),
    Order.sample(
      id: 'ORD-002',
      customerName: 'سارة العتيبي',
      customerAddress: 'حي النخيل، جدة',
      pickupTime: '11:15 ص',
      status: 'قيد التوصيل',
      amount: 120.00,
      items: 5,
      type: 'توصيل',
    ),
    Order.sample(
      id: 'ORD-003',
      customerName: 'خالد الحربي',
      customerAddress: 'حي العليا، الرياض',
      pickupTime: '02:00 م',
      status: 'جاهزة',
      amount: 65.75,
      items: 2,
      type: 'استلام',
    ),
  ];

  @override
  Widget build(BuildContext context) {

    final List<Widget> _pages = [
      HomeContent(),
      const OrderTrackingPage(),
      const EarningsPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('الطلبات الجديدة'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // Notifications action
            },
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0274C6),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية'.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car),
            label: 'التتبع',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: 'الأرباح'.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'الملف',
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF0274C6),
                  const Color(0xFF55D0DF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Text(
                    'م',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0274C6),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'محمد علي',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'مندوب توصيل',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Color(0xFF0274C6)),
            title: Text('الرئيسية'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 0);
            },
          ),
          ListTile(
            leading: const Icon(Icons.directions_car, color: Color(0xFF0274C6)),
            title: Text('تتبع الطلبات'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 1);
            },
          ),
          ListTile(
            leading: const Icon(Icons.attach_money, color: Color(0xFF0274C6)),
            title: Text('الأرباح'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 2);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Color(0xFF0274C6)),
            title: Text('الملف الشخصي'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 3);
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Color(0xFF0274C6)),
            title: Text('الإعدادات'.tr()),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsPage(),
                ),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text('تسجيل الخروج'.tr(), style: TextStyle(color: Colors.red)),
            onTap: () {
              // Logout action
            },
          ),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  //  final List<Order> orders;
  // , required this.orders}
  const HomeContent();

  @override
  Widget build(BuildContext context) {
    final statistics = Statistics.sample();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Cards
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  title: 'إجمالي الطلبات'.tr(),
                  value: '${statistics.totalOrders}',
                  icon: Icons.shopping_bag,
                  color: const Color(0xFF0274C6),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  title: 'الأرباح اليوم'.tr(),
                  value: 'ر.س ${statistics.todayEarnings.toStringAsFixed(2)}',
                  icon: Icons.attach_money,
                  color: const Color(0xFF55D0DF),

                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  title: 'التقييم'.tr(),
                  value: '${statistics.rating}',
                  icon: Icons.star,
                  color: Colors.amber,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  title: 'ساعات العمل'.tr(),
                  value: '${statistics.workingHours}',
                  icon: Icons.timer,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Active Orders Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الطلبات النشطة',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'عرض الكل',
                  style: TextStyle(color: Color(0xFF0274C6)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Active Orders List
          BlocBuilder<
              GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit,
              GetAllRunningDeliveryForDeliveryProcessForCurrentUserState>(
            builder: (context, state) {
              if (state is GetAllRunningDeliveryForDeliveryProcessForCurrentUserLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is GetAllRunningDeliveryForDeliveryProcessForCurrentUserFailure) {
                return Center(child: Text(state.errMessage));
              }

              if (state is GetAllRunningDeliveryForDeliveryProcessForCurrentUserSuccess) {
                final orders = state.runningDeliveryForDeliveryProcessList
                    .map((e) => e)
                    .toList();

                return Column(
                  children: [
                    HomeContent(),

                    const SizedBox(height: 16),

                    /// ✅ SAME UI (unchanged)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: orders.length,
                      itemBuilder: (context, index) {
                        return _buildOrderCard(context, orders[index]);
                      },
                    ),
                  ],
                );
              }

              return const SizedBox();
            },
          ),
          /* ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              return _buildOrderCard(context, orders[index]);
            },
          ),*/
        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, DeliveryProcessModel order) {
    String getTimeByStatus(DeliveryProcessModel order) {
      switch (order.status) {
        case 1:
          return order.pickedFromClientAt ?? "--";
        case 2:
          return order.pickedFromLaundryAt ?? "--";
        case 3:
          return order.deliveredToClientAt ?? "--";
        case 4:
          return order.deliveredToLaundryAt ?? "--";
        default:
          return "--";
      }
    }
    Color getTypeColorByStatus(int? status) {
      switch (status) {
        case 0:
          return Colors.grey;

        case 1:
          return const Color(0xFF0274C6);

        case 2:
          return const Color(0xFF55D0DF);

        case 3:
          return Colors.green;

        case 4:
          return Colors.orange;

        default:
          return Colors.grey;
      }
    }
    String getStatusName(int? status) {
      switch (status) {
        case 0:
          return "تم التعيين".tr();
        case 1:
          return "تم الاستلام من العميل".tr();
        case 2:
          return "تم الاستلام من المغسلة".tr();
        case 3:
          return "تم التسليم للعميل".tr();
        case 4:
          return "تم التسليم للمغسلة".tr();
        default:
          return "--";
      }
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order.id.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: getTypeColorByStatus(order.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    getStatusName(order.status),
                    style: TextStyle(
                      color: getTypeColorByStatus(order.status),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.person, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text(order.customerName),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(child: Text(order.customerAddress)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.timer, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text('${getTimeByStatus(order)} ${"للوصول".tr()}'),
                //  Text('${order.pickupTime} للوصول'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.attach_money, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text('${"ر.س".tr()} ${order.deliveryFees?.toStringAsFixed(2)}'),
                const Spacer(),

              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderDetailsPage(order: order),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF0274C6)),
                    ),
                    child: Text(
                      'عرض التفاصيل',
                      style: TextStyle(color: Color(0xFF0274C6)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OrderTrackingPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0274C6),
                    ),
                    child: Text('قبول الطلب'.tr()),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}*/
/// Last Update for HomePage
/*class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  OrderModel? _selectedOrder;
  int _selectedIndex = 0;
  /// ✅ تحديد الوقت حسب الحالة

  // استخدام factory method بدلاً من constructor مباشر
  List<Order> orders = [
    Order.sample(
      id: 'ORD-001',
      customerName: 'أحمد محمد',
      customerAddress: 'شارع الملك فهد، الرياض',
      pickupTime: '10:30 ص',
      status: 'معلقة',
      amount: 85.50,
      items: 3,
      type: 'استلام',
    ),
    Order.sample(
      id: 'ORD-002',
      customerName: 'سارة العتيبي',
      customerAddress: 'حي النخيل، جدة',
      pickupTime: '11:15 ص',
      status: 'قيد التوصيل',
      amount: 120.00,
      items: 5,
      type: 'توصيل',
    ),
    Order.sample(
      id: 'ORD-003',
      customerName: 'خالد الحربي',
      customerAddress: 'حي العليا، الرياض',
      pickupTime: '02:00 م',
      status: 'جاهزة',
      amount: 65.75,
      items: 2,
      type: 'استلام',
    ),
  ];
@override
  void initState() {
  context.read<GetAllOrderForRepresentiveForCurrentUserCubit>().getAllOrderForRepresentiveForCurrentUser();
    // TODO: implement initState
    super.initState();
  }
    @override
    Widget build(BuildContext context) {
    final locale = context.locale;
    final List<Widget> _pages = [
      HomeContent(key: ValueKey('home_${locale.languageCode}')),
      OrderTrackingPage(key: ValueKey('tracking_${locale.languageCode}')),
      EarningsPage(key: ValueKey('earnings_${locale.languageCode}')),
      ProfilePage(key: ValueKey('profile_${locale.languageCode}')),
    ];

    return BlocListener<GetAddressByIdCubit, GetAddressByIdState>(
        listener: (context, state) async {
          if (state is GetAddressByIdSuccess) {
            final address = state.addressByIDModel;

            final order = _selectedOrder;
            if (order == null) return;

            final currentPosition = await Geolocator.getCurrentPosition(
              desiredAccuracy: LocationAccuracy.high,
            );

            final distanceMeters = Geolocator.distanceBetween(
              currentPosition.latitude,
              currentPosition.longitude,
              address.latitude ?? 0,
              address.longitude ?? 0,
            );

            final distanceKm = distanceMeters / 1000;

            final model = DeliveryProcessModel(
              id: 0,
              orderId: order.id ?? 0,
              orderNo: order.orderNo ?? 0,
              representativeId: 0,
              representativeNameAr: '',
              representativeNameEn: '',
              status: order.trackingStatus,
              assignedAt: DateTime.now(),
              pickedFromClientAt: null,
              pickedFromLaundryAt: null,
              deliveredToClientAt: null,
              deliveredToLaundryAt: null,
              deliveryImages: [],
              receiptImages: [],
              name: order.user ?? '',
              address: address.residenceAddress ?? '',
              deliveryFees: order.deliveryFees ?? 0,
              distanceKm: distanceKm,
              clientReward: 0,
              branchFee: [],
            );

            context
                .read<InsertDeliveryProcessForCurrentUserCubit>()
                .insertDeliveryProcessForCurrentUser(
              deliveryProcessModel: model,
            );
          }
        },
      child: Scaffold(
        appBar: AppBar(
          title: Text('الطلبات الجديدة'.tr()),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications),
              onPressed: () {},
            ),
          ],
        ),
        drawer: _buildDrawer(),
        body: IndexedStack(
          key: ValueKey('home_stack_${locale.languageCode}'),
          index: _selectedIndex,
          children: _pages,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF0274C6),
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(icon: const Icon(Icons.home), label: 'الرئيسية'.tr()),
            BottomNavigationBarItem(icon: const Icon(Icons.directions_car), label: 'التتبع'.tr()),
            BottomNavigationBarItem(icon: const Icon(Icons.attach_money), label: 'الأرباح'.tr()),
            BottomNavigationBarItem(icon: const Icon(Icons.person), label: 'الملف'.tr()),
          ],
        ),
      ),
    );
    }
  /* @override
  Widget build(BuildContext context) {

    final List<Widget> _pages = [
      HomeContent(),
      const OrderTrackingPage(),
      const EarningsPage(),
      const ProfilePage(),
    ];
    BlocListener<GetAddressByIdCubit, GetAddressByIdState>(
      listener: (context, state) async {
        if (state is GetAddressByIdSuccess) {
          final address = state.addressByIDModel;

          final double lat = address.latitude ?? 0;
          final double lng = address.longitude ?? 0;

          debugPrint("Pickup Lat => $lat");
          debugPrint("Pickup Lng => $lng");

          /// ============================
          /// 1. current location
          /// ============================
          final currentPosition = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
          );

          /// ============================
          /// 2. calculate distance
          /// ============================
          final distanceMeters = Geolocator.distanceBetween(
            currentPosition.latitude,
            currentPosition.longitude,
            lat,
            lng,
          );

          final distanceKm = distanceMeters / 1000;

          debugPrint("Distance KM => $distanceKm");

          /// ============================
          /// 3. build model
          /// ============================
          final order = state.order; // لو استخدمت النسخة اللي فيها order
          // أو مرره بطريقة ثانية لو مش مضاف

          final model = DeliveryProcessModel(
            id: 0,
            orderId: order!.id ?? 0,
            orderNo: order.orderNo ?? 0,
            representativeId: 0,
            representativeNameAr: '',
            representativeNameEn: '',
            status: order.trackingStatus,
            assignedAt: DateTime.now(),
            pickedFromClientAt: null,
            pickedFromLaundryAt: null,
            deliveredToClientAt: null,
            deliveredToLaundryAt: null,
            deliveryImages: [],
            receiptImages: [],
            name: order.user ?? '',
            address: address.residenceAddress ?? '',
            deliveryFees: order.deliveryFees ?? 0,
            distanceKm: distanceKm,
            clientReward: 0,
            branchFee: [],
          );

          debugPrint("MODEL => ${model.toJson()}");

          /// ============================
          /// 4. send request
          /// ============================
          context
              .read<InsertDeliveryProcessForCurrentUserCubit>()
              .insertDeliveryProcessForCurrentUser(
            deliveryProcessModel: model,
          );
        }

        if (state is GetAddressByIdFailure) {
          Fluttertoast.showToast(msg: state.errMessage);
        }
      },
      child: Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: _pages,
        ),
      ),
    );
    return  BlocListener<GetAddressByIdCubit, GetAddressByIdState>(
      listener: (context, state) async {
        if (state is GetAddressByIdSuccess) {
          final address = state.addressByIDModel;

          final double lat = address.latitude ?? 0;
          final double lng = address.longitude ?? 0;

          debugPrint("Pickup Lat => $lat");
          debugPrint("Pickup Lng => $lng");

          /// ============================
          /// 1. current location
          /// ============================
          final currentPosition = await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
          );

          /// ============================
          /// 2. calculate distance
          /// ============================
          final distanceMeters = Geolocator.distanceBetween(
            currentPosition.latitude,
            currentPosition.longitude,
            lat,
            lng,
          );

          final distanceKm = distanceMeters / 1000;

          debugPrint("Distance KM => $distanceKm");

          /// ============================
          /// 3. build model
          /// ============================
          final order = state.order; // لو استخدمت النسخة اللي فيها order
          // أو مرره بطريقة ثانية لو مش مضاف

          final model = DeliveryProcessModel(
            id: 0,
            orderId: order!.id ?? 0,
            orderNo: order.orderNo ?? 0,
            representativeId: 0,
            representativeNameAr: '',
            representativeNameEn: '',
            status: order.trackingStatus,
            assignedAt: DateTime.now(),
            pickedFromClientAt: null,
            pickedFromLaundryAt: null,
            deliveredToClientAt: null,
            deliveredToLaundryAt: null,
            deliveryImages: [],
            receiptImages: [],
            name: order.user ?? '',
            address: address.residenceAddress ?? '',
            deliveryFees: order.deliveryFees ?? 0,
            distanceKm: distanceKm,
            clientReward: 0,
            branchFee: [],
          );

          debugPrint("MODEL => ${model.toJson()}");

          /// ============================
          /// 4. send request
          /// ============================
          context
              .read<InsertDeliveryProcessForCurrentUserCubit>()
              .insertDeliveryProcessForCurrentUser(
            deliveryProcessModel: model,
          );
        }

        if (state is GetAddressByIdFailure) {
          Fluttertoast.showToast(msg: state.errMessage);
        }
      },
      child: Scaffold(
      appBar: AppBar(
        title: Text('الطلبات الجديدة'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // Notifications action
            },
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0274C6),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية'.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car),
            label: 'التتبع',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: 'الأرباح'.tr(),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'الملف',
          ),
        ],
      ),
    ));
  }*/

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF0274C6),
                  const Color(0xFF55D0DF),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Text(
                    'م',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF0274C6),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'محمد علي',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'مندوب توصيل',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Color(0xFF0274C6)),
            title: Text('الرئيسية'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 0);
            },
          ),
          ListTile(
            leading: const Icon(Icons.directions_car, color: Color(0xFF0274C6)),
            title: Text('تتبع الطلبات'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 1);
            },
          ),
          ListTile(
            leading: const Icon(Icons.attach_money, color: Color(0xFF0274C6)),
            title: Text('الأرباح'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 2);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Color(0xFF0274C6)),
            title: Text('الملف الشخصي'.tr()),
            onTap: () {
              Navigator.pop(context);
              setState(() => _selectedIndex = 3);
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings, color: Color(0xFF0274C6)),
            title: Text('الإعدادات'.tr()),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsPage(),
                ),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text('تسجيل الخروج'.tr(), style: TextStyle(color: Colors.red)),
            onTap: () {
              // Logout action
            },
          ),
        ],
      ),
    );
  }
}
class LatLngData {
  final double lat;
  final double lng;

  LatLngData({
    required this.lat,
    required this.lng,
  });
}

LatLngData parseLatLng(String location) {
  debugPrint("Parsing Location => $location");

  /// remove brackets if exist
  location = location
      .replaceAll("(", "")
      .replaceAll(")", "")
      .replaceAll("[", "")
      .replaceAll("]", "");

  final parts = location.split(',');

  if (parts.length < 2) {
    throw Exception("Invalid location format: $location");
  }

  return LatLngData(
    lat: double.parse(parts[0].trim()),
    lng: double.parse(parts[1].trim()),
  );
}

Future<double> calculateDistanceFromPickupLocation(
    String pickupLocation,
    ) async {
  final currentPosition =
  await Geolocator.getCurrentPosition(
    desiredAccuracy: LocationAccuracy.high,
  );

  final pickup = parseLatLng(pickupLocation);

  final distanceMeters =
  Geolocator.distanceBetween(
    currentPosition.latitude,
    currentPosition.longitude,
    pickup.lat,
    pickup.lng,
  );

  return distanceMeters / 1000;
}
class HomeContent extends StatelessWidget {
  //  final List<Order> orders;
  // , required this.orders}
  const HomeContent();

  @override
  Widget build(BuildContext context) {
    final statistics = Statistics.sample();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Cards
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  title: 'إجمالي الطلبات'.tr(),
                  value: '${statistics.totalOrders}',
                  icon: Icons.shopping_bag,
                  color: const Color(0xFF0274C6),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  title: 'الأرباح اليوم'.tr(),
                  value: 'ر.س ${statistics.todayEarnings.toStringAsFixed(2)}',
                  icon: Icons.attach_money,
                  color: const Color(0xFF55D0DF),

                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  title: 'التقييم'.tr(),
                  value: '${statistics.rating}',
                  icon: Icons.star,
                  color: Colors.amber,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  title: 'ساعات العمل'.tr(),
                  value: '${statistics.workingHours}',
                  icon: Icons.timer,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Active Orders Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'الطلبات النشطة',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'عرض الكل',
                  style: TextStyle(color: Color(0xFF0274C6)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Active Orders List
          BlocBuilder<
              GetAllOrderForRepresentiveForCurrentUserCubit,
              GetAllOrderForRepresentiveForCurrentUserState>(
            builder: (context, state) {
              if (state is GetAllOrderForRepresentiveForCurrentUserLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is GetAllOrderForRepresentiveForCurrentUserFailure) {
                return Center(child: Text(state.errMessage));
              }

              if (state is GetAllOrderForRepresentiveForCurrentUserSuccess) {
                final orders = state.orderList;

                /// ✅ EMPTY STATE HERE
                if (orders.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(
                          Icons.inbox_outlined,
                          size: 80,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 12),
                        Text(
                          "لا توجد طلبات حالياً",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                /// ✅ LIST UI
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    return _buildOrderCard(context, orders[index]);
                  },
                );
              }

              return const SizedBox();
            },
          ),

        ],
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: color),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, OrderModel order) {
    String getTimeByStatus(OrderModel order) {
      switch (order.trackingStatus) {
        case 1:
          return "استلم مندوب التوصيل لدينا الشحنة من العميل".tr() ?? "--";
        case 2:
          return " الشحنة وصلت المغسلة".tr() ?? "--";
        case 3:
          return "تم الانجاز".tr() ?? "--";
        case 4:
          return "استلم مندوب التوصيل لدينا الشحنة من المغسلة".tr() ?? "--";
        case 5:
          return "الشحنة خرجت من المغسلة".tr() ?? "--";
        case 6:
          return "تم التسليم للعميل".tr() ?? "--";
        default:
          return "--";
      }
    }
    Color getTypeColorByStatus(int? status) {
      switch (status) {
        case 0:
          return Colors.grey;

        case 1:
          return const Color(0xFF0274C6);

        case 2:
          return const Color(0xFF55D0DF);

        case 3:
          return Colors.green;

        case 4:
          return Colors.orange;

        default:
          return Colors.grey;
      }
    }
    String getStatusName(int? status) {
      switch (status) {
        case 0:
          return "تم التعيين".tr();
        case 1:
          return "تم الاستلام من العميل".tr();
        case 2:
          return "تم الاستلام من المغسلة".tr();
        case 3:
          return "تم التسليم للعميل".tr();
        case 4:
          return "تم التسليم للمغسلة".tr();
        default:
          return "--";
      }
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order.id.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: getTypeColorByStatus(order.orderStatus).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    getTimeByStatus(order),
                     // getStatusName(order.orderStatus),
                    style: TextStyle(
                      color: getTypeColorByStatus(order.orderStatus),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.person, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text(order.user??''),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(child: Text(order.deliveryLocation??'')),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.timer, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text('${getTimeByStatus(order)} ${"للوصول".tr()}'),
                //  Text('${order.pickupTime} للوصول'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.attach_money, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text('${"ر.س".tr()} ${order.deliveryFees?.toStringAsFixed(2)}'),
                const Spacer(),
                /*Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: getTypeColorByStatus(order.orderStatus).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                     getTimeByStatus(order),
                  //  order.status,
                    style: TextStyle(
                      color: getTypeColorByStatus(order.orderStatus),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),*/
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      /*Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderDetailsPage(order: order),
                        ),
                      );*/
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF0274C6)),
                    ),
                    child: Text(
                      'عرض التفاصيل',
                      style: TextStyle(color: Color(0xFF0274C6)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<GetAddressByIdCubit>().getAddressById(
                        ID: order.pickupLocationId ?? 0,
                      );
                      _selectedOrder = order; // نخزنها locally
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0274C6),
                    ),
                    child: Text("قبول الطلب".tr()),
                  ),
                )

              ],
            ),
          ],
        ),
      ),
    );
  }
}*/
/*   BlocBuilder<
              GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit,
              GetAllRunningDeliveryForDeliveryProcessForCurrentUserState>(
            builder: (context, state) {
              if (state is GetAllRunningDeliveryForDeliveryProcessForCurrentUserLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is GetAllRunningDeliveryForDeliveryProcessForCurrentUserFailure) {
                return Center(child: Text(state.errMessage));
              }

              if (state is GetAllRunningDeliveryForDeliveryProcessForCurrentUserSuccess) {
                final orders = state.runningDeliveryForDeliveryProcessList
                    .map((e) => e)
                    .toList();

                return Column(
                  children: [
                    //  HomeContent(),

                    const SizedBox(height: 16),

                    /// ✅ SAME UI (unchanged)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: orders.length,
                      itemBuilder: (context, index) {
                        return _buildOrderCard(context, orders[index]);
                      },
                    ),
                  ],
                );
              }

              return const SizedBox();
            },
          ),*/
/* ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              return _buildOrderCard(context, orders[index]);
            },
          ),*/
/*onPressed: () async {
                      try {
                        /// ✅ print raw pickupLocation first
                        debugPrint(
                          "pickupLocation => ${order.pickupLocation}",
                        );

                        /// ✅ calculate distance
                        final double distanceKm =
                        await calculateDistanceFromPickupLocation(
                          order.pickupLocation ?? "0,0",
                        );

                        debugPrint(
                          "Distance KM => ${distanceKm.toStringAsFixed(2)}",
                        );

                        final model = DeliveryProcessModel(
                          id: 0,
                          orderId: order.id ?? 0,
                          orderNo: order.orderNo ?? 0,
                          representativeId: 0,
                          representativeNameAr: '',
                          representativeNameEn: '',
                          status: order.trackingStatus,
                          assignedAt: DateTime.now(),
                          pickedFromClientAt: null,
                          pickedFromLaundryAt: null,
                          deliveredToClientAt: null,
                          deliveredToLaundryAt: null,
                          deliveryImages: [],
                          receiptImages: [],
                          name: order.user ?? '',
                          address: '',
                          deliveryFees: order.deliveryFees ?? 0,
                          distanceKm: distanceKm,
                          clientReward: 0,
                          branchFee: [],
                        );

                        debugPrint(model.toJson().toString());

                        context
                            .read<InsertDeliveryProcessForCurrentUserCubit>()
                            .insertDeliveryProcessForCurrentUser(
                          deliveryProcessModel: model,
                        );
                      } catch (e) {
                        debugPrint("Distance Error => $e");
                      }
                    },*/
/*Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      double distanceKm =
                      await calculateDistanceFromPickupLocation(
                        order.pickupLocation ?? "0,0",
                      );

                      final model = DeliveryProcessModel(
                        id: 0,
                        orderId: order.id ?? 0,
                        orderNo: order.orderNo ?? 0,

                        representativeId: 0,
                        representativeNameAr: '',
                        representativeNameEn: '',

                        status: order.trackingStatus,

                        assignedAt: DateTime.now(),
                        pickedFromClientAt: null,
                        pickedFromLaundryAt: null,
                        deliveredToClientAt: null,
                        deliveredToLaundryAt: null,

                        deliveryImages: [],
                        receiptImages: [],

                        name: order.user ?? '',
                        address: '',

                        deliveryFees: order.deliveryFees ?? 0,
                        distanceKm: distanceKm,
                        clientReward: 0,

                        branchFee: [],
                      );

                      /// ✅ PRINT MODEL
                      debugPrint("========= DELIVERY MODEL =========");
                      debugPrint(model.toJson().toString());
                      debugPrint("=================================");

                      context
                          .read<InsertDeliveryProcessForCurrentUserCubit>()
                          .insertDeliveryProcessForCurrentUser(
                        deliveryProcessModel: model,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0274C6),
                    ),
                    child: Text('قبول الطلب'.tr()),
                  ),
                ),*/
/*Expanded(
                  child: ElevatedButton(
                    onPressed: () async{
                      double distanceKm =
                          await calculateDistanceFromPickupLocation(
                        order.pickupLocation ?? "0,0",
                      );
                      /* Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OrderTrackingPage(),
                        ),
                      );*/
                      context.read<InsertDeliveryProcessForCurrentUserCubit>().insertDeliveryProcessForCurrentUser(deliveryProcessModel: DeliveryProcessModel(
                        id: 0,
                        orderId:order.id?? 0,
                        orderNo: order.orderNo ?? 0,

                        representativeId: 0,
                        representativeNameAr: '',
                        representativeNameEn: '',

                        /// الحالة الحالية
                        status: order.trackingStatus,

                        /// التواريخ
                        assignedAt: DateTime.now(),
                        pickedFromClientAt: null,
                        pickedFromLaundryAt: null,
                        deliveredToClientAt: null,
                        deliveredToLaundryAt:null,

                        /// الصور
                        deliveryImages:[],
                        receiptImages: [],

                        /// بيانات العميل
                        name: order.user ?? '',
                        address: '',

                        /// الرسوم
                        deliveryFees: order.deliveryFees ?? 0,
                        distanceKm: distanceKm,
                        clientReward: 0,

                        /// branch fee
                        branchFee: [],
                      ));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0274C6),
                    ),
                    child: Text('قبول الطلب'.tr()),
                  ),
                ),*/
