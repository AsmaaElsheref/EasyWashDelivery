import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../address/presentation/manager/get_address_by_id_cubit/get_address_by_id_cubit.dart';
import '../../../../address/presentation/manager/get_address_by_id_cubit/get_address_by_id_state.dart';
import '../../../../order/data/models/order_model.dart';
import '../../../data/models/delivery_process_model.dart' as delivery_process;
import '../../manager/available_orders_cubit/available_orders_cubit.dart';
import '../../manager/add_my_delivery_cubit/add_my_delivery_cubit.dart';

///////////////////////////////////////////////////////////////
/// ACTIONS
///////////////////////////////////////////////////////////////

class OrderActionsSection extends StatelessWidget {
  final OrderModel order;

  const OrderActionsSection({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /* Expanded(
          child: OutlinedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: const BorderSide(color: Color(0xFF0274C6)),
            ),
            child: const Text(
              "رفض الطلب",
              style: TextStyle(color: Color(0xFF0274C6)),
            ),
          ),
        ),
        const SizedBox(width: 12),*/
        BlocListener<GetAddressByIdCubit, GetAddressByIdState>(
          listener: (context, state) async {
            /// ❌ FAILURE
            if (state is GetAddressByIdFailure) {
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
              Fluttertoast.showToast(
                msg: "تم جلب العنوان بنجاح".tr(),
                toastLength: Toast.LENGTH_SHORT,
                gravity: ToastGravity.BOTTOM,
                backgroundColor: Colors.green,
                textColor: Colors.white,
              );

              if (order == null) return;

              final address = state.addressByIDModel;

              try {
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
                  /* name: order.user ?? '',
                  address: address.residenceAddress ?? '',*/
                  deliveryFees: order.deliveryFees ?? 0,
                  distanceKm: distanceKm,
                  clientReward: 0,
                  branchFee: [],
                );
                /*final model = DeliveryProcessModel(
                  id: 0,
                  orderId: order.id ?? 0,
                  // orderNo: order.orderNo ?? 0,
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
                  /* name: order.user ?? '',
                  address: address.residenceAddress ?? '',*/
                  deliveryFees: order.deliveryFees ?? 0,
                  distanceKm: distanceKm,
                  clientReward: 0,
                  branchFee: [],
                );*/

                /// 🖨️ PRINT INPUT MODEL
                debugPrint("🚚 INPUT DELIVERY MODEL START =====");
                debugPrint(jsonEncode(model.toInsertForCurrentUserJson()));
                debugPrint("🚚 INPUT DELIVERY MODEL END =====");

                Fluttertoast.showToast(
                  msg: "تم قبول الطلب بنجاح".tr(),
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                  backgroundColor: Colors.green,
                  textColor: Colors.white,
                );
                await context
                    .read<InsertDeliveryProcessForCurrentUserCubit>()
                    .insertDeliveryProcessForCurrentUser(
                      deliveryProcessModel: model,
                    );
                await context
                    .read<GetAllOrderForRepresentiveForCurrentUserCubit>()
                    .getAllOrderForRepresentiveForCurrentUser();
                Navigator.pop(context);
              } catch (e) {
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
          child: Expanded(
            child: ElevatedButton(
              onPressed: () {
                context.read<GetAddressByIdCubit>().getAddressById(
                  ID: order.pickupLocationId ?? 0,
                );
                print('pickupLocationId:${order.pickupLocationId}');
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color(0xFF0274C6),
              ),
              child: Text("قبول الطلب".tr()),
            ),
          ),
        ),
      ],
    );
  }
}
