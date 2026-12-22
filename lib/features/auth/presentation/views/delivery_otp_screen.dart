import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/data_provider/local/cache_helper.dart';
import '../../../../core/data_provider/remote/dio_helper.dart';
import '../../../../pages/home_page.dart';
import '../../data/models/verify_code_input_model.dart';
import '../manager/generate_code_cubit/generate_code_cubit.dart';
import '../manager/generate_code_cubit/generate_code_state.dart';
import '../manager/verify_code_cubit/verify_code_cubit.dart';
import '../manager/verify_code_cubit/verify_code_state.dart';

/// شاشة إدخال كود الـ OTP لتطبيق المندوب.
///
/// كانت شاشة الدخول بتتحقق تلقائيًا بالكود الراجع من الـ API، وبعد تشغيل
/// الـ OTP الحقيقي بقى المندوب لازم يدخل الكود بنفسه. الموقع بيتبعت مع
/// التحقق لأن الباك إند بيسجّل آخر موقع للمندوب وقت الدخول.
class DeliveryOtpScreen extends StatefulWidget {
  const DeliveryOtpScreen({
    super.key,
    required this.phoneNumber,
    this.imageUrl,
    this.onLoginSuccess,
  });

  final String phoneNumber;

  /// صورة المندوب اللي اترفعت في شاشة الدخول (اختيارية).
  final String? imageUrl;

  /// كول باك بيتنفّذ بعد نجاح الدخول (مثلاً لتنظيف صورة الرفع).
  final VoidCallback? onLoginSuccess;

  @override
  State<DeliveryOtpScreen> createState() => _DeliveryOtpScreenState();
}

class _DeliveryOtpScreenState extends State<DeliveryOtpScreen> {
  /// عدد أرقام كود التحقق المرسل من الباك إند (Identity يرسل 6 أرقام).
  static const int _otpLength = 6;

  final _codeController = TextEditingController();
  final _codeFocus = FocusNode();

