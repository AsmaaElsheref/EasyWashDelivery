import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RegisterRow extends StatelessWidget {
  final VoidCallback onRegister;

  const RegisterRow({super.key, required this.onRegister});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "ليس لديك حساب؟".tr(),
          style: TextStyle(fontSize: 14.sp),
        ),
        TextButton(
          onPressed: onRegister,
          child: Text(
            "إنشاء حساب".tr(),
            style: TextStyle(fontSize: 14.sp),
          ),
        ),
      ],
    );
  }
}