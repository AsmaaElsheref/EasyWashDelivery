import 'package:app/features/delivery_process/presentation/manager/completed_deliveries_cubit/completed_deliveries_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/pickup_from_client_cubit/pickup_from_client_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/pickup_from_laundry_cubit/pickup_from_laundry_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../core/theme.dart';
import '../../../../../pages/home_page.dart';
import '../../../../../widgets/camera_capture_for_delivery_images.dart';
import '../../../../../widgets/camera_capture_for_receipt_images.dart';
import '../../../data/models/order_with_details_model.dart';
import '../../../../order/data/models/order_model.dart';
import '../../manager/deliver_to_client_cubit/deliver_to_client_cubit.dart';
import '../../manager/deliver_to_client_cubit/deliver_to_client_state.dart';
import '../../manager/deliver_to_laundry_cubit/deliver_to_laundry_cubit.dart';
import '../../manager/deliver_to_laundry_cubit/deliver_to_laundry_state.dart';
import '../../manager/running_deliveries_cubit/running_deliveries_cubit.dart';
import '../../manager/delivery_details_cubit/delivery_details_cubit.dart';
import '../../manager/delivery_details_cubit/delivery_details_state.dart';
import '../../manager/pickup_from_client_cubit/pickup_from_client_state.dart';
import '../../manager/pickup_from_laundry_cubit/pickup_from_laundry_state.dart';
import '../../manager/tracking_cubit/tracking_cubit.dart';
import '../../manager/upload_delivery_image_cubit/upload_delivery_image_cubit.dart';
import '../../manager/upload_delivery_image_cubit/upload_delivery_image_state.dart';
import '../../manager/upload_receipt_image_cubit/upload_receipt_image_cubit.dart';
import '../../manager/upload_receipt_image_cubit/upload_receipt_image_state.dart';
import 'representative_order_actions_policy.dart';
import '../../manager/available_orders_cubit/available_orders_cubit.dart';
import '../../../domain/representative_order_flow_policy.dart';

/// ================= ACTIONS =================
/// Original Ui for Tracking Actions

class TrackingActions extends StatelessWidget {
  final int deliveryProcessId;

  const TrackingActions({super.key, required this.deliveryProcessId});

  /// ================= TEXT =================
  String getActionText(RepresentativeOrderAction action, bool isArabic) {
    switch (action) {
      case RepresentativeOrderAction.pickupFromCustomer:
        return isArabic ? 'استلام من العميل' : 'Pickup from Customer';
      case RepresentativeOrderAction.deliverToLaundry:
        return isArabic ? 'تسليم للمغسلة' : 'Deliver to Laundry';
      case RepresentativeOrderAction.pickupFromLaundry:
        return isArabic ? 'استلام من المغسلة' : 'Pickup from Laundry';
      case RepresentativeOrderAction.deliverToCustomer:
        return isArabic ? 'تسليم للعميل' : 'Deliver to Customer';
      case RepresentativeOrderAction.waitingForLaundry:
        return isArabic
            ? 'الطلب قيد التنفيذ داخل المغسلة.'
            : 'The order is being processed by the laundry.';
      case RepresentativeOrderAction.completedAtLaundry:
        return isArabic ? 'تم التسليم للمغسلة' : 'Delivered to Laundry';
      case RepresentativeOrderAction.delivered:
        return isArabic ? 'تم التسليم للعميل' : 'Delivered to Customer';
      case RepresentativeOrderAction.none:
        return '';
    }
  }

