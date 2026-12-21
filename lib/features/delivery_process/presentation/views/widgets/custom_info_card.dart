import 'package:app/features/delivery_process/presentation/views/widgets/reusable_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';

import '../../../../../models/order_model.dart';
import '../../../../order/data/models/order_model.dart';
import '../../../data/models/order_model.dart';
import 'info_row.dart';

///////////////////////////////////////////////////////////////
/// CUSTOMER INFO CARD
///////////////////////////////////////////////////////////////

class CustomerInfoCard extends StatelessWidget {
  final OrderModel order;

  const CustomerInfoCard({
    super.key,
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return CustomSectionCard(
      title: "معلومات العميل".tr(),
      child: Column(
        children: [
          InfoRowWidget(label: "الاسم".tr(), value: order.user??''),
          InfoRowWidget(label: "الهاتف".tr(), value: order.userPhoneNumber??''),
          InfoRowWidget(label: "العنوان".tr(), value: order.deliveryLocation??''),
          InfoRowWidget(
            label: "ملاحظات".tr(),
            value: order.description!.isEmpty ? "لا توجد ملاحظات".tr():order.description!,
          ),
        ],
      ),
    );
  }
}