import 'package:app/features/delivery_process/presentation/views/widgets/tracking_actions.dart';
import 'package:app/features/delivery_process/presentation/views/widgets/tracking_header.dart';
import 'package:app/features/delivery_process/presentation/views/widgets/tracking_info_row.dart';
import 'package:app/features/delivery_process/presentation/views/widgets/tracking_progress.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/order_details_dialog.dart';
import '../../../../branch/presentation/manager/get_branch_by_id_cubit/get_branch_by_id_cubit.dart';
import '../../../data/models/order_with_details_model.dart';
import '../../manager/delivery_details_cubit/delivery_details_cubit.dart';
import '../../manager/delivery_details_cubit/delivery_details_state.dart';
import '../../manager/tracking_cubit/tracking_cubit.dart';
import '../../manager/tracking_cubit/tracking_state.dart';
import 'package:easy_localization/easy_localization.dart';

int? calculateScheduledOrderDurationSeconds({
  DateTime? pickupTimeFrom,
  DateTime? pickupTimeTo,
  DateTime? deliveryTimeFrom,
  DateTime? deliveryTimeTo,
}) {
  final pickupTime = pickupTimeFrom ?? pickupTimeTo;
  var deliveryTime = deliveryTimeTo ?? deliveryTimeFrom;
  if (pickupTime == null || deliveryTime == null) return null;

  if (deliveryTime.isBefore(pickupTime) &&
      deliveryTime.year == pickupTime.year &&
      deliveryTime.month == pickupTime.month &&
      deliveryTime.day == pickupTime.day) {
    deliveryTime = deliveryTime.add(const Duration(days: 1));
  }

  final seconds = deliveryTime.difference(pickupTime).inSeconds;
  return seconds > 0 ? seconds : null;
}

/// ================= BOTTOM PANEL =================
class TrackingBottomPanel extends StatefulWidget {
  final int deliveryProcessId;

  const TrackingBottomPanel({super.key, required this.deliveryProcessId});

  @override
  State<TrackingBottomPanel> createState() => _TrackingBottomPanelState();
}

class _TrackingBottomPanelState extends State<TrackingBottomPanel> {
  DeliveryProcessWithOrderDetailsMODEL? orderDetailsMODEL;

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';
    final orderDetailsState =
        context.watch<GetDeliveryProcessWithOrderDetailsByIdCubit>().state;
    final currentOrderDetails =
        orderDetailsState is GetDeliveryProcessWithOrderDetailsByIdSuccess
            ? orderDetailsState.orderDetailsByDeliveryProcessIdModel
            : orderDetailsMODEL;

