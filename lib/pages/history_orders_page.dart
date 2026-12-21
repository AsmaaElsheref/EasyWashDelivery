import 'package:app/features/delivery_process/presentation/manager/completed_deliveries_cubit/completed_deliveries_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/running_deliveries_cubit/running_deliveries_cubit.dart';
import 'package:app/pages/running_order_page.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/utils/widgets/empty_order_view.dart';
import '../features/delivery_process/data/models/delivery_process_model.dart';
import '../features/delivery_process/presentation/manager/completed_deliveries_cubit/completed_deliveries_state.dart';
import '../features/delivery_process/presentation/manager/running_deliveries_cubit/running_deliveries_state.dart';
import '../features/delivery_process/presentation/views/widgets/order_page_tracking_for_order.dart';
import '../features/product_orders/presentation/widgets/product_orders_history_list.dart';
import 'order_list.dart';

class HistoryOrderPage extends StatefulWidget {
  const HistoryOrderPage({super.key});

  @override
  State<HistoryOrderPage> createState() => HistoryOrderPageState();
}

class HistoryOrderPageState extends State<HistoryOrderPage> with SingleTickerProviderStateMixin {
  //  late TabController _tabController;
  /*final runningOrders = List.generate(4, (i) => {
    'id': '#10${i + 1}',
    'title': 'طلب غسيل سريع',
    'status': 'قيد التنفيذ',
    'price': '${45 + i * 5} ر.س',
  });

  final historyOrders = List.generate(6, (i) => {
    'id': '#20${i + 1}',
    'title': 'طلب مكتمل',
    'status': 'تم التسليم'.tr(),
    'price': '${30 + i * 8} ر.س',
  });*/
  List<DeliveryProcessModel>runningOrders=[];
  List<DeliveryProcessModel>historyOrders=[];
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<GetAllDeliveredForDeliveryProcessCubit>()
          .getAllDeliveredForDeliveryProcess();
    });
  }
  /* @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit>()
          .getAllRunningDeliveryForDeliveryProcessForCurrentUser();

      context
          .read<GetAllDeliveredForDeliveryProcessCubit>()
          .getAllDeliveredForDeliveryProcess();
    });
  }*/
  /*@override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    context.read<GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit>().getAllRunningDeliveryForDeliveryProcessForCurrentUser();
    context.read<GetAllDeliveredForDeliveryProcessCubit>().getAllDeliveredForDeliveryProcess();
  }*/
  /*@override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }*/
  @override
  Widget build(BuildContext context) {
    // تابان: سجل طلبات غسيل الملابس + سجل طلبات المنتجات التي سلّمها المندوب.
    return DefaultTabController(
      length: 2,
      child: ColoredBox(
        color: const Color(0xffF7F9FC),
        child: Column(
          children: [
            Material(
              color: Colors.white,
              child: TabBar(
                labelColor: const Color(0xFF0274C6),
                unselectedLabelColor: Colors.grey.shade600,
                indicatorColor: const Color(0xFF0274C6),
                tabs: [
                  Tab(text: 'غسيل الملابس'.tr()),
                  Tab(text: 'المنتجات'.tr()),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildLaundryHistory(context),
                  const ProductOrdersHistoryList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLaundryHistory(BuildContext context) {
    return BlocBuilder<
        GetAllDeliveredForDeliveryProcessCubit,
        GetAllDeliveredForDeliveryProcessState>(
      builder: (context, state) {
        if (state is GetAllDeliveredForDeliveryProcessLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is GetAllDeliveredForDeliveryProcessSuccess) {
          if (state.deliveredForDeliveryProcessList.isEmpty) {
            return EmptyOrdersView(
              message: "لا يوجد طلبات سابقة".tr(),
            );
          }

          return OrdersList(
            items: state.deliveredForDeliveryProcessList,
            running: false,
          );
        }

        return const Center(
          child: Icon(
            Icons.receipt_long,
            size: 70,
            color: Colors.grey,
          ),
        );
      },
    );
  }
  /*@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,

        /// ❌ احذف ده
        // title: Text("طلباتي".tr()),

        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xffEEF3F8),
              borderRadius: BorderRadius.circular(14),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: const Color(0xFF0274C6),
                borderRadius: BorderRadius.circular(14),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.black54,
              tabs: [
                Tab(text: "الطلبات الجارية".tr()),
                Tab(text: "السجل".tr()),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          BlocBuilder<GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit,
              GetAllRunningDeliveryForDeliveryProcessForCurrentUserState>(
            builder: (context, state) {
              if (state is GetAllRunningDeliveryForDeliveryProcessForCurrentUserLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is GetAllRunningDeliveryForDeliveryProcessForCurrentUserSuccess) {
                if (state.runningDeliveryForDeliveryProcessList.isEmpty) {
                  return  EmptyOrdersView(
                    message: "لا يوجد طلبات جارية".tr(),
                  );
                }

                return _OrdersList(
                  items: state.runningDeliveryForDeliveryProcessList,
                  running: true,
                );
              }

              return const Center(
                child: Icon(
                  Icons.receipt_long,
                  size: 70,
                  color: Colors.grey,
                ),
              );
            },
          ),
          BlocBuilder<GetAllDeliveredForDeliveryProcessCubit,
              GetAllDeliveredForDeliveryProcessState>(
            builder: (context, state) {
              if (state is GetAllDeliveredForDeliveryProcessLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is GetAllDeliveredForDeliveryProcessSuccess) {
                if (state.deliveredForDeliveryProcessList.isEmpty) {
                  return  EmptyOrdersView(
                    message:  "لا يوجد طلبات سابقة".tr(),
                  );
                }

                return _OrdersList(
                  items: state.deliveredForDeliveryProcessList,
                  running: false,
                );
              }

              return const Center(
                child: Icon(
                  Icons.receipt_long,
                  size: 70,
                  color: Colors.grey,
                ),
              );
            },
          ),
          //  _OrdersList(items: runningOrders, running: true),

        ],
      ),
    );
  }*/
}
/*class _OrdersList extends StatelessWidget {
  final List<DeliveryProcessModel> items;
  final bool running;

  const _OrdersList({
    required this.items,
    required this.running,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        /*final image = item.deliveryImages?.isNotEmpty == true
            ? item.deliveryImages!.first.imageUrl
            : 'https://via.placeholder.com/80';*/

        final orderId = item.orderId?.toString() ?? "0";

        final date = item.assignedAt ??
            item.pickedFromClientAt ??
            item.deliveredToClientAt;

        final statusText = _mapStatus(item.status);

        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x11000000),
                blurRadius: 10,
                offset: Offset(0, 5),
              )
            ],
          ),

          /// 🔥 UI EXACT SAME
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),

            leading: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0x110274C6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.local_shipping_outlined,
                color: Color(0xFF0274C6),
                size: 26,
              ),
            ),

            title: Row(
              children: [
                /// 📦 ORDER INFO
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Order #$orderId",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        date != null
                            ? date.toString().split('.')[0]
                            : "لا يوجد تاريخ".tr(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                /// 🚚 RIGHT SIDE (SAFE COLUMN)
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: item.status == 1
                            ? const Color(0x14274BC6)
                            : const Color(0x1427AE60),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        statusText,
                        style: TextStyle(
                          fontSize: 10,
                          color: item.status == 1
                              ? const Color(0xFF0274C6)
                              : const Color(0xFF27AE60),
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    SizedBox(
                      height: 28,
                      width: 80,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderTrackingPageForOrder(deliveryProcessId: item.id!)));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0274C6),
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child:  Text(
                          "تتبع".tr(),
                          style: TextStyle(fontSize: 11),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          /*child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// 🖼️ IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  image ?? 'https://via.placeholder.com/80',
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 10),

              /// 📦 MIDDLE
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Order #$orderId",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      date != null
                          ? date.toString().split('.')[0]
                          : "No date",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              /// 🚚 RIGHT SIDE (FIXED SAFE)
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: item.status == 1
                            ? const Color(0x14274BC6)
                            : const Color(0x1427AE60),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        statusText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          color: item.status == 1
                              ? const Color(0xFF0274C6)
                              : const Color(0xFF27AE60),
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    /// 🔥 BUTTON SAFE (no overflow)
                    FittedBox(
                      child: SizedBox(
                        height: 30,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0274C6),
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            "تتبع",
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),*/
          /*child: Row(
            children: [
              /// 🖼️ IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  image ?? 'https://via.placeholder.com/80',
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 10),

              /// 📦 MIDDLE
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Order #$orderId",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      date != null
                          ? date.toString().split('.')[0]
                          : "No date",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              /// 🚚 RIGHT SIDE (UNCHANGED UI)
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: item.status == 1
                            ? const Color(0x14274BC6)
                            : const Color(0x1427AE60),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        statusText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          color: item.status == 1
                              ? const Color(0xFF0274C6)
                              : const Color(0xFF27AE60),
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    SizedBox(
                      width: double.infinity,
                      height: 30,
                      child: ElevatedButton(
                        onPressed: () {
                          // 👉 Track order
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0274C6),
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const FittedBox(
                          child: Text(
                            "تتبع الطلب",
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),*/
        );
      },
    );
  }

  /// 🔥 status mapping
  String _mapStatus(int? status) {
    switch (status) {
      case 1:
        return "قيد التنفيذ".tr();
      case 2:
        return "في الطريق".tr();
      case 3:
        return "تم التسليم".tr();
      default:
        return "غير معروف".tr();
    }
  }
}*/
/*class _OrdersList extends StatelessWidget {
  final List<DeliveryProcessModel> items;
  // final List<Map<String, String>> items;
  final bool running;
  const _OrdersList({required this.items, required this.running});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x11000000),
                blurRadius: 10,
                offset: Offset(0, 5),
              )
            ],
          ),

          child: Row(
            children: [
              /// 🖼️ IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  item['image'] ?? 'https://via.placeholder.com/80',
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 10),

              /// 📦 MIDDLE
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Order #${item['id']}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['date'] ?? "2026-01-01",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              /// 🚚 RIGHT SIDE (FIXED SAFE STRUCTURE)
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    /// STATUS
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: item['status'] == 'قيد التنفيذ'
                            ? const Color(0x14274BC6)
                            : const Color(0x1427AE60),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item['status'] ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          color: item['status'] == 'قيد التنفيذ'
                              ? const Color(0xFF0274C6)
                              : const Color(0xFF27AE60),
                        ),
                      ),
                    ),

                    const SizedBox(height: 6),

                    /// TRACK BUTTON (FULL WIDTH SAFE)
                    SizedBox(
                      width: double.infinity,
                      height: 30,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0274C6),
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const FittedBox(
                          child: Text(
                            "تتبع الطلب",
                            style: TextStyle(fontSize: 11),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}*/