  Position? _currentPosition;
  bool _isLocating = true;
  bool _isVerifying = false;
  Timer? _resendTimer;
  int _secondsLeft = 60;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
    _resolveLocation();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _codeFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _codeController.dispose();
    _codeFocus.dispose();
    super.dispose();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    if (mounted) setState(() => _secondsLeft = 60);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  Future<void> _resolveLocation() async {
    if (!_isLocating) setState(() => _isLocating = true);
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!mounted) return;
      if (!serviceEnabled) {
        Fluttertoast.showToast(msg: 'من فضلك فعّل GPS'.tr());
        _finishLocating();
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (!mounted) return;
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (!mounted) return;
      if (permission != LocationPermission.whileInUse &&
          permission != LocationPermission.always) {
        Fluttertoast.showToast(
          msg: permission == LocationPermission.deniedForever
              ? 'من فضلك فعّل الموقع من الإعدادات'.tr()
              : 'تم رفض صلاحية الموقع'.tr(),
        );
        _finishLocating();
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );
      if (!mounted) return;
      setState(() {
        _currentPosition = position;
        _isLocating = false;
      });
    } catch (_) {
      _finishLocating();
    }
  }

  void _finishLocating() {
    if (!mounted) return;
    setState(() => _isLocating = false);
  }

  Future<void> _submit() async {
    final code = _codeController.text.trim();
    if (code.length != _otpLength) {
      Fluttertoast.showToast(
        msg: 'otpDigits'.tr(namedArgs: {'count': _otpLength.toString()}),
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return;
    }

    final lat = _currentPosition?.latitude;
    final lng = _currentPosition?.longitude;
    if (lat == null || lng == null) {
      Fluttertoast.showToast(
        msg: 'لازم السماح بالوصول للموقع لإكمال تسجيل الدخول'.tr(),
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      await _resolveLocation();
      return;
    }

    if (_isVerifying) return;
    setState(() => _isVerifying = true);

    context.read<VerifyDeliveryCodeCubit>().verifyCode(
      verifyCodeInputModel: VerifyDeliveryCodeInputModel(
        imageUrl: widget.imageUrl,
        latitude: lat,
        longitude: lng,
        phoneNumber: widget.phoneNumber,
        code: code,
      ),
    );
  }

  void _resend() {
    if (_secondsLeft > 0) return;
    context.read<GenerateCodeCubit>().generateCode(
      phoneNumber: widget.phoneNumber,
    );
    _startResendTimer();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<VerifyDeliveryCodeCubit, VerifyDeliveryCodeState>(
          listener: (context, state) async {
            if (state is VerifyDeliveryCodeSuccess) {
              await CacheHelper.put(
                key: Constants.tokenKey,
                value: state.token,
              );
              // نخلي التوكن متاح للفحوصات اللي بتقرأ Constants.token
              // (زي شاشة البداية) وبعدين نضبطه على الـ Dio.
              Constants.token = state.token;
              DioHelper.setToken(state.token);
              if (!mounted) return;
              widget.onLoginSuccess?.call();
              Fluttertoast.showToast(
                msg: 'تم تسجيل الدخول بنجاح'.tr(),
                backgroundColor: Colors.green,
                textColor: Colors.white,
              );
              // التنقل بيتم بمسار مباشر بدل الاسم المسمّى، لأن خريطة
              // الـ routes في MaterialApp الرئيسية معلّقة (commented).
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
                (_) => false,
              );
            } else if (state is VerifyDeliveryCodeFailure) {
              if (mounted) setState(() => _isVerifying = false);
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
        ),
        BlocListener<GenerateCodeCubit, GenerateCodeState>(
          listener: (context, state) {
            if (state is GenerateCodeSuccess) {
              Fluttertoast.showToast(
                msg: 'تم إرسال كود تحقق جديد'.tr(),
                backgroundColor: Colors.green,
              );
            } else if (state is GenerateCodeFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
              );
            }
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black87),
          title: Text(
            'كود التحقق'.tr(),
            style: const TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: 12.h),
                Icon(
                  Icons.verified_user_outlined,
                  size: 72.sp,
                  color: const Color(0xFF2174bb),
                ),
                SizedBox(height: 20.h),
                Text(
                  'أدخل كود التحقق'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'otpSent'.tr(namedArgs: {'count': _otpLength.toString(), 'phone': widget.phoneNumber}),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14.sp, color: Colors.black54),
                ),
                SizedBox(height: 28.h),
                // 6 خانات للكود (الباك إند يرسل 6 أرقام)، وبمجرد إكمالها نبدأ التحقق.
                PinCodeTextField(
                  appContext: context,
                  length: _otpLength,
                  controller: _codeController,
                  focusNode: _codeFocus,
                  keyboardType: TextInputType.number,
                  animationType: AnimationType.fade,
                  textStyle: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(12),
                    fieldHeight: 56.h,
                    fieldWidth: 46.w,
                    activeFillColor: Colors.white,
                    inactiveFillColor: Colors.grey.shade100,
                    selectedFillColor: Colors.white,
                    activeColor: const Color(0xFF2174bb),
                    selectedColor: const Color(0xFF2174bb),
                    inactiveColor: Colors.grey.shade300,
                  ),
                  onChanged: (_) {},
                  onCompleted: (_) {
                    // لو الموقع لسه مش متحدد، نستنى المندوب يدوس «تأكيد»
                    // بدل ما نظهر له رسالة خطأ فوراً.
                    if (_isVerifying || _currentPosition == null) return;
                    _submit();
                  },
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Icon(
                      _isLocating
                          ? Icons.location_searching
                          : (_currentPosition != null
                              ? Icons.check_circle
                              : Icons.error_outline),
                      size: 18.sp,
                      color: _currentPosition != null
                          ? Colors.green
                          : Colors.orange,
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        _isLocating
                            ? 'جارٍ تحديد موقعك...'.tr()
                            : (_currentPosition != null
                                ? 'تم تحديد موقعك بنجاح'.tr()
                                : 'لم يتم تحديد الموقع — اضغط لإعادة المحاولة'.tr()),
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                    if (!_isLocating && _currentPosition == null)
                      TextButton(
                        onPressed: _resolveLocation,
                        child: Text('إعادة المحاولة'.tr()),
                      ),
                  ],
                ),
                SizedBox(height: 20.h),
                SizedBox(
                  height: 52.h,
                  child: ElevatedButton(
                    onPressed: _isVerifying ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2174bb),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: _isVerifying
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white,
                              ),
                            ),
                          )
                        : Text(
                            'تأكيد'.tr(),
                            style: TextStyle(
                              fontSize: 17.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
                SizedBox(height: 16.h),
                TextButton(
                  onPressed: _secondsLeft > 0 ? null : _resend,
                  child: Text(
                    _secondsLeft > 0
                        ? 'resendAfter'.tr(namedArgs: {'seconds': _secondsLeft.toString()})
                        : 'إعادة إرسال الكود'.tr(),
                    style: TextStyle(
                      color: _secondsLeft > 0
                          ? Colors.black38
                          : const Color(0xFF2174bb),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
