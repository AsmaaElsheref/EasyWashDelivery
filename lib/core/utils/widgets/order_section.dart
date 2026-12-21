import 'dart:async';
import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';

import '../../../features/address/presentation/manager/get_address_by_id_cubit/get_address_by_id_cubit.dart';
import '../../../features/address/presentation/manager/get_address_by_id_cubit/get_address_by_id_state.dart';
import '../../../features/delivery_process/data/models/delivery_process_model.dart'
    as delivery_process;
import '../../../features/delivery_process/presentation/manager/available_orders_cubit/available_orders_cubit.dart';
import '../../../features/delivery_process/presentation/manager/available_orders_cubit/available_orders_state.dart';
import '../../../features/order/presentation/manager/get_order_by_id_cubit/get_order_by_id_cubit.dart';
import '../../../features/order/presentation/manager/get_order_by_id_cubit/get_order_by_id_state.dart';
import '../../../features/delivery_process/presentation/manager/delivery_by_order_cubit/delivery_by_order_cubit.dart';
import '../../../features/delivery_process/presentation/manager/delivery_by_order_cubit/delivery_by_order_state.dart';
import '../../../features/delivery_process/presentation/manager/add_my_delivery_cubit/add_my_delivery_cubit.dart';
import '../../../features/delivery_process/presentation/manager/add_my_delivery_cubit/add_my_delivery_state.dart';
import '../../../features/delivery_process/presentation/views/order_details_page.dart';
import '../../../features/delivery_process/presentation/views/widgets/active_orders_header.dart';
import '../../../features/delivery_process/domain/representative_order_flow_policy.dart';
import '../../../features/order/data/models/order_model.dart';
import '../../../features/delivery_process/presentation/views/widgets/order_page_tracking_for_order.dart';
import '../../../features/product_orders/presentation/widgets/available_product_orders_list.dart';
import 'delivery_order_card.dart';
import 'empty_order_widget.dart';
import '../refresh_signals.dart';

class OrdersSection extends StatefulWidget {
  const OrdersSection({
    super.key,
    this.onViewAllActiveOrders,
    this.showHeader = true,
  }) : assert(!showHeader || onViewAllActiveOrders != null);

  final VoidCallback? onViewAllActiveOrders;
  final bool showHeader;

  @override
  State<OrdersSection> createState() => _OrdersSectionState();
}

class _OrdersSectionState extends State<OrdersSection> {
  OrderModel? _selectedOrder;
  bool _isLoadingDetails = false;
  Timer? _refreshTimer;

  /// مراحل تدفق «قبول الطلب».
  /// بدون هذه الأعلام كان أي حدث جديد من `GetAddressByIdCubit` (وشاشة التتبع
  /// تجلب منها عناوين الاستلام/التسليم) يعيد تشغيل تدفق القبول بالكامل:
  /// رسالة «تم قبول الطلب» + فتح شاشة تتبع جديدة → إعادة تحميل لا تنتهي.
  bool _isAccepting = false;
  bool _isResolvingTracking = false;

  /// عدد طلبات المنتجات المتاحة (يأتي من AvailableProductOrdersList) حتى
  /// لا نعرض «لا توجد طلبات حالياً» بينما توجد طلبات منتجات معروضة.
  int _productOrderCount = 0;