    return BlocListener<
      GetDeliveryProcessWithOrderDetailsByIdCubit,
      GetDeliveryProcessWithOrderDetailsByIdState
    >(
      listener: (context, state) {
        /// ✅ call API مرة واحدة بس لما الداتا توصل
        if (state is GetDeliveryProcessWithOrderDetailsByIdSuccess) {
          final branchId =
              state
                  .orderDetailsByDeliveryProcessIdModel
                  .branchFee
                  ?.first
                  .branchId;
          orderDetailsMODEL = state.orderDetailsByDeliveryProcessIdModel;
          if (branchId != null) {
            context.read<GetBranchByIdCubit>().getBranchById(ID: branchId);
          }
        }
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: .30),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
          ),
        ),
        child: BlocBuilder<TrackingCubit, TrackingState>(
          builder: (context, trackingState) {
            final order = currentOrderDetails?.order;
            final routeDistanceKm = trackingState.distanceKm;
            final apiDistanceKm = currentOrderDetails?.distanceKm ?? 0;
            final displayedDistanceKm =
                routeDistanceKm > 0 ? routeDistanceKm : apiDistanceKm;
            final scheduledDurationSeconds =
                calculateScheduledOrderDurationSeconds(
                  pickupTimeFrom: order?.pickupTimeFrom,
                  pickupTimeTo: order?.pickupTimeTo,
                  deliveryTimeFrom: order?.deliveryTimeFrom,
                  deliveryTimeTo: order?.deliveryTimeTo,
                );
            // الوقت المتبقي: نفضّل المدة الفعلية للمسار (Directions) لأنها
            // تعبّر عن الوقت الباقي للوصول، ومدة نافذة الطلب تبقى احتياطي فقط.
            final displayedRemainingSeconds =
                trackingState.routeDurationSeconds ?? scheduledDurationSeconds;
            /*if (orderDetailsMODEL?.order == null) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            final order = orderDetailsMODEL!.order!;*/
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// HEADER
                OrderHeader(orderNo: order?.orderNo ?? 0),
                const SizedBox(height: 16),

                /// ================= ORDER DETAILS =================
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    elevation: 3,
                    backgroundColor: const Color(0xff2563EB),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => const OrderDetailsDialog(),
                    );
                  },
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.receipt_long_rounded,
                      size: 18,
                      color: Colors.white,
                    ),
                  ),
                  label: Text(
                    "عرض تفاصيل الطلب".tr(),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                /*BlocBuilder<
                  GetDeliveryProcessWithOrderDetailsByIdCubit,
                  GetDeliveryProcessWithOrderDetailsByIdState
                >(
                  builder: (context, state) {
                    if (state
                        is! GetDeliveryProcessWithOrderDetailsByIdSuccess) {
                      return const SizedBox();
                    }

                    final model = state.orderDetailsByDeliveryProcessIdModel;
                    final order = model.order;

                    if (order == null) return const SizedBox();

                    final isUrgent = isUrgentOrder(order);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        _buildTimeRow(
                          icon: Icons.location_on,
                          title: "نوع الطلب".tr(),
                          time: receiptMethodText(
                            order.receiptAndDeliveryMethods,
                          ),
                        ),

                        /// 📍 locations
                        if (order.receiptAndDeliveryMethods == 3 &&
                            order.receiptAndDeliveryMethods != 2)
                          BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                            builder: (context, branchState) {
                              String branchName = "جاري التحميل...";
                              String branchLocation = "غير متاح";

                              if (branchState is GetBranchByIdSuccess) {
                                final branch = branchState.branchByIDModel;

                                branchName = branch.name ?? "غير محدد";

                                final lat = branch.latitude;
                                final lng = branch.longitude;

                                /// حفظها للاستخدام لاحقًا
                                if (lat != null && lng != null) {
                                  branchLatLng = LatLng(lat, lng);

                                  branchLocation =
                                      "${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}";
                                }
                              } else if (branchState is GetBranchByIdFailure) {
                                branchName = "خطأ";
                              }

                              return Column(
                                children: [
                                  _buildTimeRow(
                                    icon: Icons.store,
                                    title: "مكان الاستلام".tr(),
                                    time: branchName,
                                  ),

                                  _buildTimeRow(
                                    icon: Icons.my_location,
                                    title: "موقع المغسلة".tr(),
                                    time: branchLocation,
                                  ),
                                ],
                              );
                            },
                          )
                        else
                          _buildTimeRow(
                            icon: Icons.location_on,
                            title: "مكان الاستلام".tr(),
                            time: order.pickupLocation ?? "غير محدد",
                          ),
                        /* _buildTimeRow(
                          icon: Icons.location_on,
                          title: "مكان الاستلام".tr(),
                          time: order.pickupLocation ?? "غير محدد",
                        ),*/
                        /// 📍 locations
                        if (order.receiptAndDeliveryMethods == 2)
                          BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                            builder: (context, branchState) {
                              String branchName = "جاري التحميل...";
                              String branchLocation = "غير متاح";

                              if (branchState is GetBranchByIdSuccess) {
                                final branch = branchState.branchByIDModel;

                                branchName = branch.name ?? "غير محدد";

                                final lat = branch.latitude;
                                final lng = branch.longitude;

                                /// حفظها للاستخدام لاحقًا
                                if (lat != null && lng != null) {
                                  branchLatLng = LatLng(lat, lng);

                                  branchLocation =
                                      "${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}";
                                }
                              } else if (branchState is GetBranchByIdFailure) {
                                branchName = "خطأ";
                              }

                              return Column(
                                children: [
                                  _buildTimeRow(
                                    icon: Icons.store,
                                    title: "مكان التسليم".tr(),
                                    time: branchName,
                                  ),

                                  _buildTimeRow(
                                    icon: Icons.my_location,
                                    title: "موقع المغسلة".tr(),
                                    time: branchLocation,
                                  ),
                                ],
                              );
                            },
                          )
                        else
                          _buildTimeRow(
                            icon: Icons.location_on,
                            title: "مكان التسليم".tr(),
                            time: order.pickupLocation ?? "غير محدد",
                          ),
                        /*_buildTimeRow(
                          icon: Icons.location_on_outlined,
                          title: "مكان التسليم".tr(),
                          time: order.deliveryLocation ?? "غير محدد",
                        ),*/
                        /// 🏢 branch (laundry)
                        if (order.receiptAndDeliveryMethods != 2 &&
                            order.receiptAndDeliveryMethods != 3) ...[
                          // const SizedBox(height: 12),

                          /// 🏢 branch (laundry)
                          BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                            builder: (context, branchState) {
                              String branchName = "جاري التحميل...";
                              String branchLocation = "غير متاح";

                              if (branchState is GetBranchByIdSuccess) {
                                final branch = branchState.branchByIDModel;

                                branchName = branch.name ?? "غير محدد";

                                final lat = branch.latitude;
                                final lng = branch.longitude;

                                /// حفظها للاستخدام لاحقًا
                                if (lat != null && lng != null) {
                                  branchLatLng = LatLng(lat, lng);

                                  branchLocation =
                                      "${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}";
                                }
                              } else if (branchState is GetBranchByIdFailure) {
                                branchName = "خطأ";
                              }

                              return Column(
                                children: [
                                  _buildTimeRow(
                                    icon: Icons.store,
                                    title: "المغسلة".tr(),
                                    time: branchName,
                                  ),

                                  _buildTimeRow(
                                    icon: Icons.my_location,
                                    title: "موقع المغسلة".tr(),
                                    time: branchLocation,
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                        /*if (order.receiptAndDeliveryMethods == 3) BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                          builder: (context, branchState) {
                            String branchName = "جاري التحميل...";
                            String branchLocation = "غير متاح";

                            if (branchState is GetBranchByIdSuccess) {
                              final branch = branchState.branchByIDModel;

                              branchName = branch.name ?? "غير محدد";

                              final lat = branch.latitude;
                              final lng = branch.longitude;

                              /// حفظها للاستخدام لاحقًا (map / route)
                              if (lat != null && lng != null) {
                                branchLatLng = LatLng(lat, lng);

                                /// 👇 عرض كنص
                                branchLocation = "${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}";
                              }
                            } else if (branchState is GetBranchByIdFailure) {
                              branchName = "خطأ";
                            }

                            return Column(
                              children: [
                                _buildTimeRow(
                                  icon: Icons.store,
                                  title: "المغسلة".tr(),
                                  time: branchName,
                                ),

                                _buildTimeRow(
                                  icon: Icons.my_location,
                                  title: "موقع المغسلة".tr(),
                                  time: branchLocation,
                                ),
                              ],
                            );
                          },
                        ),*/
                        /*BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                          builder: (context, branchState) {
                            String branchName = "جاري التحميل...";

                            if (branchState is GetBranchByIdSuccess) {
                              branchName = branchState
                                  .branchByIDModel.name ??
                                  "غير محدد";
                              final lat = branchState.branchByIDModel.latitude;
                              final lng = branchState.branchByIDModel.longitude;
                              if (branchState.branchByIDModel.latitude != null &&branchState.branchByIDModel.longitude != null) {
                                branchLatLng = LatLng(branchState.branchByIDModel.latitude!, branchState.branchByIDModel.longitude!);
                              }
                              print("Lat: $lat, Lng: $lng");
                            } else if (branchState is GetBranchByIdFailure) {
                              branchName = "خطأ في تحميل الفرع";
                            }

                            return _buildTimeRow(
                              icon: Icons.store,
                              title: "المغسلة".tr(),
                              time: branchName,
                            );
                          },
                        ),*/
                        /// ⏱ times
                        _buildTimeRow(
                          icon: Icons.access_time,
                          title: "موعد الاستلام من العميل".tr(),
                          time: _formatRange(
                            order.pickupTimeFrom,
                            order.pickupTimeTo,
                          ),
                        ),
                        _buildTimeRow(
                          icon: Icons.access_time,
                          title: "موعد التسليم المستعجل".tr(),
                          time: _formatRange(
                            isUrgent
                                ? order.urgentPickupTimeFrom
                                : order.pickupTimeFrom,
                            isUrgent
                                ? order.urgentpickupTimeTo
                                : order.pickupTimeTo,
                          ),
                        ),
                        _buildTimeRow(
                          icon: Icons.local_shipping_outlined,
                          title: "موعد التسليم".tr(),
                          time: _formatRange(
                            order.deliveryTimeFrom,
                            order.deliveryTimeTo,
                          ),
                        ),

                        /* /// tracking steps
                        _buildTimeRow(
                          icon: Icons.person,
                          title: "استلام من العميل".tr(),
                          time: _format(model.pickedFromClientAt),
                        ),
                        _buildTimeRow(
                          icon: Icons.local_laundry_service,
                          title: "تسليم للمغسلة".tr(),
                          time: _format(model.deliveredToLaundryAt),
                        ),
                        _buildTimeRow(
                          icon: Icons.inventory,
                          title: "استلام من المغسلة".tr(),
                          time: _format(model.pickedFromLaundryAt),
                        ),
                        _buildTimeRow(
                          icon: Icons.local_shipping,
                          title: "تسليم للعميل".tr(),
                          time: _format(model.deliveredToClientAt),
                        ),*/
                      ],
                    );
                  },
                ),*/

                /// ================= PROGRESS =================
                if (currentOrderDetails?.order != null)
                  const TrackingProgressSection(),

                /*TrackingProgressSection(
                  method: orderDetailsMODEL!.order!.receiptAndDeliveryMethods!,
                  status: orderDetailsMODEL!.status,
                  trackingStatus: orderDetailsMODEL!.order!.trackingStatus,
                ),*/
                const SizedBox(height: 20),

                /// ================= INFO =================
                TrackingInfoRow(
                  isLoading:
                      trackingState.isLoadingRoute &&
                      scheduledDurationSeconds == null,
                  remainingTime: formatRemainingRouteTime(
                    displayedRemainingSeconds,
                    isArabic: isArabic,
                  ),
                  distance:
                      displayedDistanceKm <= 0
                          ? '--'
                          : isArabic
                          ? "${displayedDistanceKm.toStringAsFixed(1)} كم"
                          : "${displayedDistanceKm.toStringAsFixed(1)} km",
                  arrivalTime: formatRouteArrivalTime(
                    trackingState.estimatedArrivalAt,
                    context.locale.toString(),
                  ),
                ),

                const SizedBox(height: 20),

                /// ================= ACTIONS =================
                // , deliveryTimeFrom: "", deliveryTimeTo: null, pickTimeFrom: null, pickTimeTo: null,
                TrackingActions(deliveryProcessId: widget.deliveryProcessId),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Original Bottom Panel
/*class TrackingBottomPanel extends StatefulWidget {
  final int deliveryProcessId;

  const TrackingBottomPanel({
    super.key,
    required this.deliveryProcessId,
  });

  @override
  State<TrackingBottomPanel> createState() => _TrackingBottomPanelState();
}

class _TrackingBottomPanelState extends State<TrackingBottomPanel> {

  bool isUrgentOrder(OrderForDeliveryProcessModel order) {
    return order.items?.any((item) => item.isUrgent == true) ?? false;
  }
  String _format(DateTime? date) {
    if (date == null) return "لم يتم بعد".tr();

    return "${date.day}/${date.month} ${date.hour}:${date.minute}";
  }
  Widget _buildTimeRow({
    required IconData icon,
    required String title,
    required String time,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Text(
            time,
            style: const TextStyle(color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
  String _formatRange(DateTime? from, DateTime? to) {
    if (from == null && to == null) return "لم يتم تحديده".tr();

    String format(DateTime d) =>
        "${d.day}/${d.month} ${d.hour}:${d.minute.toString().padLeft(2, '0')}";

    if (from != null && to != null) {
      return "${format(from)} - ${format(to)}";
    } else if (from != null) {
      return format(from);
    } else {
      return format(to!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.30),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(22),
        ),
      ),
      child: BlocBuilder<TrackingCubit, TrackingState>(
        builder: (context, state) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              OrderHeader(orderId: widget.deliveryProcessId),

              const SizedBox(height: 16),
              BlocBuilder<GetDeliveryProcessWithOrderDetailsByIdCubit,
                  GetDeliveryProcessWithOrderDetailsByIdState>(
                builder: (context, state) {
                  if (state is! GetDeliveryProcessWithOrderDetailsByIdSuccess) {
                    return const SizedBox();
                  }

                  final model = state.orderDetailsByDeliveryProcessIdModel;
                  final order = model.order;
                  final branchId = model.branchFee?.first.branchId;
                  if (branchId != null) {
                    context.read<GetBranchByIdCubit>().getBranchById(ID: branchId);
                  }
                  print('deliveryProcessId :${widget.deliveryProcessId}');
                    print('pickUpTimeFrom${order?.pickupTimeFrom}');
                  print('pickupTimeTo${order?.pickupTimeTo}');
                 //  print(order?.pickupTimeTo);
                  /*print(order?.deliveryTimeFrom);
                  print(order?.deliveryTimeTo);*/
                  print('deliveryTimeFrom${order?.pickupTimeFrom}');
                  print('deliveryTimeTo${order?.pickupTimeTo}');
                  if (order == null) {
                    return const SizedBox();
                  }
                  final isUrgent = isUrgentOrder(order); // 👈 الحل هنا
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),

                      /// 📍 locations
                      _buildTimeRow(
                        icon: Icons.location_on,
                        title: "مكان الاستلام".tr(),
                        time: order.pickupLocation ?? "غير محدد",
                      ),
                      _buildTimeRow(
                        icon: Icons.location_on_outlined,
                        title: "مكان التسليم".tr(),
                        time:order.deliveryLocation ?? "غير محدد",
                      ),
                      /// 🏢 branch name
                      BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                        builder: (context, branchState) {

                          if (branchState is GetBranchByIdSuccess) {
                            String branchName = branchState.branchByIDModel.name ?? "غير محدد";
                          }

                          return _buildTimeRow(
                            icon: Icons.store,
                            title: "الفرع".tr(),
                            time: branchName,
                          );
                        },
                      ),
                      /* _buildTimeRow(
                        icon: Icons.location_on_outlined,
                        title: "مكان التسليم".tr(),
                        time:order.deliveryLocation ?? "غير محدد",
                      ),*/
                      const SizedBox(height: 8),

                      /// ⏱ times
                      _buildTimeRow(
                        icon: Icons.access_time,
                        title: "موعد الاستلام".tr(),
                        time: _formatRange(
                          isUrgent ? order.urgentPickupTimeFrom : order.pickupTimeFrom,
                          isUrgent ? order.urgentpickupTimeTo : order.pickupTimeTo,
                        ),
                      ),

                      _buildTimeRow(
                        icon: Icons.local_shipping_outlined,
                        title: "موعد التسليم".tr(),
                        time: _formatRange(
                          order.deliveryTimeFrom,
                          order.deliveryTimeTo,
                        ),
                      ),

                      /// tracking steps
                      _buildTimeRow(
                        icon: Icons.person,
                        title: "استلام من العميل".tr(),
                        time: _format(model.pickedFromClientAt),
                      ),

                      _buildTimeRow(
                        icon: Icons.local_laundry_service,
                        title: "تسليم للمغسلة".tr(),
                        time: _format(model.deliveredToLaundryAt),
                      ),

                      _buildTimeRow(
                        icon: Icons.inventory,
                        title: "استلام من المغسلة".tr(),
                        time: _format(model.pickedFromLaundryAt),
                      ),

                      _buildTimeRow(
                        icon: Icons.local_shipping,
                        title: "تسليم للعميل".tr(),
                        time: _format(model.deliveredToClientAt),
                      ),
                    ],
                  );
                },
              ),
              /// progress
              TrackingProgressSection(
              ),

              const SizedBox(height: 20),
              /// info row (clean props)
              TrackingInfoRow(
                remainingTime: state.remainingTimeText,
                distance: "${state.distanceKm.toStringAsFixed(1)} كم",
                arrivalTime: state.etaText,
              ),
              const SizedBox(height: 20),

               TrackingActions(deliveryProcessId:widget.deliveryProcessId ,),
            ],
          );
        },
      ),
    );
  }
}*/
/*class TrackingBottomPanel extends StatelessWidget {
  final int orderId;

  const TrackingBottomPanel({
    super.key,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.30),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(22),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderHeader(orderId: orderId),

          const SizedBox(height: 16),

          /// 🚀 Cubit only (no order cubit logic here anymore ideally)
          BlocBuilder<TrackingCubit, TrackingState>(
            builder: (context, state) {
              return TrackingProgressSection(
                currentStep: state.currentStep,
              );
            },
          ),

          const SizedBox(height: 20),

          BlocBuilder<TrackingCubit, TrackingState>(
            builder: (context, state) {
              return TrackingInfoRow(
                distanceKm: state.distanceKm,
                etaText: state.etaText,
                remainingTime: state.remainingTimeText,
              );
            },
          ),

          const SizedBox(height: 20),

          const TrackingActions(),
        ],
      ),
    );
  }
}*/
/*class TrackingBottomPanel extends StatelessWidget {
  final int orderId;

  const TrackingBottomPanel({
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.30),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(22),
          topRight: Radius.circular(22),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderHeader(orderId: orderId),

          const SizedBox(height: 16),
          BlocBuilder<GetDeliveryProcessWithOrderDetailsByIdCubit,
              GetDeliveryProcessWithOrderDetailsByIdState>(
            builder: (context, state) {
              if (state is GetDeliveryProcessWithOrderDetailsByIdSuccess) {
                final status = state
                    .orderDetailsByDeliveryProcessIdModel
                    .order
                    ?.trackingStatus ??
                    0;

                return TrackingProgressSection(
                  trackingStatus: status,
                );
              }

              return const SizedBox();
            },
          ),
          /*const TrackingProgressSection(),*/

          const SizedBox(height: 20),


          const TrackingInfoRow(),

          const SizedBox(height: 20),

          const TrackingActions(),
        ],
      ),
    );
  }
}*/
