import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RememberRow extends StatelessWidget {
  final bool value;
  final Function(bool) onChanged;
  final VoidCallback onForgot;

  const RememberRow({
    super.key,
    required this.value,
    required this.onChanged,
    required this.onForgot,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Checkbox(
              value: value,
              onChanged: (v) => onChanged(v!),
            ),
            Text(
              "تذكرني".tr(),
              style: TextStyle(fontSize: 14.sp),
            ),
          ],
        ),
         /* TextButton(
          onPressed: onForgot,
          child: Text(
            "نسيت كلمة المرور؟".tr(),
            style: TextStyle(fontSize: 14.sp),
          ),
        ),*/
      ],
    );
  }
}