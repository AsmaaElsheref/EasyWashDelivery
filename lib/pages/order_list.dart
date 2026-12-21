import 'package:app/pages/historyOrderDetails/history_order_details.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/delivery_process/data/models/delivery_process_model.dart';
import '../features/delivery_process/domain/representative_order_flow_policy.dart';
import '../features/delivery_process/presentation/policies/order_display_policy.dart';
import '../features/delivery_process/presentation/views/widgets/order_page_tracking_for_order.dart';
import '../features/profile/domain/representative_display_policy.dart';
import '../features/profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../features/profile/persentation/manager/get_current_user_cubit/get_current_user_state.dart';

class OrdersList extends StatelessWidget {
  final List<DeliveryProcessModel> items;
  final bool running;

  const OrdersList({super.key, required this.items, required this.running});

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';
    final currentUserState = context.watch<GetCurrentUserCubit>().state;
    final representative =
        currentUserState is GetCurrentUserSuccess
            ? currentUserState.representative
            : null;
    final canSeeDeliveryFee =
        representative != null &&
        RepresentativePricingPolicy.canSeeDeliveryFee(representative);

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        /*final image = item.deliveryImages?.isNotEmpty == true
            ? item.deliveryImages!.first.imageUrl
            : 'https://via.placeholder.com/80';*/
        final orderNo = item.orderNo?.toString() ?? "0";
        final date =
            item.assignedAt ??
            item.pickedFromClientAt ??
            item.deliveredToClientAt;
        final displayStatus = resolveOrderDisplayStatus(
          trackingStatus: item.order?.trackingStatus,
          orderCancelled: item.order?.isCancelled == true,
          deliveryProcessCancelled: item.isCancelled == true,
          deliveryConfirmed:
              item.order?.trackingStatus == null &&
              item.deliveredToClientAt != null,
          deliveryProcessStatus:
              item.order?.trackingStatus == null ? item.status : null,
        );
        final completedAtLaundry =
            RepresentativeOrderFlowPolicy.endsAtLaundry(
              item.order?.receiptAndDeliveryMethods,
            ) &&
            RepresentativeOrderFlowPolicy.isRepresentativeTaskCompleted(
              method: item.order?.receiptAndDeliveryMethods,
              trackingStatus: item.order?.trackingStatus,
            );
        final statusText =
            completedAtLaundry
                ? (isArabic ? 'تم التسليم للمغسلة' : 'Delivered to laundry')
                : orderDisplayStatusLabel(displayStatus, isArabic: isArabic);
        final representativeName = representativeNameForLocale(
          nameAr: item.representativeNameAr,
          nameEn: item.representativeNameEn,
          isArabic: isArabic,
        );
        final storedDistance = formatStoredDistance(
          item.distanceKm,
          isArabic: isArabic,
        );
        final statusColor =
            displayStatus == OrderDisplayStatus.cancelled
                ? Colors.red
                : completedAtLaundry ||
                    displayStatus == OrderDisplayStatus.deliveredToCustomer
                ? const Color(0xFF27AE60)
                : const Color(0xFF0274C6);

        /*final statusText = _mapStatus(
          method: item.method,
          status: item.status,
          trackingStatus: item.trackingStatus,
        );*/
        return running == false
            ? GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (_) => HistoryOrderDetails(deliveryProcessModel: item),
                  ),
                );
              },
              child: Container(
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
                    ),
                  ],
                ),

                /// 🔥 UI EXACT SAME
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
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
                              isArabic ? " الطلب $orderNo#" : "Order #$orderNo",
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
                            if (representativeName != null)
                              Text(
                                representativeName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.blueGrey,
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
                              color: statusColor.withAlpha(20),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              statusText,
                              style: TextStyle(
                                fontSize: 10,
                                color: statusColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  subtitle:
                      storedDistance == null
                          ? null
                          : Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: _OrderMetricRow(
                              icon: Icons.route_outlined,
                              label: isArabic ? 'المسافة' : 'Distance',
                              value: storedDistance,
                            ),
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
              ),
            )
            : GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => OrderTrackingPageForOrder(
                          deliveryProcessId: item.id!,
                        ),
                  ),
                );
              },
              /*onTap: (){

          },*/
              child: Container(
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
                    ),
                  ],
                ),

                /// 🔥 UI EXACT SAME
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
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
                              isArabic ? " الطلب $orderNo#" : "Order #$orderNo",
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
                            if (representativeName != null)
                              Text(
                                representativeName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.blueGrey,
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
                              color: statusColor.withAlpha(20),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              statusText,
                              style: TextStyle(
                                fontSize: 10,
                                color: statusColor,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          /*if(item.status!=3)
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
                        ),*/
                        ],
                      ),
                    ],
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Column(
                      children: [
                        if (storedDistance != null)
                          _OrderMetricRow(
                            icon: Icons.route_outlined,
                            label: isArabic ? 'المسافة' : 'Distance',
                            value: storedDistance,
                          ),
                        if (storedDistance != null && canSeeDeliveryFee)
                          const SizedBox(height: 8),
                        if (canSeeDeliveryFee)
                          _OrderMetricRow(
                            icon: Icons.payments_outlined,
                            label: isArabic ? 'قيمة التوصيل' : 'Delivery fee',
                            value:
                                isArabic
                                    ? 'ر.س ${(item.deliveryFees ?? 0).toStringAsFixed(2)}'
                                    : 'SAR ${(item.deliveryFees ?? 0).toStringAsFixed(2)}',
                            valueColor: const Color(0xFF0274C6),
                          ),
                      ],
                    ),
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
              ),
            );
        /*: yourContainer;
        (running==false)?  return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HistoryOrderDetails(order: item),
            ),
          ),
          child: Container(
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
                          color: item.status == 1 ? const Color(0x14274BC6) : const Color(0x1427AE60),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          statusText,
                          style: TextStyle(
                            fontSize: 10,
                            color: item.status == 1 ? const Color(0xFF0274C6) : const Color(0xFF27AE60),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      if(item.status!=3)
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
          ),
        );*/
      },
    );
  }
}

class _OrderMetricRow extends StatelessWidget {
  const _OrderMetricRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