  /// ================= ICON =================
  IconData getActionIcon(RepresentativeOrderAction action) {
    switch (action) {
      case RepresentativeOrderAction.pickupFromCustomer:
        return Icons.assignment_turned_in;
      case RepresentativeOrderAction.deliverToLaundry:
        return Icons.local_laundry_service;
      case RepresentativeOrderAction.pickupFromLaundry:
        return Icons.inventory;
      case RepresentativeOrderAction.deliverToCustomer:
        return Icons.local_shipping;
      default:
        return Icons.block;
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        /// ================= RECEIPT UPLOAD =================
        BlocListener<
          UploadOrderReceiptImageCubit,
          UploadOrderReceiptImageState
        >(
          listener: (context, state) {
            if (state is UploadOrderReceiptImageLoading) {
              _showLoading(context);
            }

            if (state is UploadOrderReceiptImagesSuccess) {
              if (Navigator.canPop(context)) Navigator.pop(context);

              final trackingCubit = context.read<TrackingCubit>();

              final order = _currentOrder(context);
              if (order == null ||
                  RepresentativeOrderActionsPolicy.actionFor(order) !=
                      RepresentativeOrderAction.pickupFromCustomer) {
                _showError(
                  context,
                  context.locale.languageCode == 'ar'
                      ? 'لم يعد استلام الطلب من العميل متاحًا. تم تحديث حالة الطلب.'
                      : 'Customer pickup is no longer available. The order status has changed.',
                );
                _refreshOrderData(context);
                return;
              }
              final validation = validateCustomerPickupTime(
                order,
                isArabic: context.locale.languageCode == 'ar',
              );
              if (!validation.isAllowed) {
                _showError(context, validation.message ?? '');
                return;
              }

              for (var url in state.imageUrls) {
                trackingCubit.addReceiptImage(url);
              }

              _showSuccess(context, "تم رفع الصور بنجاح ✅".tr());

              context
                  .read<PickedDeliveryProcessFromClientByIdCubit>()
                  .pickedDeliveryProcessFromClientById(
                    id: deliveryProcessId,
                    images: trackingCubit.receiptImages,
                  );
            }

            if (state is UploadOrderReceiptImageError) {
              if (Navigator.canPop(context)) Navigator.pop(context);
              _showError(context, state.message);
            }
          },
        ),

        /// ================= PICK FROM CLIENT =================
        BlocListener<
          PickedDeliveryProcessFromClientByIdCubit,
          PickedDeliveryProcessFromClientByIdState
        >(
          listener: (context, state) {
            if (state is PickedDeliveryProcessFromClientByIdLoading) {
              _showLoading(context);
            }

            if (state is PickedDeliveryProcessFromClientByIdSuccess) {
              if (Navigator.canPop(context)) Navigator.pop(context);

              _showSuccess(context, "تم الاستلام من العميل".tr());
              _refreshOrderData(context);
            }

            if (state is PickedDeliveryProcessFromClientByIdFailure) {
              if (Navigator.canPop(context)) Navigator.pop(context);
              _showError(context, state.errMessage);
            }
          },
        ),

        /// ================= DELIVER TO LAUNDRY =================
        BlocListener<
          DeliveredDeliveryProcessToLaundryByIdCubit,
          DeliveredDeliveryProcessToLaundryByIdState
        >(
          listener: (context, state) {
            if (state is DeliveredDeliveryProcessToLaundryByIdLoading) {
              _showLoading(context);
            }
            if (state is DeliveredDeliveryProcessToLaundryByIdSuccess) {
              if (Navigator.canPop(context)) Navigator.pop(context);

              _showSuccess(context, "تم تسليم الطلب للمغسلة".tr());
              final method =
                  _currentOrder(context)?.receiptAndDeliveryMethods ?? 0;
              _refreshOrderData(context);

              if (RepresentativeOrderFlowPolicy.endsAtLaundry(method)) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HomePage(initialIndex: 1),
                  ),
                  (route) => false,
                );
              }
            }

            if (state is DeliveredDeliveryProcessToLaundryByIdFailure) {
              if (Navigator.canPop(context)) Navigator.pop(context);
              _showError(context, state.errMessage);
            }
          },
        ),

        /// ================= PICK FROM LAUNDRY =================
        BlocListener<
          PickupDeliveryProcessFromLaundryByIdCubit,
          PickupDeliveryProcessFromLaundryByIdState
        >(
          listener: (context, state) {
            if (state is PickupDeliveryProcessFromLaundryByIdLoading) {
              _showLoading(context);
            }
            if (state is PickupDeliveryProcessFromLaundryByIdSuccess) {
              if (Navigator.canPop(context)) Navigator.pop(context);

              _showSuccess(context, "تم استلام من المغسلة".tr());
              _refreshOrderData(context);
            }

            if (state is PickupDeliveryProcessFromLaundryByIdFailure) {
              if (Navigator.canPop(context)) Navigator.pop(context);
              _showError(context, state.errMessage);
            }
          },
        ),

        /// ================= DELIVERY IMAGE =================
        BlocListener<
          UploadOrderDeliveryImageCubit,
          UploadOrderDeliveryImageState
        >(
          listener: (context, state) {
            if (state is UploadOrderDeliveryImageLoading) {
              _showLoading(context);
            }
            if (state is UploadOrderDeliveryImagesSuccess) {
              Navigator.of(context, rootNavigator: true).pop();

              final trackingCubit = context.read<TrackingCubit>();

              final order = _currentOrder(context);
              if (order == null ||
                  !RepresentativeOrderFlowPolicy.canPerform(
                    action: RepresentativeOrderAction.deliverToCustomer,
                    method: order.receiptAndDeliveryMethods,
                    trackingStatus: order.trackingStatus,
                    isCancelled: order.isCancelled == true,
                  )) {
                _showError(
                  context,
                  context.locale.languageCode == 'ar'
                      ? 'لم يعد التسليم للعميل متاحًا. تم تحديث حالة الطلب.'
                      : 'Customer delivery is no longer available. The order status has changed.',
                );
                _refreshOrderData(context);
                return;
              }

              for (var url in state.imageUrls) {
                trackingCubit.addDeliveryImage(url);
              }

              _showSuccess(context, "تم رفع الصور".tr());

              context
                  .read<DeliveredDeliveryProcessToClientByIdCubit>()
                  .deliveredDeliveryProcessToClientById(
                    id: deliveryProcessId,
                    images: trackingCubit.deliveryImages,
                  );
            }

            if (state is UploadOrderDeliveryImageError) {
              if (Navigator.canPop(context)) Navigator.pop(context);
              _showError(context, state.message);
            }
          },
        ),

        /// ================= DELIVER TO CLIENT =================
        BlocListener<
          DeliveredDeliveryProcessToClientByIdCubit,
          DeliveredDeliveryProcessToClientByIdState
        >(
          listener: (context, state) {
            if (state is DeliveredDeliveryProcessToClientByIdLoading) {
              _showLoading(context);
            }
            if (state is DeliveredDeliveryProcessToClientByIdSuccess) {
              if (Navigator.canPop(context)) Navigator.pop(context);

              _showSuccess(context, "تم التسليم للعميل".tr());
              _refreshOrderData(context);

              /// 2️⃣ navigate
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const HomePage(initialIndex: 1),
                ),
                (route) => false,
              );
            }

            if (state is DeliveredDeliveryProcessToClientByIdFailure) {
              if (Navigator.canPop(context)) Navigator.pop(context);
              _showError(context, state.errMessage);
            }
          },
        ),
      ],

      /// ================= UI =================
      child: BlocBuilder<
        GetDeliveryProcessWithOrderDetailsByIdCubit,
        GetDeliveryProcessWithOrderDetailsByIdState
      >(
        builder: (context, orderState) {
          DeliveryProcessWithOrderDetailsMODEL? orderDetails;
          if (orderState is GetDeliveryProcessWithOrderDetailsByIdSuccess &&
              orderState.orderDetailsByDeliveryProcessIdModel.id ==
                  deliveryProcessId &&
              orderState.orderDetailsByDeliveryProcessIdModel.isCancelled !=
                  true) {
            orderDetails = orderState.orderDetailsByDeliveryProcessIdModel;
          }
          final order = orderDetails?.order;
          final action =
              order == null
                  ? RepresentativeOrderAction.none
                  : RepresentativeOrderActionsPolicy.actionFor(order);
          final canPerformAction = RepresentativeOrderFlowPolicy.canPerform(
            action: action,
            method: order?.receiptAndDeliveryMethods,
            trackingStatus: order?.trackingStatus,
            isCancelled: order?.isCancelled == true,
          );
          final isArabic = context.locale.languageCode == 'ar';
          final isActionLoading =
              context.watch<PickedDeliveryProcessFromClientByIdCubit>().state
                  is PickedDeliveryProcessFromClientByIdLoading ||
              context.watch<DeliveredDeliveryProcessToLaundryByIdCubit>().state
                  is DeliveredDeliveryProcessToLaundryByIdLoading ||
              context.watch<PickupDeliveryProcessFromLaundryByIdCubit>().state
                  is PickupDeliveryProcessFromLaundryByIdLoading ||
              context.watch<DeliveredDeliveryProcessToClientByIdCubit>().state
                  is DeliveredDeliveryProcessToClientByIdLoading;

          // تعليمات واضحة للمندوب قبل زرار الإجراء — كانت الشاشة لا توضح
          // للمندوب ما يجب فعله عند الاستلام من العميل.
          final hintText = _pickupHintText(order, action, isArabic);

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (hintText != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0274C6).withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.info_outline,
                        size: 18,
                        color: Color(0xFF0274C6),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          hintText,
                          style: const TextStyle(fontSize: 12, height: 1.35),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
              Row(
                children: [
              /// 📞 CALL
              Expanded(
                child: SizedBox(
                  height: 54,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final Uri launchUri = Uri(
                        scheme: 'tel',
                        path: orderDetails!.order!.userPhoneNumber,
                      );
                      await launchUrl(launchUri);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryColor,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      side: const BorderSide(color: primaryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.call, size: 21),
                    label: Text(
                      "اتصال".tr(),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),

              if (action != RepresentativeOrderAction.none) ...[
                const SizedBox(width: 12),

                /// 🚀 ACTION
                Expanded(
                  child: SizedBox(
                    height: 54,
                    child: ElevatedButton.icon(
                      // ,deliveryFrom,pickupFrom,deliveryTo,pickupTo
                      onPressed:
                          canPerformAction && !isActionLoading
                              ? () async {
                                await _runAction(context, action);
                              }
                              : null,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0274C6),
                        disabledBackgroundColor: Colors.grey.shade300,
                        foregroundColor: Colors.white,
                        disabledForegroundColor: Colors.white70,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        elevation: 3,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      icon: Icon(getActionIcon(action), size: 21),
                      label: Text(
                        getActionText(action, isArabic),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.15,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              ],
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  /// ================= HELPERS =================

  /// نص إرشادي يظهر أعلى أزرار الإجراءات حتى يعرف المندوب المطلوب منه.
  String? _pickupHintText(
    OrderModel? order,
    RepresentativeOrderAction action,
    bool isArabic,
  ) {
    if (action != RepresentativeOrderAction.pickupFromCustomer) return null;

    final from = order?.pickupTimeFrom;
    final to = order?.pickupTimeTo;
    final window =
        from == null
            ? ''
            : isArabic
            ? ' موعد الاستلام: ${_clock(from, isArabic)}${to == null ? '' : ' - ${_clock(to, isArabic)}'}.'
            : ' Pickup window: ${_clock(from, isArabic)}${to == null ? '' : ' - ${_clock(to, isArabic)}'}.';

    return isArabic
        ? 'صوّر الشحنة من العميل، ثم اضغط «استلام من العميل» وأكّد الاستلام من الشاشة التالية.$window'
        : 'Capture the shipment photo, then tap "Pickup from Customer" and confirm on the next screen.$window';
  }

  String _clock(DateTime value, bool isArabic) {
    final hour = value.hour % 12 == 0 ? 12 : value.hour % 12;
    final minute = value.minute.toString().padLeft(2, '0');
    final period = value.hour < 12 ? (isArabic ? 'ص' : 'AM') : (isArabic ? 'م' : 'PM');
    return '$hour:$minute $period';
  }

  OrderModel? _currentOrder(BuildContext context) {
    final state =
        context.read<GetDeliveryProcessWithOrderDetailsByIdCubit>().state;
    if (state is GetDeliveryProcessWithOrderDetailsByIdSuccess &&
        state.orderDetailsByDeliveryProcessIdModel.id == deliveryProcessId &&
        state.orderDetailsByDeliveryProcessIdModel.isCancelled != true) {
      return state.orderDetailsByDeliveryProcessIdModel.order;
    }
    return null;
  }

  Future<void> _runAction(
    BuildContext context,
    RepresentativeOrderAction displayedAction,
  ) async {
    final order = _currentOrder(context);
    if (order == null) {
      // لا نخرج بصمت: المندوب يجب أن يعرف أن بيانات الطلب لم تُقرأ بعد.
      _showError(
        context,
        context.locale.languageCode == 'ar'
            ? 'تعذر قراءة بيانات الطلب. جارٍ تحديث البيانات، حاول مرة أخرى.'
            : 'Unable to read the order data. Refreshing, please try again.',
      );
      _refreshOrderData(context);
      return;
    }

    final currentAction = RepresentativeOrderActionsPolicy.actionFor(order);
    if (currentAction != displayedAction) {
      _showError(
        context,
        context.locale.languageCode == 'ar'
            ? 'تم تغيير حالة الطلب. جارٍ تحديث البيانات.'
            : 'The order status has changed. Refreshing order data.',
      );
      _refreshOrderData(context);
      return;
    }

    switch (currentAction) {
      case RepresentativeOrderAction.pickupFromCustomer:
        final validation = validateCustomerPickupTime(
          order,
          isArabic: context.locale.languageCode == 'ar',
        );
        if (!validation.isAllowed) {
          _showError(context, validation.message ?? '');
          return;
        }
        final cubit = context.read<UploadOrderReceiptImageCubit>();
        final uploaded = await Navigator.push<bool>(
          context,
          MaterialPageRoute(
            builder: (_) => CameraCaptureScreen(cubit: cubit),
          ),
        );
        if (!context.mounted) return;
        // لو رجع المندوب بدون رفع الصور لا يحدث استلام — نوضّح له الخطوة.
        if (uploaded != true) {
          _showError(
            context,
            context.locale.languageCode == 'ar'
                ? 'لم يتم إتمام الاستلام. صوّر الشحنة ثم اضغط «تأكيد الاستلام» داخل الشاشة.'
                : 'Pickup was not completed. Capture the shipment photo and tap "Confirm pickup".',
          );
        }
        return;
      case RepresentativeOrderAction.deliverToLaundry:
        context
            .read<DeliveredDeliveryProcessToLaundryByIdCubit>()
            .deliveredDeliveryProcessToLaundryById(id: deliveryProcessId);
        return;
      case RepresentativeOrderAction.pickupFromLaundry:
        if (!RepresentativeOrderFlowPolicy.canPickupFromLaundry(
          method: order.receiptAndDeliveryMethods,
          trackingStatus: order.trackingStatus,
        )) {
          return;
        }
        context
            .read<PickupDeliveryProcessFromLaundryByIdCubit>()
            .pickupDeliveryProcessFromLaundryById(id: deliveryProcessId);
        return;
      case RepresentativeOrderAction.deliverToCustomer:
        if (!RepresentativeOrderFlowPolicy.canDeliverToCustomer(
          method: order.receiptAndDeliveryMethods,
          trackingStatus: order.trackingStatus,
        )) {
          return;
        }
        final cubit = context.read<UploadOrderDeliveryImageCubit>();
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CameraCaptureForDeliveryImagesScreen(cubit: cubit),
          ),
        );
        return;
      case RepresentativeOrderAction.waitingForLaundry:
      case RepresentativeOrderAction.delivered:
      case RepresentativeOrderAction.completedAtLaundry:
      case RepresentativeOrderAction.none:
        return;
    }
  }

  void _refreshOrderData(BuildContext context) {
    context
        .read<GetAllOrderForRepresentiveForCurrentUserCubit>()
        .getAllOrderForRepresentiveForCurrentUser();
    context
        .read<GetDeliveryProcessWithOrderDetailsByIdCubit>()
        .getDeliveryProcessWithOrderDetailsById(ID: deliveryProcessId);
    context
        .read<GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit>()
        .getAllRunningDeliveryForDeliveryProcessForCurrentUser();
    context
        .read<GetAllDeliveredForDeliveryProcessCubit>()
        .getAllDeliveredForDeliveryProcess();
  }

  void _showLoading(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
  }

  void _showSuccess(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  void _showError(BuildContext context, String msg) {
    final isArabic = context.locale.languageCode == 'ar';
    final hasArabicText = RegExp(r'[\u0600-\u06FF]').hasMatch(msg);
    final displayMessage =
        isArabic && !hasArabicText
            ? 'حدث خطأ، يرجى المحاولة مرة أخرى.'
            : !isArabic && hasArabicText
            ? 'Something went wrong. Please try again.'
            : msg;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(displayMessage)));
  }
}

/// Original Tracking Actions
