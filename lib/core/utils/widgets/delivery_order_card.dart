import 'dart:math';

import '../../../features/delivery_process/domain/representative_order_flow_policy.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';

import '../../../features/address/presentation/manager/get_address_by_id_cubit/get_address_by_id_cubit.dart';
import '../../../features/address/presentation/manager/get_address_by_id_cubit/get_address_by_id_state.dart';
import '../../../features/delivery_process/data/models/delivery_process_model.dart';
import '../../../features/delivery_process/data/models/order_for_representive_model.dart';
import '../../../features/delivery_process/data/models/order_model.dart';
import '../../../features/order/data/models/order_model.dart';
import '../../../features/profile/data/models/delivery_representative_model.dart';
import '../../../features/profile/domain/representative_display_policy.dart';
import '../../../features/profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../../../features/profile/persentation/manager/get_current_user_cubit/get_current_user_state.dart';

/// Updated DeliveryOrderCard
/*class DeliveryOrderCard extends StatefulWidget {
  final OrdersForRepresentativeModel order;
  final VoidCallback? onAccept;
  final VoidCallback? onDetails;

  const DeliveryOrderCard({
    super.key,
    required this.order,
    this.onAccept,
    this.onDetails,
  });

  @override
  State<DeliveryOrderCard> createState() => _DeliveryOrderCardState();
}
class _DeliveryOrderCardState extends State<DeliveryOrderCard> {
  double? currentLat;
  double? currentLng;

  double? pickupLat;
  double? pickupLng;

  String _etaText = "--";
  bool _isLocationReady = false;
  @override
  void initState() {
    super.initState();

    _getCurrentLocation();

    Future.microtask(() {
      context.read<GetAddressByIdCubit>().getAddressById(
        ID: widget.order.pickupLocationId!, // أو id الصحيح
      );
    });
  }
 /* @override
  void initState() {
    super.initState();
    _getCurrentLocation();


  }*/

  /// 📍 CURRENT LOCATION
  Future<void> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    var permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) return;

    final pos = await Geolocator.getCurrentPosition();

    currentLat = pos.latitude;
    currentLng = pos.longitude;

    _isLocationReady = true;

    _tryCalculateEta();
  }

  /// 📦 FROM BLOC
  void _onPickupLocationReady(double lat, double lng) {
    pickupLat = lat;
    pickupLng = lng;

    _tryCalculateEta();
  }

  /// 🔥 SAFE CALC
  void _tryCalculateEta() {
    if (currentLat == null ||
        currentLng == null ||
        pickupLat == null ||
        pickupLng == null) return;

    final eta = _getEtaTime(
      currentLat: currentLat!,
      currentLng: currentLng!,
      targetLat: pickupLat!,
      targetLng: pickupLng!,
    );

    setState(() {
      _etaText = eta;
    });
  }

  /// ⏱ ETA
  String _getEtaTime({
    required double currentLat,
    required double currentLng,
    required double targetLat,
    required double targetLng,
  }) {
    const R = 6371;

    final dLat = _deg2rad(targetLat - currentLat);
    final dLng = _deg2rad(targetLng - currentLng);

    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_deg2rad(currentLat)) *
            cos(_deg2rad(targetLat)) *
            sin(dLng / 2) *
            sin(dLng / 2);

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    final distance = R * c;

    const speed = 40.0;
    final minutes = ((distance / speed) * 60).round();

    if (minutes < 60) return "$minutes ${"دقيقة".tr()}";

    return "${minutes ~/ 60} ${"ساعة".tr()} ${"و".tr()} ${minutes % 60} ${"دقيقة".tr()}";
  }

  double _deg2rad(double deg) => deg * (pi / 180);

  @override
  Widget build(BuildContext context) {
    return BlocListener<GetAddressByIdCubit, GetAddressByIdState>(
      listener: (context, state) {
        if (state is GetAddressByIdSuccess) {
          final lat = state.addressByIDModel.latitude;
          final lng = state.addressByIDModel.longitude;

          if (lat != null && lng != null) {
            _onPickupLocationReady(lat, lng);
          }
        }
      },
      child: InkWell(
        onTap: widget.onDetails,
        child: Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// CUSTOMER
                Row(
                  children: [
                    const Icon(Icons.person, size: 20),
                    const SizedBox(width: 8),
                    Text(widget.order.user ?? ''),
                  ],
                ),

                const SizedBox(height: 8),

                /// ADDRESS
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 20),
                    const SizedBox(width: 8),
                    Expanded(child: Text(widget.order.deliveryLocation ?? '')),
                  ],
                ),

                const SizedBox(height: 8),

                /// ملاحظة العميل (ملاحظة سريعة اختارها من القائمة أو كتبها بنفسه)
                if ((widget.order.customerNote ?? '').trim().isNotEmpty) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.sticky_note_2_outlined,
                        size: 20,
                        color: Colors.orange,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          widget.order.customerNote!.trim(),
                          style: const TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],

                /// ETA
                Row(
                  children: [
                    const Icon(Icons.timer, size: 20),
                    const SizedBox(width: 8),
                    Text("$_etaText ${"للوصول".tr()}"),
                  ],
                ),

                const SizedBox(height: 16),

                /// ACTIONS
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: widget.onDetails,
                        child: Text("عرض التفاصيل".tr()),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: widget.onAccept,
                        child: Text("قبول الطلب".tr()),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}*/
