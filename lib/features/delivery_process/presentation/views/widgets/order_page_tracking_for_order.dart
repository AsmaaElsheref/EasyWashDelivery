import 'package:app/features/delivery_process/presentation/views/widgets/tracking_bottom_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:app/features/delivery_process/presentation/views/widgets/tracking_map_section.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../manager/running_deliveries_cubit/running_deliveries_cubit.dart';
import '../../manager/delivery_details_cubit/delivery_details_cubit.dart';

/*const Color primaryColor = Color(0xFF0274C6);
const Color secondaryColor = Color(0xFF00A8FF);*/

class OrderTrackingPageForOrder extends StatefulWidget {
  final int deliveryProcessId;

  const OrderTrackingPageForOrder({super.key, required this.deliveryProcessId});

  @override
  State<OrderTrackingPageForOrder> createState() =>
      _OrderTrackingPageForOrderState();
}

class _OrderTrackingPageForOrderState extends State<OrderTrackingPageForOrder> {
  GetDeliveryProcessWithOrderDetailsByIdCubit? _detailsCubit;
  GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit? _runningCubit;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _detailsCubit ??=
        context.read<GetDeliveryProcessWithOrderDetailsByIdCubit>();
    _runningCubit ??=
        context
            .read<GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit>();
  }

  void _refreshOrderData() {
    if (!mounted) return;
    _detailsCubit?.getDeliveryProcessWithOrderDetailsById(
      ID: widget.deliveryProcessId,
    );
    _runningCubit?.getAllRunningDeliveryForDeliveryProcessForCurrentUser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          context.locale.languageCode == 'ar' ? 'تتبع الطلب' : 'Order Tracking',
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            tooltip: context.locale.languageCode == 'ar' ? 'تحديث' : 'Refresh',
            onPressed: _refreshOrderData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: widget.deliveryProcessId <= 0
          ? _buildUnavailableBody(context)
          : Stack(
        children: [
          /// ================= MAP =================
          Positioned.fill(
            child: TrackingMapSection(
              deliveryProcessId: widget.deliveryProcessId,
            ),
          ),

          /// ================= DRAGGABLE PANEL =================
          DraggableScrollableSheet(
            initialChildSize: 0.32,
            minChildSize: 0.22,
            maxChildSize: 0.85,
            builder: (context, scrollController) {
              return Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: Offset(0, -4),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    /// drag handle
                    const SizedBox(height: 10),

                    Container(
                      width: 45,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// content
                    Expanded(
                      child: SingleChildScrollView(
                        controller: scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: TrackingBottomPanel(
                          deliveryProcessId: widget.deliveryProcessId,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      /*body: Column(
        children: [
           Expanded(
            child: TrackingMapSection(deliveryProcessId: deliveryProcessId,),
          ),
          TrackingBottomPanel(deliveryProcessId: deliveryProcessId),
        ],
      ),*/
    );
  }

  /// بديل شاشة سوداء: يظهر لما رقم عملية التوصيل يكون غير صالح (0) —
  /// مثلاً بعد قبول الطلب قبل أن يكتمل إنشاء عملية التوصيل على السيرفر.
  Widget _buildUnavailableBody(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.local_shipping_outlined,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            Text(
              isArabic
                  ? 'لم يتم تحميل بيانات التتبع بعد'
                  : 'Tracking data is not available yet',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              isArabic
                  ? 'ارجع إلى قائمة الطلبات وافتح الطلب من «طلباتي» لمتابعة التتبع.'
                  : 'Go back to the orders list and open the order from "My Orders" to track it.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: Text(isArabic ? 'رجوع' : 'Back'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Original Ui for OrderTrackingPageForOrder
/*class OrderTrackingPageForOrder extends StatelessWidget {
 final int orderId;
  const OrderTrackingPageForOrder({super.key,required this.orderId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تتبع الطلب'),
      ),
      body: Column(
        children: [
          // Map Placeholder
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor.withOpacity(0.1), secondaryColor.withOpacity(0.1)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.map,
                      size: 100,
                      color: primaryColor.withOpacity(0.3),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'خريطة التتبع',
                      style: TextStyle(
                        fontSize: 20,
                        color: primaryColor.withOpacity(0.5),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text('سيتم ربط الخريطة مع API'),
                  ],
                ),
              ),
            ),
          ),
          // Order Info Panel
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'تتبع الطلب #ORD-002',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: secondaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'قيد التوصيل',
                        style: TextStyle(
                          color: secondaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Progress Bar
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text('المغسلة'),
                        Text('العميل'),
                        Text('التسليم'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Stack(
                      children: [
                        Container(
                          height: 6,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        Container(
                          height: 6,
                          width: MediaQuery.of(context).size.width * 0.5,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [primaryColor, secondaryColor],
                            ),
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildProgressDot(true),
                        _buildProgressDot(true),
                        _buildProgressDot(false),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // ETA and Distance
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildInfoBox('الوقت المتبقي', '15 دقيقة', Icons.timer),
                    _buildInfoBox('المسافة', '2.5 كم', Icons.directions_car),
                    _buildInfoBox('الوصول', '10:45 ص', Icons.schedule),
                  ],
                ),
                const SizedBox(height: 20),
                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.call),
                        label: const Text('اتصال'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: const BorderSide(color: primaryColor),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.done),
                        label: const Text('تم التسليم'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressDot(bool isActive) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: isActive ? primaryColor : Colors.grey,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white,
          width: 3,
        ),
      ),
    );
  }

  Widget _buildInfoBox(String title, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: primaryColor, size: 28),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}*/
