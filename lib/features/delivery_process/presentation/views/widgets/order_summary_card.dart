import 'package:app/features/delivery_process/presentation/views/widgets/reusable_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../order/data/models/order_model.dart';
import '../../../../profile/domain/representative_display_policy.dart';
import '../../../../profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../../../../profile/persentation/manager/get_current_user_cubit/get_current_user_state.dart';
import 'order_item_row.dart';

///////////////////////////////////////////////////////////////
/// ORDER SUMMARY CARD
///////////////////////////////////////////////////////////////

class OrderSummaryCard extends StatelessWidget {
  final OrderModel order;

  const OrderSummaryCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';
    final double deliveryFees = order.deliveryFees ?? 0.0;
    final currentUserState = context.watch<GetCurrentUserCubit>().state;
    final representative =
        currentUserState is GetCurrentUserSuccess
            ? currentUserState.representative
            : null;
    final canSeeDeliveryFee =
        representative != null &&
        RepresentativePricingPolicy.canSeeDeliveryFee(representative);

    return CustomSectionCard(
      title: "تفاصيل الطلب".tr(),
      child: Column(
        children: [
          if (order.items != null)
            ...order.items!.map(
              (item) => OrderItemRow(
                title: item.pieceType ?? '',
                qty:
                    isArabic
                        ? "${item.numberOfPieces} قطع"
                        : "${item.numberOfPieces} piece",
                price: "",
                isUrgent: item.isUrgent == true,
              ),
            ),
          if (canSeeDeliveryFee) ...[
            const Divider(),
            OrderItemRow(
              title: isArabic ? "قيمة التوصيل الخاصة بك" : "Your delivery fee",
              qty: "",
              price:
                  isArabic
                      ? "ر.س ${deliveryFees.toStringAsFixed(2)}"
                      : "SAR ${deliveryFees.toStringAsFixed(2)}",
              isTotal: true,
            ),
          ],
        ],
      ),
    );
  }
}