/// Original Ui for Delivery Order Card
class DeliveryOrderCard extends StatelessWidget {
  final OrderModel order;
  final VoidCallback? onAccept;
  final VoidCallback? onDetails;

  const DeliveryOrderCard({
    super.key,
    required this.order,
    this.onAccept,
    this.onDetails,
  });
  double _calculateDistanceInKm(
    double lat1,
    double lng1,
    double lat2,
    double lng2,
  ) {
    const R = 6371; // Earth radius in km

    final dLat = (lat2 - lat1) * (3.141592653589793 / 180);
    final dLng = (lng2 - lng1) * (3.141592653589793 / 180);

    final a =
        (sin(dLat / 2) * sin(dLat / 2)) +
        cos(lat1 * (3.141592653589793 / 180)) *
            cos(lat2 * (3.141592653589793 / 180)) *
            (sin(dLng / 2) * sin(dLng / 2));

    final c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return R * c;
  }

  List<String> _getBranchNames() {
    return order.items
            ?.map((e) => e.branch ?? "--")
            .where((name) => name != "--")
            .toSet()
            .toList() ??
        [];
  }

  String _getRemainingTime() {
    DateTime? pickupTime = order.pickupTimeFrom;

    if (pickupTime == null) return "--";

    final now = DateTime.now();
    final diff = pickupTime.difference(now);

    // لو الوقت عدى (متأخر)
    if (diff.isNegative) {
      final late = now.difference(pickupTime);

      if (late.inMinutes < 60) {
        return '${"متأخر".tr()} ${late.inMinutes} ${"دقيقة".tr()}';
      } else if (late.inHours < 24) {
        return '${"متأخر".tr()} ${late.inHours} ${"ساعة".tr()}';
      } else {
        return '${"متأخر".tr()} ${late.inDays} ${"يوم".tr()}';
      }
    }

    // لو لسه جاي
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes} ${"دقيقة".tr()}';
    } else if (diff.inHours < 24) {
      final hours = diff.inHours;
      final minutes = diff.inMinutes % 60;
      return '$hours ${"ساعة".tr()} ${"و".tr()} $minutes ${"دقيقة".tr()}';
    } else {
      return '${diff.inDays} ${"يوم".tr()}';
    }
  }

  String _getOrderTypeName(BuildContext context) {
    final items = order.items ?? const [];
    final hasUrgent = items.any((item) => item.isUrgent == true);
    final hasRegular = items.any((item) => item.isUrgent != true);
    final isArabic = context.locale.languageCode == 'ar';

    if (hasUrgent && hasRegular) {
      return isArabic ? 'طلب عادي ومستعجل' : 'Regular and Urgent Order';
    }
    if (hasUrgent) return isArabic ? 'طلب مستعجل' : 'Urgent Order';
    return isArabic ? 'طلب عادي' : 'Regular Order';
  }

  Color _getColor() {
    switch (order.trackingStatus) {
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

  String _getTimeByStatus() {
    switch (order.trackingStatus) {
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

  bool get _canAccept => RepresentativeOrderFlowPolicy.canAcceptOrder(
    method: order.receiptAndDeliveryMethods,
    trackingStatus: order.trackingStatus,
    isCancelled: order.isCancelled == true,
  );

  Widget _buildAddressRow(String branchNames) {
    final isBranchLocation =
        order.receiptAndDeliveryMethods == 3 ||
        order.receiptAndDeliveryMethods == 4;
    final locationText =
        isBranchLocation
            ? (branchNames.isNotEmpty ? branchNames : "--")
            : (order.deliveryLocation ?? '');
    return Row(
      children: [
        const Icon(Icons.location_on, size: 20, color: Colors.grey),
        const SizedBox(width: 8),
        Expanded(child: Text(locationText)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final branchNames = _getBranchNames().join(" - ");
    // مندوب الراتب لا يرى تكلفة التوصيل.
    final representative = context.select<GetCurrentUserCubit,
        DeliveryRepresentativeModel?>(
      (cubit) => cubit.state is GetCurrentUserSuccess
          ? (cubit.state as GetCurrentUserSuccess).representative
          : null,
    );
    final canSeeDeliveryFee =
        RepresentativePricingPolicy.canSeeDeliveryFeeFor(representative);
    return InkWell(
      onTap: onDetails,
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // label يوضح أن هذا الطلب من نوع غسيل الملابس
                      // (يظهر بجواره طلبات المنتجات في «الطلبات النشطة»).
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0274C6).withValues(
                            alpha: 0.12,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'غسيل ملابس'.tr(),
                          style: TextStyle(
                            color: Color(0xFF0274C6),
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        order.orderNo.toString(),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getColor().withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _getOrderTypeName(context),
                      style: TextStyle(
                        color: _getColor(),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              /// CUSTOMER
              Row(
                children: [
                  const Icon(Icons.person, size: 20, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(order.user ?? ''),
                ],
              ),

              const SizedBox(height: 8),

              /// ADDRESS
              _buildAddressRow(branchNames),
              const SizedBox(height: 8),

              /// ملاحظة العميل (ملاحظة سريعة اختارها من القائمة أو كتبها بنفسه)
              if ((order.customerNote ?? '').trim().isNotEmpty) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.sticky_note_2_outlined,
                      size: 20,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        order.customerNote!.trim(),
                        style: const TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
              /*/// TIME
              Row(
                children: [
                  const Icon(Icons.timer, size: 20, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text('${_getTimeByStatus()} ${"للوصول".tr()}'),
                ],
              ),

              const SizedBox(height: 8),*/
              /// PRICE
              ///
              /// مندوب الراتب (AccountType = 0) لا تُعرض له تكلفة التوصيل.
              if (canSeeDeliveryFee)
                Row(
                  children: [
                    const Icon(
                      Icons.attach_money,
                      size: 20,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${"ر.س".tr()} ${order.deliveryFees?.toStringAsFixed(2)}',
                    ),
                  ],
                ),

              const SizedBox(height: 16),

              /// ACTIONS
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onDetails,
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Color(0xFF0274C6)),
                      ),
                      child: Text(
                        "عرض التفاصيل".tr(),
                        style: TextStyle(color: Color(0xFF0274C6)),
                      ),
                    ),
                  ),
                  if (_canAccept) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        onPressed:
                            onAccept == null
                                ? null
                                : () {
                                  if (!_canAccept) return;
                                  onAccept?.call();
                                },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0274C6),
                        ),
                        child: Text("قبول الطلب".tr()),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
