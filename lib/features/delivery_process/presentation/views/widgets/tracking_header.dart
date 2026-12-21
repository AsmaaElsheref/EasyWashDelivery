import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/theme.dart';

/// ================= HEADER =================
class OrderHeader extends StatelessWidget {
  final int orderNo;

   const OrderHeader({
    required this.orderNo,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'تتبع الطلب'.tr(),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          ' #$orderNo',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: secondaryColor.withOpacity(.10),
            borderRadius: BorderRadius.circular(20),
          ),
          child:  Text(
            "قيد التوصيل".tr(),
            style: TextStyle(
              color: secondaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}