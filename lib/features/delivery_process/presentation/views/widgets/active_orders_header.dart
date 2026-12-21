import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ActiveOrdersHeader extends StatelessWidget {
  const ActiveOrdersHeader({super.key, required this.onViewAllPressed});

  final VoidCallback onViewAllPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'الطلبات النشطة'.tr(),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        TextButton(
          onPressed: onViewAllPressed,
          child: Text(
            'عرض الكل'.tr(),
            style: const TextStyle(color: Color(0xFF0274C6)),
          ),
        ),
      ],
    );
  }
}