  @override
  void initState() {
    super.initState();
    _refreshLaundryOrders();
    // تحديث دوري + عند وصول إشعار جديد: يظهر الطلب الجديد فوراً بدون
    // خروج المندوب من الشاشة وعودته.
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _refreshLaundryOrders(),
    );
    DeliveryRefreshSignals.allOrders.addListener(_onRefreshSignal);
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    DeliveryRefreshSignals.allOrders.removeListener(_onRefreshSignal);
    super.dispose();
  }

  void _onRefreshSignal() {
    if (!mounted) return;
    _refreshLaundryOrders();
  }

  void _refreshLaundryOrders() {
    if (!mounted) return;
    context
        .read<GetAllOrderForRepresentiveForCurrentUserCubit>()
        .getAllOrderForRepresentiveForCurrentUser();
  }

  /// Called when user taps "عرض التفاصيل"
  /// Calls GetWithOrderDetails API, then navigates on success.
  void _onDetailsTapped(OrderModel order) {
    if (_isLoadingDetails) return;

    setState(() {
      _isLoadingDetails = true;
    });

    // Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    // Call the network get order by id cubit
    context.read<GetOrderByIdCubit>().getOrderById(id: order.id ?? 0);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 24),
        if (widget.showHeader) ...[
          ActiveOrdersHeader(onViewAllPressed: widget.onViewAllActiveOrders!),
          const SizedBox(height: 16),
        ],
        // Active Orders List
        BlocListener<GetOrderByIdCubit, GetOrderByIdState>(
          listener: (context, state) {
            if (!_isLoadingDetails) return;

            if (state is GetOrderByIdSuccess) {
              setState(() {
                _isLoadingDetails = false;
              });
              // Dismiss loading dialog
              Navigator.of(context, rootNavigator: true).pop();

              final detailedOrder = state.orderByIDModel;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OrderDetailsPage(order: detailedOrder),
                ),
              );
            }

            if (state is GetOrderByIdFailure) {
              setState(() {
                _isLoadingDetails = false;
              });
              // Dismiss loading dialog
              Navigator.of(context, rootNavigator: true).pop();

              Fluttertoast.showToast(
                msg: state.errMessage,
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },

          /// BlocListener for Insert Delivery Process (Accept Order)
          child: BlocListener<
            GetDeliveryProcessByOrderIdCubit,
            GetDeliveryProcessByOrderIdState
          >(
            listener: (context, state) {
              // نتعامل مع نتيجة التتبع فقط بعد نجاح «قبول الطلب» في نفس التدفق.
              if (!_isResolvingTracking) return;

              if (state is GetDeliveryProcessByOrderIdSuccess) {
                _isResolvingTracking = false;

                // Dismiss loading dialog
                if (Navigator.canPop(context)) {
                  Navigator.of(context, rootNavigator: true).pop();
                }

                // 🛡️ لو رقم عملية التوصيل رجع 0 (لسه متسجلش أو استجابة ناقصة)
                // منفتحش شاشة التتبع لأنها بتظهر سوداء بدون بيانات.
                final processId =
                    state.deliveryProcessByOrderIdModel.id ?? 0;
                if (processId <= 0) {
                  Fluttertoast.showToast(
                    msg:
                        "تم قبول الطلب، لكن لم يتم تحميل بيانات التتبع بعد. جرّب من طلباتي."
                            .tr(),
                    toastLength: Toast.LENGTH_LONG,
                    gravity: ToastGravity.BOTTOM,
                    backgroundColor: Colors.orange,
                    textColor: Colors.white,
                  );
                  context
                      .read<GetAllOrderForRepresentiveForCurrentUserCubit>()
                      .getAllOrderForRepresentiveForCurrentUser();
                  return;
                }

                // Navigate to OrderTrackingPageForOrder with the real delivery process id
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (_) => OrderTrackingPageForOrder(
                          deliveryProcessId: processId,
                        ),
                  ),
                );
              }

              if (state is GetDeliveryProcessByOrderIdFailure) {
                _isResolvingTracking = false;

                // Dismiss loading dialog
                if (Navigator.canPop(context)) {
                  Navigator.of(context, rootNavigator: true).pop();
                }

                Fluttertoast.showToast(
                  msg: state.errMessage,
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                );
              }
            },
            child: BlocListener<
              InsertDeliveryProcessForCurrentUserCubit,
              InsertDeliveryProcessForCurrentUserState
            >(
              listener: (context, state) {
                if (!_isAccepting) return;

                if (state is InsertDeliveryProcessForCurrentUserLoading) {
                  // Loading is handled by the loading dialog shown in GetAddressByIdSuccess
                }

                if (state is InsertDeliveryProcessForCurrentUserSuccess) {
                  // انتهى تدفق القبول (العنوان + الإدخال) — أي حدث جديد من
                  // GetAddressByIdCubit بعد كذا لا يجب أن يعيده.
                  _isAccepting = false;
                  _isResolvingTracking = true;

                  // Dismiss loading dialog
                  if (Navigator.canPop(context)) {
                    Navigator.of(context, rootNavigator: true).pop();
                  }

                  Fluttertoast.showToast(
                    msg: "تم قبول الطلب بنجاح".tr(),
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.BOTTOM,
                    backgroundColor: Colors.green,
                    textColor: Colors.white,
                  );

                  // Refresh orders list
                  context
                      .read<GetAllOrderForRepresentiveForCurrentUserCubit>()
                      .getAllOrderForRepresentiveForCurrentUser();

                  final order = _selectedOrder;
                  if (order != null) {
                    // Show loading dialog again for fetching the newly created delivery process
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder:
                          (_) =>
                              const Center(child: CircularProgressIndicator()),
                    );
                    // Call the network get delivery process by order id cubit
                    context
                        .read<GetDeliveryProcessByOrderIdCubit>()
                        .getDeliveryProcessByOrderId(orderId: order.id ?? 0);
                  }
                }

                if (state is InsertDeliveryProcessForCurrentUserFailure) {
                  _isAccepting = false;
                  _isResolvingTracking = false;

                  // Dismiss loading dialog
                  if (Navigator.canPop(context)) {
                    Navigator.of(context, rootNavigator: true).pop();
                  }

                  Fluttertoast.showToast(
                    msg: state.errMessage,
                    toastLength: Toast.LENGTH_SHORT,
                    gravity: ToastGravity.BOTTOM,
                    backgroundColor: Colors.red,
                    textColor: Colors.white,
                  );
                }
              },
              child: BlocListener<GetAddressByIdCubit, GetAddressByIdState>(
                listener: (context, state) async {
                  // لا نعيد تدفق القبول إلا لو المستخدم بدأه فعلاً من كارت الطلب.
                  // (شاشة التتبع تجلب الاستلام/التسليم من نفس الكيوبت، وبدون هذا
                  // الشرط كان التطبيق يعيد القبول ويفتح شاشة تتبع جديدة كل مرة.)
                  if (!_isAccepting) return;

                  /// ❌ FAILURE
                  if (state is GetAddressByIdFailure) {
                    _isAccepting = false;

                    Fluttertoast.showToast(
                      msg: state.errMessage,
                      toastLength: Toast.LENGTH_SHORT,
                      gravity: ToastGravity.BOTTOM,
                      backgroundColor: Colors.red,
                      textColor: Colors.white,
                    );
                    return;
                  }

                  /// ✅ SUCCESS
                  if (state is GetAddressByIdSuccess) {
                    final order = _selectedOrder;
                    if (order == null) return;

                    final address = state.addressByIDModel;

                    // Show loading dialog
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder:
                          (_) =>
                              const Center(child: CircularProgressIndicator()),
                    );

                    try {
                      final currentPosition =
                          await Geolocator.getCurrentPosition(
                            desiredAccuracy: LocationAccuracy.high,
                          );
                      if (!context.mounted) return;

                      final distanceMeters = Geolocator.distanceBetween(
                        currentPosition.latitude,
                        currentPosition.longitude,
                        address.latitude ?? 0,
                        address.longitude ?? 0,
                      );

                      final distanceKm = distanceMeters / 1000;

                      final model = delivery_process.DeliveryProcessModel(
                        id: 0,
                        orderId: order.id ?? 0,
                        representativeId: 0,
                        representativeNameAr: '',
                        representativeNameEn: '',
                        status: order.trackingStatus,
                        assignedAt: DateTime.now(),
                        pickedFromClientAt: null,
                        pickedFromLaundryAt: null,
                        deliveredToClientAt: null,
                        deliveredToLaundryAt: null,
                        cancelledAt: null,
                        isCancelled: order.isCancelled,
                        cancelReason: '',
                        orderNo: order.orderNo,
                        deliveryImages: [],
                        receiptImages: [],
                        deliveryFees: order.deliveryFees ?? 0,
                        distanceKm: distanceKm,
                        clientReward: 0,
                        branchFee: [],
                      );

                      /// 🖨️ PRINT INPUT MODEL
                      debugPrint("🚚 INPUT DELIVERY MODEL START =====");
                      debugPrint(
                        jsonEncode(model.toInsertForCurrentUserJson()),
                      );
                      debugPrint("🚚 INPUT DELIVERY MODEL END =====");

                      // Call insert cubit — success handled in BlocListener
                      context
                          .read<InsertDeliveryProcessForCurrentUserCubit>()
                          .insertDeliveryProcessForCurrentUser(
                            deliveryProcessModel: model,
                          );
                    } catch (e) {
                      _isAccepting = false;
                      _isResolvingTracking = false;

                      if (!context.mounted) return;

                      // Dismiss loading dialog on error
                      if (Navigator.canPop(context)) {
                        Navigator.of(context, rootNavigator: true).pop();
                      }

                      Fluttertoast.showToast(
                        msg: "حدث خطأ أثناء حساب المسافة".tr(),
                        toastLength: Toast.LENGTH_SHORT,
                        gravity: ToastGravity.BOTTOM,
                        backgroundColor: Colors.red,
                        textColor: Colors.white,
                      );
                    }
                  }
                },
                child: BlocBuilder<
                  GetAllOrderForRepresentiveForCurrentUserCubit,
                  GetAllOrderForRepresentiveForCurrentUserState
                >(
                  builder: (context, state) {
                    if (state
                        is GetAllOrderForRepresentiveForCurrentUserLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state
                        is GetAllOrderForRepresentiveForCurrentUserFailure) {
                      return Center(child: Text(state.errMessage));
                    }

                    if (state
                        is GetAllOrderForRepresentiveForCurrentUserSuccess) {
                      final orders = state.orderList;

                      if (orders.isEmpty) {
                        // لو فيه طلبات منتجات معروضة تحت، منعرضش رسالة
                        // «لا توجد طلبات حالياً» حتى لا تتعارض معاها.
                        if (_productOrderCount > 0) {
                          return const SizedBox.shrink();
                        }
                        return const EmptyOrdersWidget();
                      }

                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: orders.length,
                        itemBuilder: (context, index) {
                          return DeliveryOrderCard(
                            order: orders[index],
                            onAccept: () {
                              final order = orders[index];
                              if (!RepresentativeOrderFlowPolicy.canAcceptOrder(
                                method: order.receiptAndDeliveryMethods,
                                trackingStatus: order.trackingStatus,
                                isCancelled: order.isCancelled == true,
                              )) {
                                return;
                              }

                              // منع الضغط المتكرر أثناء تنفيذ نفس التدفق.
                              if (_isAccepting || _isResolvingTracking) return;

                              final pickupLocationId = order.pickupLocationId;

                              if (order.id == null || order.id == 0) {
                                Fluttertoast.showToast(
                                  msg: "Invalid order id".tr(),
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                  backgroundColor: Colors.red,
                                  textColor: Colors.white,
                                );
                                return;
                              }

                              if (pickupLocationId == null ||
                                  pickupLocationId == 0) {
                                Fluttertoast.showToast(
                                  msg: "Invalid pickup location".tr(),
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                  backgroundColor: Colors.red,
                                  textColor: Colors.white,
                                );
                                return;
                              }

                              setState(() {
                                _selectedOrder = order;
                                // بداية تدفق القبول: العنوان ثم إدخال عملية التوصيل.
                                _isAccepting = true;
                                _isResolvingTracking = false;
                              });

                              context
                                  .read<GetAddressByIdCubit>()
                                  .getAddressById(ID: pickupLocationId);
                              debugPrint(
                                'pickupLocationId:${order.pickupLocationId}',
                              );
                            },
                            onDetails: () {
                              _onDetailsTapped(orders[index]);
                            },
                          );
                        },
                      );
                    }

                    return const SizedBox();
                  },
                ),
              ),
            ),
          ),
        ),
        // طلبات المنتجات التي لم يقبلها أي مندوب تظهر أيضًا في «الطلبات النشطة»
        // وفي الصفحة الرئيسية، مع label «منتجات» لتمييزها عن طلبات الغسيل.
        AvailableProductOrdersList(
          onCountChanged: (count) {
            if (!mounted || count == _productOrderCount) return;
            setState(() => _productOrderCount = count);
          },
        ),
      ],
    );
  }
}
