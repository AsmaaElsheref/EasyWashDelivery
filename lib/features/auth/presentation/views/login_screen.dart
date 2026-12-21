
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/data_provider/local/cache_helper.dart';
import '../../../../core/data_provider/remote/dio_helper.dart';
import '../manager/generate_code_cubit/generate_code_cubit.dart';
import '../manager/generate_code_cubit/generate_code_state.dart';
import '../manager/login_cubit/login_state.dart';
import '../manager/sign_up_cubit/sign_up_state.dart';
import 'delivery_otp_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
/// Original Login Ui withOut ScreenUtil
/*class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    /*BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginLoading) {
          // Show loading state, usually done inside a `BlocBuilder`
        } else if (state is LoginSuccess) {
          // Show success message and navigate to the home screen
          Fluttertoast.showToast(
            msg: "تم تسجيل الدخول بنجاح".tr(),
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );

          // Navigate to HomeScreen
          Navigator.pushReplacementNamed(context, '/home');
        } else if (state is LoginFailure) {
          // Show error message if the sign-up fails
          Fluttertoast.showToast(
            msg: state.errorMessage,
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      },
      child:*/
    /*return  BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) async {
        if (state is LoginSuccess) {
          Constants.token = state.token; // 🔥 REQUIRED
          await CacheHelper.put(key: Constants.tokenKey, value: state.token);

          // Show success message and navigate to the home screen
          Fluttertoast.showToast(
            msg: "تم تسجيل الدخول بنجاح".tr(),
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.BOTTOM,
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );
          Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
          /*// Navigate to HomeScreen
    Navigator.pushReplacementNamed(context, '/home');*/
        }
        /*if (state is LoginSuccess) {
            await CacheHelper.put(key: Constants.tokenKey, value: state.token);

            Fluttertoast.showToast(
              msg: "تم تسجيل الدخول بنجاح".tr(),
              backgroundColor: Colors.green,
              textColor: Colors.white,
            );

            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const ArtSchoolMainDashboardWithDrawer()),
                  (_) => false,
            );
          } */
        else if (state is LoginFailure) {
          Fluttertoast.showToast(
            msg: state.errorMessage,
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      },
      builder: (context, state) {*/
    return MultiBlocListener(
      listeners: [
        BlocListener<GenerateCodeCubit, GenerateCodeState>(
          listener: (context, state) {
            if (state is GenerateCodeSuccess) {
              context.read<VerifyCubit>().verifyCode(
                verifyCodeInputModel: VerifyCodeInputModel(
                  phoneNumber: _phoneController.text,
                  code: state.code,
                ),
              );
              print('Code: ${state.code}');
            }

            if (state is GenerateCodeFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
        ),

        BlocListener<VerifyCubit, VerifyState>(
          listener: (context, state) async {
            if (state is VerifySuccess) {
              Constants.token = state.token;
              await CacheHelper.put(
                key: Constants.tokenKey,
                value: state.token,
              );

              Fluttertoast.showToast(
                msg: "تم تسجيل الدخول بنجاح".tr(),
                backgroundColor: Colors.green,
                textColor: Colors.white,
              );

              Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
            }

            if (state is VerifyFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
        ),
      ],
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFF2174bb).withOpacity(0.9),
                const Color(0xff8bc3f3).withOpacity(0.8),
                Colors.white,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back Button
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Iconsax.arrow_left_2,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Header
                    Text(
                      // 'مرحباً بعودتك!',
                      "مرحباً بعودتك!".tr(),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Tajawal',
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "سجل دخولك لتستمتع بخدماتنا".tr(),
                      // 'سجل دخولك لتستمتع بخدماتنا',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Login Form Card
                    Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              // Phone Input
                              TextFormField(
                                controller: _phoneController,
                                decoration: InputDecoration(
                                  //  'رقم الهاتف'
                                  labelText: "رقم الهاتف".tr(),
                                  prefixIcon: const Icon(Iconsax.mobile),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                ),
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    // 'يرجى إدخال رقم الهاتف'
                                    return "يرجى إدخال رقم الهاتف".tr();
                                  }
                                  return null;
                                },
                              ),
                              /*const SizedBox(height: 20),
                              // Password Input
                              TextFormField(
                                controller: _passwordController,
                                decoration: InputDecoration(
                                  labelText: "كلمة المرور".tr(),
                                  //  'كلمة المرور'
                                  prefixIcon: const Icon(Iconsax.lock),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _isPasswordVisible
                                          ? Iconsax.eye
                                          : Iconsax.eye_slash,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _isPasswordVisible =
                                            !_isPasswordVisible;
                                      });
                                    },
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  filled: true,
                                  fillColor: Colors.grey[50],
                                ),
                                obscureText: !_isPasswordVisible,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    // 'يرجى إدخال كلمة المرور'
                                    return "يرجى إدخال كلمة المرور".tr();
                                  }
                                  return null;
                                },
                              ),*/
                              const SizedBox(height: 16),
                              // Remember Me & Forgot Password (الحل: Wrap)
                              Wrap(
                                alignment: WrapAlignment.spaceBetween,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                runSpacing: 8,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                        width: 24,
                                        child: Checkbox(
                                          value: _rememberMe,
                                          onChanged: (value) {
                                            setState(() {
                                              _rememberMe = value!;
                                            });
                                          },
                                          activeColor:
                                              Theme.of(context).primaryColor,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      // 'تذكرني'
                                      Text("تذكرني".tr()),
                                    ],
                                  ),
                                  TextButton(
                                    onPressed:
                                        () => Navigator.pushNamed(
                                          context,
                                          '/forgot-password',
                                        ),
                                    child: Text(
                                      "نسيت كلمة المرور؟".tr(),
                                      // 'نسيت كلمة المرور؟',
                                      style: TextStyle(
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              // Login Button
                              ElevatedButton(
                                onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    final phone = _phoneController.text.trim();

                                    print('📱 UI PHONE NUMBER: $phone');

                                    await context.read<GenerateCodeCubit>().generateCode(
                                      phoneNumber: phone,
                                    );
                                  }
                                },

                                /*onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    //  await _login();
                                    await context.read<GenerateCodeCubit>().generateCode(
                                      phoneNumber:  _phoneController.text,

                                    );
                                    /*LoginInputModel(
                                        email: _phoneController.text,
                                        password: _passwordController.text,
                                        stayLogin: true,
                                      ),*/
                                  }
                                },*/
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      Theme.of(context).primaryColor,
                                  minimumSize: Size(double.infinity, 56),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  "تسجيل الدخول".tr(),
                                  // 'تسجيل الدخول',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 32),
                              // Divider (الحل: Flexible داخل Row)
                              Row(
                                children: [
                                  Expanded(
                                    child: Divider(color: Colors.grey[300]),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Text(
                                      // 'أو تسجيل الدخول بواسطة'
                                      "أو تسجيل الدخول بواسطة".tr(),
                                      style: TextStyle(
                                        color: Colors.grey[600],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(color: Colors.grey[300]),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              // Social Login (الحل: Wrap)
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 16,
                                runSpacing: 16,
                                children: [
                                  _socialIconButton(
                                    onPressed: () {},
                                    iconPath: 'assets/icons/google.png',
                                    bgColor: Colors.grey[100]!,
                                  ),
                                  _socialIconButton(
                                    onPressed: () {},
                                    iconPath: 'assets/icons/apple.png',
                                    bgColor: Colors.black,
                                  ),
                                ],
                              ),

                              const SizedBox(height: 24),

                              // Register Link (الحل: Wrap)
                              Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  // 'ليس لديك حساب؟'
                                  Text("ليس لديك حساب؟".tr()),
                                  TextButton(
                                    // 'إنشاء حساب'
                                    onPressed:
                                        () => Navigator.pushNamed(
                                          context,
                                          '/register',
                                        ),
                                    child: Text(
                                      "إنشاء حساب".tr(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget مساعد للأيقونات الاجتماعية لضمان عدم تكرار الكود وحل مشكلة المساحة
  Widget _socialIconButton({
    required VoidCallback onPressed,
    required String iconPath,
    required Color bgColor,
  }) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Image.asset(
          iconPath,
          width: 24,
          height: 24,
          errorBuilder: (context, error, stackTrace) {
            // في حال عدم وجود الصورة، تظهر أيقونة افتراضية لمنع الخطأ
            return Icon(
              Icons.login,
              color: bgColor == Colors.black ? Colors.white : Colors.black,
            );
          },
        ),
      ),
    );
  }

  /*Future<void> _login() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }*/
}*/
/// Original Login Screen After Screen Util WithOUT Validation
/*class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<GenerateCodeCubit, GenerateCodeState>(
          listener: (context, state) {
            if (state is GenerateCodeSuccess) {
              context.read<VerifyCubit>().verifyCode(
                verifyCodeInputModel: VerifyCodeInputModel(
                  phoneNumber: _phoneController.text,
                  code: state.code,
                ),
              );
            } else if (state is GenerateCodeFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
        ),
        BlocListener<VerifyCubit, VerifyState>(
          listener: (context, state) async {
            if (state is VerifySuccess) {
              await CacheHelper.put(
                key: Constants.tokenKey,
                value: state.token,
              );

              Fluttertoast.showToast(
                msg: "تم تسجيل الدخول بنجاح",
                backgroundColor: Colors.green,
                textColor: Colors.white,
              );

              Navigator.pushNamedAndRemoveUntil(
                  context, '/home', (_) => false);
            } else if (state is VerifyFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
        ),
      ],
      child: Scaffold(
        body: Container(
          width: 1.sw,
          height: 1.sh,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF2174bb),
                const Color(0xff8bc3f3),
                Colors.white,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔹 Back Button
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Iconsax.arrow_left_2,
                      color: Colors.white,
                      size: 22.sp,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  /// 🔹 Title
                  Text(
                    "مرحباً بعودتك!",
                    style: TextStyle(
                      fontSize: 30.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 8.h),

                  Text(
                    "سجل دخولك لتستمتع بخدماتنا",
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),

                  SizedBox(height: 40.h),

                  /// 🔹 Card
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20.w),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            /// 🔹 Phone
                            TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                labelText: "رقم الهاتف",
                                prefixIcon:
                                Icon(Iconsax.mobile, size: 20.sp),
                                border: OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.circular(12.r),
                                ),
                                filled: true,
                                fillColor: Colors.grey[50],
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى إدخال رقم الهاتف";
                                }
                                return null;
                              },
                            ),

                            SizedBox(height: 16.h),

                            /// 🔹 Remember + Forgot
                            Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              runSpacing: 8.h,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      width: 24.w,
                                      child: Checkbox(
                                        value: _rememberMe,
                                        onChanged: (value) {
                                          setState(() {
                                            _rememberMe = value!;
                                          });
                                        },
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      "تذكرني",
                                      style: TextStyle(fontSize: 13.sp),
                                    ),
                                  ],
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pushNamed(
                                          context, '/forgot-password'),
                                  child: Text(
                                    "نسيت كلمة المرور؟",
                                    style: TextStyle(fontSize: 13.sp),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 24.h),

                            /// 🔹 Button
                            ElevatedButton(
                              onPressed: () async {
                                if (_formKey.currentState!.validate()) {
                                  await context
                                      .read<GenerateCodeCubit>()
                                      .generateCode(
                                      phoneNumber:
                                      _phoneController.text);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(double.infinity, 55.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(12.r),
                                ),
                              ),
                              child: Text(
                                "تسجيل الدخول",
                                style: TextStyle(fontSize: 16.sp),
                              ),
                            ),

                            SizedBox(height: 30.h),

                            /// 🔹 Divider
                            Row(
                              children: [
                                Expanded(child: Divider()),
                                Padding(
                                  padding:
                                  EdgeInsets.symmetric(horizontal: 12.w),
                                  child: Text(
                                    "أو تسجيل الدخول بواسطة",
                                    style: TextStyle(fontSize: 12.sp),
                                  ),
                                ),
                                Expanded(child: Divider()),
                              ],
                            ),

                            SizedBox(height: 20.h),

                            /// 🔹 Social
                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 16.w,
                              runSpacing: 16.w,

                              children: [
                                _socialButton(
                                  //    'assets/icons/google.png',
                                    Constants.googleIcon,
                                    Colors.grey[200]!),
                                _socialButton(
                                  // 'assets/icons/apple.png',
                                    Constants.appleIcon,
                                    Colors.black),
                              ],
                            ),

                            SizedBox(height: 20.h),

                            /// 🔹 Register
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  "ليس لديك حساب؟",
                                  style: TextStyle(fontSize: 13.sp),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pushNamed(
                                          context, '/register'),
                                  child: Text(
                                    "إنشاء حساب",
                                    style: TextStyle(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 🔹 Social Button
  Widget _socialButton(String icon, Color color) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Image.asset(
        icon,
        width: 24.w,
        height: 24.h,
      ),
    );
  }
}*/
/// Original Login Screen AFTER Screen Util AND Validation
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {

  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  Future<void> getCurrentLocation() async {
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _currentPosition = position;
    });
  }
  Position? _currentPosition;
  bool _rememberMe = false;
  bool _isPhoneValid = false;
  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<GenerateCodeCubit, GenerateCodeState>(
          listener: (context, state) {
            if (state is GenerateCodeSuccess) {
              // بعد تشغيل الـ OTP الحقيقي الكود مش بيرجع في الـ response،
              // فبنودّي المندوب لشاشة إدخال الكود بنفسه.
              // وبنشترط إن شاشة الدخول هي الظاهرة حاليًا، عشان زرار
              // "إعادة إرسال" جوه شاشة الـ OTP مايفتحش شاشة OTP تانية فوقها.
              if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (_) => DeliveryOtpScreen(
                        phoneNumber: _phoneController.text.trim(),
                      ),
                ),
              );
            }

            else if (state is GenerateCodeFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
              );
            }
          },
        ),
        /*BlocListener<GenerateCodeCubit, GenerateCodeState>(
          listener: (context, state) {
            if (state is GenerateCodeSuccess) {
              context.read<VerifyDeliveryCodeCubit>().verifyCode(
                verifyCodeInputModel: VerifyDeliveryCodeInputModel(
                  latitude: ,
                  longitude: ,
                  phoneNumber: _phoneController.text,
                  code: state.code,
                ),
              );
            }
            else if (state is GenerateCodeFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
        ),*/
        // ملاحظة معمارية: التحقق من كود الـ OTP (VerifyDeliveryCode) مسؤولية
        // شاشة إدخال الكود DeliveryOtpScreen وحدها — هي اللي بتنادي الـ endpoint
        // وتحفظ التوكن وتودّي للرئيسية. شاشة الدخول بتعمل GenerateCode فقط
        // وبعدها تفتح شاشة الكود، عشان مايحصلش نداء مزدوج للتحقق أو رسالة خطأ
        // تظهر مرتين.
      ],
      child: Scaffold(
        body: Container(
          width: 1.sw,
          height: 1.sh,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                const Color(0xFF2174bb),
                const Color(0xff8bc3f3),
                Colors.white,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 🔹 Back Button
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Iconsax.arrow_left_2,
                      color: Colors.white,
                      size: 22.sp,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  /// 🔹 Title
                  Text(
                    "مرحباً بعودتك!".tr(),
                    style: TextStyle(
                      fontSize: 30.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  SizedBox(height: 8.h),

                  Text(
                    "سجل دخولك لتستمتع بخدماتنا".tr(),
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),

                  SizedBox(height: 40.h),

                  /// 🔹 Card
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(20.w),
                      child: Form(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          children: [
                            /// 🔹 Phone
                            TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              decoration: InputDecoration(
                                labelText: "رقم الهاتف".tr(),
                                suffixText: "+966 ",
                                suffixStyle: TextStyle(color: Colors.black),
                                prefixIcon: Icon(Iconsax.mobile, size: 20.sp),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),

                              onChanged: (value) {
                                final cleaned = value.replaceAll(RegExp(r'\D'), '');

                                final valid = (cleaned.startsWith('05') && cleaned.length == 10) ||
                                    (cleaned.startsWith('5') && cleaned.length == 9);

                                setState(() {
                                  _isPhoneValid = valid;
                                });
                              },

                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى إدخال رقم الهاتف السعودى".tr();
                                }

                                final cleaned = value.replaceAll(RegExp(r'\D'), '');

                                if (!(cleaned.startsWith('05') || cleaned.startsWith('5'))) {
                                  return "يجب أن يبدأ الرقم بـ 05".tr();
                                }

                                if (cleaned.length != 10 && cleaned.length != 9) {
                                  return "رقم الهاتف غير صحيح".tr();
                                }

                                return null;
                              },
                            ),
                            /*TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              decoration: InputDecoration(
                                labelText: "رقم الهاتف",
                                suffixText: "+966 ",
                                suffixStyle: TextStyle(color:Colors.black),
                                prefixIcon: Icon(Iconsax.mobile, size: 20.sp),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى إدخال رقم الهاتف";
                                }

                                final cleaned = value.replaceAll(RegExp(r'\D'), '');

                                if (!(cleaned.startsWith('05') || cleaned.startsWith('5'))) {
                                  return "يجب أن يبدأ الرقم بـ 05";
                                }

                                if (cleaned.length != 10 && cleaned.length != 9) {
                                  return "رقم الهاتف غير صحيح";
                                }

                                return null;
                              },
                            ),*/
                            /*TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              decoration: InputDecoration(
                                labelText: "رقم الهاتف",
                                suffixText: "+966 ",
                                suffixStyle: TextStyle(color:Colors.black),
                                prefixIcon: Icon(Iconsax.mobile, size: 20.sp),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى إدخال رقم الهاتف";
                                }

                                final cleaned = value.replaceAll(RegExp(r'\D'), '');

                                if (!(cleaned.startsWith('05') || cleaned.startsWith('5'))) {
                                  return "يجب أن يبدأ الرقم بـ 05";
                                }

                                if (cleaned.length != 10 && cleaned.length != 9) {
                                  return "رقم الهاتف غير صحيح";
                                }

                                return null;
                              },
                            ),*/
                            /*TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                labelText: "رقم الهاتف",
                                prefixIcon:
                                Icon(Iconsax.mobile, size: 20.sp),
                                border: OutlineInputBorder(
                                  borderRadius:
                                  BorderRadius.circular(12.r),
                                ),
                                filled: true,
                                fillColor: Colors.grey[50],
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى إدخال رقم الهاتف";
                                }

                                final cleaned = value.replaceAll(RegExp(r'\s+'), '');

                                final regex = RegExp(r'^(05\d{8}|5\d{8}|\+9665\d{8}|9665\d{8})$');

                                if (!regex.hasMatch(cleaned)) {
                                  return "يرجى إدخال رقم سعودي صحيح";
                                }

                                return null;
                              },
                              /*validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى إدخال رقم الهاتف";
                                }
                                return null;
                              },*/
                            ),*/

                            SizedBox(height: 16.h),

                            /// 🔹 Remember + Forgot
                            Wrap(
                              alignment: WrapAlignment.spaceBetween,
                              runSpacing: 8.h,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      width: 24.w,
                                      child: Checkbox(
                                        value: _rememberMe,
                                        onChanged: (value) {
                                          setState(() {
                                            _rememberMe = value!;
                                          });
                                        },
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      "تذكرني".tr(),
                                      style: TextStyle(fontSize: 13.sp),
                                    ),
                                  ],
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pushNamed(
                                          context, '/forgot-password'),
                                  child: Text(
                                    "نسيت كلمة المرور؟".tr(),
                                    style: TextStyle(fontSize: 13.sp),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 24.h),

                            /// 🔹 Button
                            ElevatedButton(

                              onPressed: _isPhoneValid
                                  ? () async {
                                if (_formKey.currentState!.validate()) {
                                  await context
                                      .read<GenerateCodeCubit>()
                                      .generateCode(
                                    phoneNumber: _phoneController.text,
                                  );
                                }
                              }
                                  : null, // 👈 Disabled
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(double.infinity, 55.h),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(12.r),
                                ),
                              ),
                              child: Text(
                                "تسجيل الدخول".tr(),
                                style: TextStyle(fontSize: 16.sp),
                              ),
                            ),

                            SizedBox(height: 30.h),

                            /// 🔹 Divider
                            Row(
                              children: [
                                Expanded(child: Divider()),
                                Padding(
                                  padding:
                                  EdgeInsets.symmetric(horizontal: 12.w),
                                  child: Text(
                                    "أو تسجيل الدخول بواسطة".tr(),
                                    style: TextStyle(fontSize: 12.sp),
                                  ),
                                ),
                                Expanded(child: Divider()),
                              ],
                            ),

                            SizedBox(height: 20.h),

                            /// 🔹 Social
                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: 16.w,
                              runSpacing: 16.w,

                              children: [
                                _socialButton(
                                  //    'assets/icons/google.png',
                                    Constants.googleIcon,
                                    Colors.grey[200]!),
                                _socialButton(
                                  // 'assets/icons/apple.png',
                                    Constants.appleIcon,
                                    Colors.black),
                              ],
                            ),

                            SizedBox(height: 20.h),

                            /// 🔹 Register
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  "ليس لديك حساب؟".tr(),
                                  style: TextStyle(fontSize: 13.sp),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pushNamed(
                                          context, '/register'),
                                  child: Text(
                                    "إنشاء حساب".tr(),
                                    style: TextStyle(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// 🔹 Social Button
  Widget _socialButton(String icon, Color color) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Image.asset(
        icon,
        width: 24.w,
        height: 24.h,
      ),
    );
  }
}
