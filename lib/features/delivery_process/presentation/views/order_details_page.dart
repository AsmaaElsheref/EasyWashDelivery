import 'package:app/features/delivery_process/presentation/views/widgets/order_action_section.dart';
import 'package:app/features/delivery_process/presentation/views/widgets/order_summary_card.dart';
import 'package:app/features/order/presentation/manager/get_order_by_id_cubit/get_order_by_id_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

/// Original Ui for  OrderDetailsPage
/*class OrderDetailsPage extends StatelessWidget {
  final Order order;
  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الطلب'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Status Timeline
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'حالة الطلب',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildTimelineStep('تم استلام الطلب', true, Icons.check_circle),
                    _buildTimelineStep('في الطريق للعميل', true, Icons.directions_car),
                    _buildTimelineStep('تم استلام الملابس', false, Icons.local_laundry_service),
                    _buildTimelineStep('في المغسلة', false, Icons.cleaning_services),
                    _buildTimelineStep('جاهز للتسليم', false, Icons.done_all),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Customer Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'معلومات العميل',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow('الاسم', order.customerName),
                    _buildInfoRow('الهاتف', order.phone),
                    _buildInfoRow('العنوان', order.customerAddress),
                    _buildInfoRow('ملاحظات', order.notes ?? 'لا توجد ملاحظات'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Order Details
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'تفاصيل الطلب',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...order.orderItems.map((item) =>
                        _buildOrderItem(item.name, '${item.quantity} قطع', 'ر.س ${item.price}')),
                    const Divider(),
                    _buildOrderItem('المجموع', '', 'ر.س ${order.amount}'),
                    _buildOrderItem('رسوم التوصيل', '', 'ر.س 15'),
                    _buildOrderItem('الخصم', '', 'ر.س -10'),
                    _buildOrderItem(
                      'الإجمالي',
                      '',
                      'ر.س ${(order.amount + 15 - 10).toStringAsFixed(2)}',
                      isTotal: true,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Color(0xFF0274C6)),
                    ),
                    child: const Text(
                      'رفض الطلب',
                      style: TextStyle(color: Color(0xFF0274C6)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Accept order action
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: const Color(0xFF0274C6),
                    ),
                    child: const Text('قبول الطلب'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineStep(String title, bool isCompleted, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            color: isCompleted ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: isCompleted ? Colors.black : Colors.grey,
                fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          Icon(
            isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isCompleted ? Colors.green : Colors.grey,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF666666),
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(String name, String quantity, String price,
      {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 18 : 16,
            ),
          ),
          Text(quantity),
          Text(
            price,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 18 : 16,
              color: isTotal ? const Color(0xFF0274C6) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}*/
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../widgets/full_order_details_card.dart';
import '../../../order/data/models/order_model.dart';
import '../../../order/presentation/manager/get_order_by_id_cubit/get_order_by_id_cubit.dart';
import '../../../profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../../../profile/persentation/manager/get_current_user_cubit/get_current_user_state.dart';

class OrderDetailsPage extends StatefulWidget {
  final OrderModel order;

  const OrderDetailsPage({super.key, required this.order});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  @override
  void initState() {
    super.initState();
    context.read<GetOrderByIdCubit>().getOrderById(id: widget.order.id ?? 0);
    final currentUserCubit = context.read<GetCurrentUserCubit>();
    if (currentUserCubit.state is! GetCurrentUserSuccess &&
        currentUserCubit.state is! GetCurrentUserLoading) {
      currentUserCubit.getCurrentUser();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetOrderByIdCubit, GetOrderByIdState>(
      builder: (context, state) {
        if (state is GetOrderByIdLoading) {
          return Scaffold(
            appBar: AppBar(title: Text("تفاصيل الطلب".tr())),
            body: const Center(child: CircularProgressIndicator()),
          );
        } else if (state is GetOrderByIdFailure) {
          return Scaffold(
            appBar: AppBar(title: Text("تفاصيل الطلب".tr())),
            body: Center(child: Text(state.errMessage)),
          );
        } else if (state is GetOrderByIdSuccess) {
          final updatedOrder = state.orderByIDModel;
          return Scaffold(
            appBar: AppBar(title: Text("تفاصيل الطلب".tr())),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  FullOrderDetailsCard(order: updatedOrder),
                  const SizedBox(height: 16),
                  OrderSummaryCard(order: updatedOrder),
                  const SizedBox(height: 16),
                  OrderActionsSection(order: updatedOrder),
                ],
              ),
            ),
          );
        }
        return Scaffold(
          appBar: AppBar(title: Text("تفاصيل الطلب".tr())),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                FullOrderDetailsCard(order: widget.order),
                const SizedBox(height: 16),
                OrderSummaryCard(order: widget.order),
                const SizedBox(height: 16),
                OrderActionsSection(order: widget.order),
              ],
            ),
          ),
        );
      },
    );
  }
}

/*class OrderDetailsPage extends StatelessWidget {
  final Order order;
  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الطلب'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order Status Timeline
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'حالة الطلب',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildTimelineStep('تم استلام الطلب', true, Icons.check_circle),
                    _buildTimelineStep('في الطريق للعميل', true, Icons.directions_car),
                    _buildTimelineStep('تم استلام الملابس', false, Icons.local_laundry_service),
                    _buildTimelineStep('في المغسلة', false, Icons.cleaning_services),
                    _buildTimelineStep('جاهز للتسليم', false, Icons.done_all),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Customer Information
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'معلومات العميل',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildInfoRow('الاسم', order.customerName),
                    _buildInfoRow('الهاتف', order.phone),
                    _buildInfoRow('العنوان', order.customerAddress),
                    _buildInfoRow('ملاحظات', order.notes ?? 'لا توجد ملاحظات'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Order Details
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'تفاصيل الطلب',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...order.orderItems.map((item) =>
                        _buildOrderItem(item.name, '${item.quantity} قطع', 'ر.س ${item.price}')),
                    const Divider(),
                    _buildOrderItem('المجموع', '', 'ر.س ${order.amount}'),
                    _buildOrderItem('رسوم التوصيل', '', 'ر.س 15'),
                    _buildOrderItem('الخصم', '', 'ر.س -10'),
                    _buildOrderItem(
                      'الإجمالي',
                      '',
                      'ر.س ${(order.amount + 15 - 10).toStringAsFixed(2)}',
                      isTotal: true,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      side: const BorderSide(color: Color(0xFF0274C6)),
                    ),
                    child: const Text(
                      'رفض الطلب',
                      style: TextStyle(color: Color(0xFF0274C6)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      // Accept order action
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: const Color(0xFF0274C6),
                    ),
                    child: const Text('قبول الطلب'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineStep(String title, bool isCompleted, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(
            icon,
            color: isCompleted ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: isCompleted ? Colors.black : Colors.grey,
                fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          Icon(
            isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
            color: isCompleted ? Colors.green : Colors.grey,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF666666),
              ),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(String name, String quantity, String price,
      {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 18 : 16,
            ),
          ),
          Text(quantity),
          Text(
            price,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 18 : 16,
              color: isTotal ? const Color(0xFF0274C6) : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}*/
