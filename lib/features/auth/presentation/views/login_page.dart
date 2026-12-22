import 'dart:io';

import 'package:app/features/auth/presentation/views/widgets/login_button.dart';
import 'package:app/features/auth/presentation/views/widgets/login_header.dart';
import 'package:app/features/auth/presentation/views/widgets/password_field.dart';
import 'package:app/features/auth/presentation/views/widgets/phone_field.dart';
import 'package:app/features/auth/presentation/views/widgets/register_row.dart';
import 'package:app/features/auth/presentation/views/widgets/remember_row.dart';
import 'package:app/features/auth/presentation/views/widgets/upload_image_section.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';

import '../manager/generate_code_cubit/generate_code_cubit.dart';
import '../manager/generate_code_cubit/generate_code_state.dart';
import '../manager/message_file_upload_cubit/message_file_upload_cubit.dart';
import '../manager/message_file_upload_cubit/message_file_upload_state.dart';
import 'delivery_otp_screen.dart';
import 'widgets/remember_row.dart';
import 'widgets/upload_image_section.dart';

/// Original Ui for LoginPage
/*class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  Future<void> getCurrentLocation() async {
    // 1️⃣ تأكد إن الـ GPS شغال
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Fluttertoast.showToast(
        msg: "من فضلك فعّل GPS",
      );
      return;
    }

    // 2️⃣ check permission
    LocationPermission permission = await Geolocator.checkPermission();

    // 3️⃣ اطلب permission لو مرفوض
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // 4️⃣ لو المستخدم رفض تاني
    if (permission == LocationPermission.denied) {
      Fluttertoast.showToast(
        msg: "تم رفض صلاحية الموقع",
      );
      return;
    }

    // 5️⃣ لو رفض نهائي (Don't ask again)
    if (permission == LocationPermission.deniedForever) {
      Fluttertoast.showToast(
        msg: "من فضلك فعّل الموقع من الإعدادات",
      );

      await Geolocator.openAppSettings(); // 🔥 مهم
      return;
    }

    // 6️⃣ خلاص كده نجيب الموقع بأمان
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _currentPosition = position;
    });
  }
  String? uploadedImageUrl;
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  Position? _currentPosition;
  @override
  void initState() {
    getCurrentLocation();
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<UploadImageCubit, UploadImageState>(
          listener: (context, state) {
            if (state is UploadImageSuccess) {
              uploadedImageUrl = state.imageUrl;
            }
          },
        ),
        BlocListener<GenerateCodeCubit, GenerateCodeState>(
          listener: (context, state) async{
            if (state is GenerateCodeSuccess) {
              if (_currentPosition == null) {
                await getCurrentLocation();
              }

              final lat = 0.0;
              final lng = 0.0;

              if (lat == null || lng == null) {
                Fluttertoast.showToast(
                  msg: "فشل في تحديد الموقع",
                  backgroundColor: Colors.red,
                );
                return;
              }
              /* final lat = _currentPosition?.latitude;
              final lng =_currentPosition?.longitude;

              if (lat == null || lng == null) {
                Fluttertoast.showToast(
                  msg: "Location not available",
                  backgroundColor: Colors.red,
                );
                return;
              }
*/
              /*context.read<VerifyDeliveryCodeCubit>().verifyCode(
                verifyCodeInputModel: VerifyDeliveryCodeInputModel(
                  imageUrl: '',
                  latitude: 0.0,
                  longitude: 0.0,
                  phoneNumber: _phoneController.text,
                  code: state.code,
                ),

              );*/
              final model = VerifyDeliveryCodeInputModel(
                imageUrl: context.read<UploadImageCubit>().uploadedUrl ?? "",
                // imageUrl: "string",
                latitude: 0.0,
                longitude: 0.0,
                phoneNumber: _phoneController.text,
                code: state.code,
              );

              print("VerifyDeliveryCodeInputModel => ${model.toJson()}");

              context.read<VerifyDeliveryCodeCubit>().verifyCode(
                verifyCodeInputModel: model,
              );
              print('${state.code}');
            } else if (state is GenerateCodeFailure) {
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
        BlocListener<VerifyDeliveryCodeCubit, VerifyDeliveryCodeState>(
          listener: (context, state) async {
            if (state is VerifyDeliveryCodeSuccess) {
              await CacheHelper.put(
                key: Constants.tokenKey,
                value: state.token,
              );
              DioHelper.setToken(state.token); // 🔥 ADD THIS
              Fluttertoast.showToast(
                msg: "تم تسجيل الدخول بنجاح".tr(),
                backgroundColor: Colors.green,
                textColor: Colors.white,
              );

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
            } else if (state is VerifyDeliveryCodeFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
        ),
        /* BlocListener<VerifyDeliveryCodeCubit, VerifyDeliveryCodeState>(
          listener: (context, state) async {
            if (state is VerifyDeliveryCodeSuccess) {
              await CacheHelper.put(
                key: Constants.tokenKey,
                value: state.token,
              );

              DioHelper.setToken(state.token); // 🔥 ADD THIS
              Fluttertoast.showToast(
                msg: "تم تسجيل الدخول بنجاح".tr(),
                backgroundColor: Colors.green,
                textColor: Colors.white,
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
              // Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
            } else if (state is VerifyDeliveryCodeFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
        ),*/
      ],
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Header Section
                Container(
                  height: 250,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF0274C6),
                        const Color(0xFF55D0DF),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo
                      Image.asset(
                        'assets/images/logo.png',
                        width: 100,
                        height: 100,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'تسجيل الدخول',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'مرحباً بك مجدداً',
                        style: TextStyle(fontSize: 14, color: Colors.white70),
                      ),
                    ],
                  ),
                ),

                // Login Form
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 20),
                        // Phone Number Field
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(
                              Icons.phone,
                              color: Color(0xFF0274C6),
                            ),
                            hintText: 'رقم الهاتف'.tr(),
                            labelText: 'رقم الهاتف'.tr(),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'الرجاء إدخال رقم الهاتف'.tr();
                            }
                            if (value.length < 10) {
                              return 'رقم الهاتف غير صالح'.tr();
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        // Password Field
                        TextFormField(
                          controller: _passwordController,
                          obscureText: !_isPasswordVisible,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(
                              Icons.lock,
                              color: Color(0xFF0274C6),
                            ),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isPasswordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: const Color(0xFF0274C6),
                              ),
                              onPressed: () {
                                setState(() {
                                  _isPasswordVisible = !_isPasswordVisible;
                                });
                              },
                            ),
                            hintText: 'كلمة المرور'.tr(),
                            labelText: 'كلمة المرور'.tr(),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: Colors.grey[50],
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'الرجاء إدخال كلمة المرور'.tr();
                            }
                            if (value.length < 6) {
                              return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل'.tr();
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        // Remember Me & Forgot Password
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                  value: _rememberMe,
                                  onChanged: (value) {
                                    setState(() {
                                      _rememberMe = value!;
                                    });
                                  },
                                  activeColor: const Color(0xFF0274C6),
                                ),
                                Text('تذكرني'.tr()),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                // Forgot password action
                              },
                              child: Text(
                                'نسيت كلمة المرور؟',
                                style: TextStyle(color: Color(0xFF0274C6)),
                              ),
                            ),
                          ],
                        ),
                        BlocBuilder<UploadImageCubit, UploadImageState>(
                          builder: (context, state) {
                            final cubit = context.read<UploadImageCubit>();

                            File? imageFile;
                            String? imageUrl;
                            bool isLoading = state is UploadImageLoading;

                            if (state is UploadImagePicked) {
                              imageFile = state.file;
                            }

                            if (state is UploadImageSuccess) {
                              imageUrl = state.imageUrl;
                            }

                            return Container(
                              padding: const EdgeInsets.all(16),
                              margin: const EdgeInsets.only(top: 10),
                              decoration: BoxDecoration(
                                color: Colors.grey[50],
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Column(
                                children: [
                                  /// 🏷 Title
                                  Row(
                                    children: const [
                                      Icon(Icons.camera_alt, color: Color(0xFF0274C6)),
                                      SizedBox(width: 8),
                                      Text(
                                        "صورة التحقق",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 16),

                                  /// 🖼 Image Preview
                                  GestureDetector(
                                    onTap: () {
                                      cubit.pickFromCamera();
                                    },
                                    child: CircleAvatar(
                                      radius: 45,
                                      backgroundColor: Colors.grey[200],
                                      backgroundImage:
                                      imageFile != null ? FileImage(imageFile) : null,
                                      child: imageFile == null
                                          ? const Icon(Icons.camera_alt, size: 30, color: Colors.grey)
                                          : null,
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  /// 📸 Change / Pick Button
                                  TextButton(
                                    onPressed: () {
                                      cubit.pickFromCamera();
                                    },
                                    child: Text("التقاط / تغيير الصورة".tr()),
                                  ),

                                  const SizedBox(height: 10),

                                  /// ⬆ Upload Button OR Loading
                                  SizedBox(
                                    width: double.infinity,
                                    height: 45,
                                    child: ElevatedButton(
                                      onPressed: isLoading
                                          ? null
                                          : () {
                                        cubit.uploadImage();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF0274C6),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                      ),
                                      child: isLoading
                                          ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                          : Text("رفع الصورة".tr()),
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  /// ✅ Success State
                                  if (imageUrl != null)
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: const [
                                        Icon(Icons.check_circle, color: Colors.green, size: 18),
                                        SizedBox(width: 6),
                                        Text(
                                          "تم رفع الصورة بنجاح",
                                          style: TextStyle(color: Colors.green),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
                        /*BlocBuilder<UploadImageCubit, UploadImageState>(
                          builder: (context, state) {
                            final cubit = context.read<UploadImageCubit>();

                            String? imageUrl;
                            File? imageFile;

                            if (state is UploadImagePicked) {
                              imageFile = state.file;
                            }

                            if (state is UploadImageSuccess) {
                              imageUrl = state.imageUrl;
                            }

                            return Column(
                              children: [
                                /// 📸 Pick Image
                                ElevatedButton.icon(
                                  onPressed: () {
                                    cubit.pickFromCamera();
                                  },
                                  icon: const Icon(Icons.camera_alt),
                                  label: Text("التقط صورة"),
                                ),

                                const SizedBox(height: 10),

                                /// 🖼 Preview
                                if (imageFile != null)
                                  Image.file(
                                    imageFile,
                                    height: 120,
                                    width: 120,
                                    fit: BoxFit.cover,
                                  ),

                                const SizedBox(height: 10),

                                /// ⬆ Upload
                                ElevatedButton(
                                  onPressed: () {
                                    cubit.uploadImage();
                                  },
                                  child: Text("رفع الصورة".tr()),
                                ),

                                const SizedBox(height: 10),

                                /// 🌐 URL
                                if (imageUrl != null)
                                  Text(
                                    imageUrl,
                                    style: const TextStyle(fontSize: 12),
                                  ),
                              ],
                            );
                          },
                        ),*/
                        const SizedBox(height: 20),
                        // Login Button
                        SizedBox(
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                await context
                                    .read<GenerateCodeCubit>()
                                    .generateCode(
                                      phoneNumber: _phoneController.text,
                                    );
                                /*Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const HomePage(),
                                  ),
                                );*/
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0274C6),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'تسجيل الدخول',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Register Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('ليس لديك حساب؟'.tr()),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const RegisterPage(),
                                  ),
                                );
                              },
                              child: Text(
                                'إنشاء حساب جديد',
                                style: TextStyle(
                                  color: Color(0xFF0274C6),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}*/

/* final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  Position? _currentPosition;

  Future<void> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Fluttertoast.showToast(msg: "من فضلك فعّل GPS");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      Fluttertoast.showToast(msg: "تم رفض صلاحية الموقع");
      return;
    }

    if (permission == LocationPermission.deniedForever) {
      Fluttertoast.showToast(msg: "فعّل الموقع من الإعدادات");
      await Geolocator.openAppSettings();
      return;
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _currentPosition = position;
    });
  }

  @override
  void initState() {
    getCurrentLocation();
    super.initState();
  }*/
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
/* BlocListener<VerifyDeliveryCodeCubit, VerifyDeliveryCodeState>(
          listener: (context, state) async {
            if (state is VerifyDeliveryCodeSuccess) {
              await CacheHelper.put(
                key: Constants.tokenKey,
                value: state.token,
              );

              DioHelper.setToken(state.token); // 🔥 ADD THIS
              Fluttertoast.showToast(
                msg: "تم تسجيل الدخول بنجاح".tr(),
                backgroundColor: Colors.green,
                textColor: Colors.white,
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
              // Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
            } else if (state is VerifyDeliveryCodeFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
        ),*/
/*ElevatedButton(
                          onPressed: (imageUrl == null || imageUrl.isEmpty)
                              ? null
                              : () async {
                            if (_formKey.currentState!.validate()) {
                              await context.read<GenerateCodeCubit>().generateCode(
                                phoneNumber: _phoneController.text,
                              );
                            }
                          },
                          child: Text("تسجيل الدخول"),
                        ),*/
/*LoginButton(
                          onPressed: (imageUrl == null || imageUrl.isEmpty)
                              ? null
                              : () async {
                            if (_formKey.currentState!.validate()) {
                              await context.read<GenerateCodeCubit>().generateCode(
                                phoneNumber: _phoneController.text,
                              );
                            }
                          },
                          /*onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              if (imageUrl == null || imageUrl.isEmpty) {
                                Fluttertoast.showToast(
                                  msg: "من فضلك ارفع الصورة أولاً",
                                  backgroundColor: Colors.red,
                                );
                                return;
                              }
                              await context.read<GenerateCodeCubit>().generateCode(
                                phoneNumber: _phoneController.text,
                              );
                            }
                          },*/
                        ),*/
/* child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 20.h),

                        /// Phone
                        _buildPhoneField(),

                        SizedBox(height: 16.h),

                        /// Password
                        _buildPasswordField(),

                        SizedBox(height: 12.h),

                        /// Remember
                        _buildRememberRow(),

                        /// 🔥 Image Section
                        const UploadImageSection(),

                        SizedBox(height: 20.h),

                        /// Login Button
                        _buildLoginButton(),

                        SizedBox(height: 20.h),

                        /// Register
                        _buildRegisterRow(),
                      ],
                    ),*/
/* final lat = _currentPosition?.latitude;
              final lng =_currentPosition?.longitude;

              if (lat == null || lng == null) {
                Fluttertoast.showToast(
                  msg: "Location not available",
                  backgroundColor: Colors.red,
                );
                return;
              }
*/
/*context.read<VerifyDeliveryCodeCubit>().verifyCode(
                verifyCodeInputModel: VerifyDeliveryCodeInputModel(
                  imageUrl: '',
                  latitude: 0.0,
                  longitude: 0.0,
                  phoneNumber: _phoneController.text,
                  code: state.code,
                ),

              );*/

/// Original Widgets  Before Refactor
/// ================= Widgets =================
/*Widget _buildHeader() {
  return Container(
    height: 250.h,
    width: double.infinity,
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF0274C6), Color(0xFF55D0DF)],
      ),
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(30.r),
        bottomRight: Radius.circular(30.r),
      ),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/logo.png',
          width: 100.w,
          height: 100.h,
        ),
        SizedBox(height: 16.h),
        Text(
          'تسجيل الدخول',
          style: TextStyle(
            fontSize: 24.sp,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          'مرحباً بك مجدداً',
          style: TextStyle(
            fontSize: 14.sp,
            color: Colors.white70,
          ),
        ),
      ],
    ),
  );
}

Widget _buildPhoneField() {
  return TextFormField(
    controller: _phoneController,
    keyboardType: TextInputType.phone,
    decoration: InputDecoration(
      prefixIcon: const Icon(Icons.phone, color: Color(0xFF0274C6)),
      labelText: 'رقم الهاتف'.tr(),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
    ),
    validator: (value) {
      if (value == null || value.isEmpty) return 'أدخل رقم الهاتف';
      if (value.length < 10) return 'رقم غير صالح';
      return null;
    },
  );
}

Widget _buildPasswordField() {
  return TextFormField(
    controller: _passwordController,
    obscureText: !_isPasswordVisible,
    decoration: InputDecoration(
      prefixIcon: const Icon(Icons.lock, color: Color(0xFF0274C6)),
      suffixIcon: IconButton(
        icon: Icon(
          _isPasswordVisible
              ? Icons.visibility
              : Icons.visibility_off,
        ),
        onPressed: () {
          setState(() {
            _isPasswordVisible = !_isPasswordVisible;
          });
        },
      ),
      labelText: 'كلمة المرور'.tr(),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
    ),
  );
}

Widget _buildRememberRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: [
          Checkbox(
            value: _rememberMe,
            onChanged: (v) {
              setState(() => _rememberMe = v!);
            },
          ),
          Text('تذكرني'.tr(), style: TextStyle(fontSize: 14.sp)),
        ],
      ),
      TextButton(
        onPressed: () {},
        child: Text(
          'نسيت كلمة المرور؟',
          style: TextStyle(fontSize: 14.sp),
        ),
      ),
    ],
  );
}

Widget _buildLoginButton() {
  return SizedBox(
    height: 50.h,
    child: ElevatedButton(
      onPressed: () async {
        if (_formKey.currentState!.validate()) {
          await context.read<GenerateCodeCubit>().generateCode(
            phoneNumber: _phoneController.text,
          );
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0274C6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      child: Text(
        'تسجيل الدخول',
        style: TextStyle(fontSize: 16.sp),
      ),
    ),
  );
}

Widget _buildRegisterRow() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text('ليس لديك حساب؟'.tr(), style: TextStyle(fontSize: 14.sp)),
      TextButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RegisterPage()),
          );
        },
        child: Text(
          'إنشاء حساب',
          style: TextStyle(fontSize: 14.sp),
        ),
      ),
    ],
  );
}*/
/// Original ui for Login Page
/*class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  Future<void> getCurrentLocation() async {
    // 1️⃣ تأكد إن الـ GPS شغال
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Fluttertoast.showToast(
        msg: "من فضلك فعّل GPS".tr(),
      );
      return;
    }

    // 2️⃣ check permission
    LocationPermission permission = await Geolocator.checkPermission();

    // 3️⃣ اطلب permission لو مرفوض
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // 4️⃣ لو المستخدم رفض تاني
    if (permission == LocationPermission.denied) {
      Fluttertoast.showToast(
        msg: "تم رفض صلاحية الموقع".tr(),
      );
      return;
    }

    // 5️⃣ لو رفض نهائي (Don't ask again)
    if (permission == LocationPermission.deniedForever) {
      Fluttertoast.showToast(
        msg: "من فضلك فعّل الموقع من الإعدادات".tr(),
      );

      await Geolocator.openAppSettings(); // 🔥 مهم
      return;
    }
    // 6️⃣ خلاص كده نجيب الموقع بأمان
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _currentPosition = position;
    });
  }
  // String? uploadedImageUrl;

  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  Position? _currentPosition;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //  final imageUrl = context.watch<UploadImageCubit>().uploadedUrl;
    return MultiBlocListener(
      listeners: [

        BlocListener<UploadImageCubit, UploadImageState>(
          listener: (context, state) {
            if (state is UploadImageSuccess) {
              //  uploadedImageUrl = state.imageUrl;

            }
          },
        ),
        BlocListener<GenerateCodeCubit, GenerateCodeState>(
            listener: (context, state) async {
              /// ==========================
              /// SUCCESS
              /// ==========================
              if (state is GenerateCodeSuccess) {
                /// get location if null
                if (_currentPosition == null) {
                  await getCurrentLocation();
                }

                /// still null after request
                if (_currentPosition == null) {
                  Fluttertoast.showToast(
                    msg: "لا يمكن تسجيل الدخول خارج الموقع المحدد لك ".tr(),
                    backgroundColor: Colors.red,
                    textColor: Colors.white,
                  );
                  return;
                }

                final double lat = _currentPosition!.latitude;
                final double lng = _currentPosition!.longitude;

                /// get uploaded image
                final imageUrl =
                    context.read<UploadImageCubit>().uploadedUrl;

                if (imageUrl == null || imageUrl.isEmpty) {
                  Fluttertoast.showToast(
                    msg: "من فضلك ارفع الصورة أولاً".tr(),
                    backgroundColor: Colors.red,
                    textColor: Colors.white,
                  );
                  return;
                }

                /// ==========================
                /// BUILD MODEL
                /// ==========================
                final model = VerifyDeliveryCodeInputModel(
                  imageUrl: imageUrl,
                  latitude: lat,
                  longitude: lng,
                  phoneNumber: _phoneController.text.trim(),
                  code: state.code,
                );

                /// ==========================
                /// PRINT FULL INPUT MODEL
                /// ==========================
                debugPrint(
                    "🧾 VERIFY DELIVERY INPUT MODEL START =========");

                debugPrint("Phone Number => ${model.phoneNumber}");
                debugPrint("Code => ${model.code}");
                debugPrint("Image URL => ${model.imageUrl}");
                debugPrint("Latitude => ${model.latitude}");
                debugPrint("Longitude => ${model.longitude}");

                debugPrint("FULL JSON => ${model.toJson()}");

                debugPrint(
                    "🧾 VERIFY DELIVERY INPUT MODEL END =========");

                /// ==========================
                /// SEND REQUEST
                /// ==========================
                context.read<VerifyDeliveryCodeCubit>().verifyCode(
                  verifyCodeInputModel: model,
                );
              }

              /// ==========================
              /// FAILURE
              /// ==========================
              else if (state is GenerateCodeFailure) {
                Fluttertoast.showToast(
                  msg: state.errorMessage,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                );
              }
            }
        ),
        BlocListener<VerifyDeliveryCodeCubit, VerifyDeliveryCodeState>(
          listener: (context, state) async {
            if (state is VerifyDeliveryCodeSuccess) {
              await CacheHelper.put(
                key: Constants.tokenKey,
                value: state.token,
              );
              DioHelper.setToken(state.token); // 🔥 ADD THIS
              Fluttertoast.showToast(
                msg: "تم تسجيل الدخول بنجاح".tr(),
                backgroundColor: Colors.green,
                textColor: Colors.white,
              );

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
            } else if (state is VerifyDeliveryCodeFailure) {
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
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                /// 🔹 Header
                const LoginHeader(),

                SizedBox(height: 20.h),

                /// 🔹 Form
                Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Form(
                      key: _formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          /* LoginHeader(),

                        SizedBox(height: 20.h),*/
                          SizedBox(height: 20.h),

                          PhoneField(controller: _phoneController),

                          SizedBox(height: 16.h),

                          PasswordField(controller: _passwordController),

                          SizedBox(height: 12.h),

                          RememberRow(
                            value: _rememberMe,
                            onChanged: (v) => setState(() => _rememberMe = v),
                            onForgot: () {},
                          ),

                          const UploadImageSection(),

                          SizedBox(height: 20.h),
                          BlocBuilder<UploadImageCubit, UploadImageState>(
                            builder: (context, state) {
                              final cubit = context.watch<UploadImageCubit>();

                              final isLoading = state is UploadImageLoading;
                              final isImageValid = cubit.selectedImage != null;

                              return SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: LoginButton(
                                  onPressed: (!isImageValid || isLoading)
                                      ? null
                                      : () async {
                                    if (_formKey.currentState!.validate()) {

                                      /// 🔥 upload
                                      // await cubit.uploadImage();

                                      /// 🔥 next step
                                      await context.read<GenerateCodeCubit>().generateCode(
                                        phoneNumber: _phoneController.text,
                                      );
                                    }
                                  }, isLoading: isLoading,
                                  /* style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0274C6),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),*/

                                ),
                              );
                            },
                          ),
                          /*BlocBuilder<UploadImageCubit, UploadImageState>(
                          builder: (context, state) {
                            final cubit = context.watch<UploadImageCubit>();
                            if (state is UploadImageLoading) {
                              return Center(child: const CircularProgressIndicator());
                            }
                            final isImageValid = cubit.selectedImage != null; // ✅ هنا التعديل

                            return LoginButton(
                              onPressed: !isImageValid
                                  ? null
                                  : () async {
                                if (_formKey.currentState!.validate()) {

                                  /// 🔥 اعمل upload هنا
                                  await cubit.uploadImage();

                                  /// بعد الرفع كمل باقي الفلو
                                  await context.read<GenerateCodeCubit>().generateCode(
                                    phoneNumber: _phoneController.text,
                                  );
                                }
                              },
                            );
                          },
                        ),*/
                          /*BlocBuilder<UploadImageCubit, UploadImageState>(
                          builder: (context, state) {
                            final imageUrl =
                                context.watch<UploadImageCubit>().uploadedUrl;

                            final isImageValid =
                                imageUrl != null && imageUrl.isNotEmpty;

                            return LoginButton(
                              onPressed: !isImageValid
                                  ? null
                                  : () async {
                                if (_formKey.currentState!.validate()) {
                                  await context
                                      .read<GenerateCodeCubit>()
                                      .generateCode(
                                    phoneNumber: _phoneController.text,
                                  );
                                }
                              },
                            );
                          },
                        ),*/
                          /*BlocBuilder<UploadImageCubit, UploadImageState>(
                          builder: (context, state) {
                            final imageUrl = context.watch<UploadImageCubit>().uploadedUrl;

                            final isImageValid = imageUrl != null && imageUrl.isNotEmpty;

                            return LoginButton(
                              onPressed: !isImageValid
                                  ? null
                                  : () async {
                                if (_formKey.currentState!.validate()) {
                                  await context.read<GenerateCodeCubit>().generateCode(
                                    phoneNumber: _phoneController.text,
                                  );
                                }
                              },
                            );
                          },
                        ),*/

                          SizedBox(height: 20.h),
                          /*
                        RegisterRow(
                          onRegister: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const RegisterPage()),
                            );
                          },
                        ),*/
                        ],
                      )

                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


}*/
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  Future<void> getCurrentLocation() async {
    // 1️⃣ تأكد إن الـ GPS شغال
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Fluttertoast.showToast(msg: "من فضلك فعّل GPS".tr());
      return;
    }

    // 2️⃣ check permission
    LocationPermission permission = await Geolocator.checkPermission();

    // 3️⃣ اطلب permission لو مرفوض
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // 4️⃣ لو المستخدم رفض تاني
    if (permission == LocationPermission.denied) {
      Fluttertoast.showToast(msg: "تم رفض صلاحية الموقع".tr());
      return;
    }

    // 5️⃣ لو رفض نهائي (Don't ask again)
    if (permission == LocationPermission.deniedForever) {
      Fluttertoast.showToast(msg: "من فضلك فعّل الموقع من الإعدادات".tr());

      await Geolocator.openAppSettings(); // 🔥 مهم
      return;
    }
    // 6️⃣ خلاص كده نجيب الموقع بأمان
    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _currentPosition = position;
    });
  }
  // String? uploadedImageUrl;

  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _rememberMe = false;

  Position? _currentPosition;
  @override
  void initState() {
    super.initState();
    // On iOS the OTP screen requests location when it actually needs it.
    if (!Platform.isIOS) getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    //  final imageUrl = context.watch<UploadImageCubit>().uploadedUrl;
    return MultiBlocListener(
      listeners: [
        BlocListener<UploadImageCubit, UploadImageState>(
          listener: (context, state) {
            if (state is UploadImageSuccess) {
              //  uploadedImageUrl = state.imageUrl;
            }
          },
        ),
        BlocListener<GenerateCodeCubit, GenerateCodeState>(
          listener: (context, state) async {
            /// ==========================
            /// SUCCESS
            /// ==========================
            if (state is GenerateCodeSuccess) {
              // مهم: شاشة الدخول بتبعت الكود فقط (GenerateCode) وبعدها تفتح
              // شاشة إدخال الكود. التحقق (VerifyDeliveryCode) بيتنادى من
              // DeliveryOtpScreen بعد ما المندوب يدخل الكود بنفسه.
              // النداء القديم هنا كان بيبعت كودًا فاضيًا (الكود بقى يوصل
              // واتساب ومش بيرجع في الـ response) فيرد السيرفر InValid Params
              // قبل ما المستخدم يشوف شاشة الـ OTP أصلاً.
              final imageUrl = context.read<UploadImageCubit>().uploadedUrl;

              if (imageUrl == null || imageUrl.isEmpty) {
                Fluttertoast.showToast(
                  msg: "من فضلك ارفع الصورة أولاً".tr(),
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                );
                return;
              }

              if (!(ModalRoute.of(context)?.isCurrent ?? false)) return;

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DeliveryOtpScreen(
                    phoneNumber: _phoneController.text.trim(),
                    imageUrl: imageUrl,
                    // نمسح الصورة من الـ cubit بعد نجاح الدخول فقط، عشان
                    // مايفضلش ملف قديم معلّق للجلسة اللي بعدها.
                    onLoginSuccess: () {
                      if (mounted) {
                        context.read<UploadImageCubit>().clear();
                      }
                    },
                  ),
                ),
              );
            }
            /// ==========================
            /// FAILURE
            /// ==========================
            else if (state is GenerateCodeFailure) {
              Fluttertoast.showToast(
                msg: state.errorMessage,
                backgroundColor: Colors.red,
                textColor: Colors.white,
              );
            }
          },
        ),
        // ملاحظة معمارية: نجاح/فشل VerifyDeliveryCode بيتعامل معاه داخل
        // DeliveryOtpScreen وحدها (حفظ التوكن + الانتقال للرئيسية)، عشان
        // مايحصلش تنفيذ مزدوج لنفس الحدث.
      ],
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                /// 🔹 Header
                const LoginHeader(),

                SizedBox(height: 20.h),

                /// 🔹 Form
                Padding(
                  padding: EdgeInsets.all(20.w),
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        /* LoginHeader(),

                        SizedBox(height: 20.h),*/
                        SizedBox(height: 20.h),

                        PhoneField(controller: _phoneController),

                        /*SizedBox(height: 16.h),

                        PasswordField(controller: _passwordController),*/
                        SizedBox(height: 12.h),

                        RememberRow(
                          value: _rememberMe,
                          onChanged: (v) => setState(() => _rememberMe = v),
                          onForgot: () {},
                        ),

                        const UploadImageSection(),

                        SizedBox(height: 20.h),
                        BlocBuilder<UploadImageCubit, UploadImageState>(
                          builder: (context, state) {
                            final cubit = context.watch<UploadImageCubit>();

                            final isLoading = state is UploadImageLoading;
                            final isImageValid =
                                cubit.uploadedUrl != null &&
                                cubit.uploadedUrl!.isNotEmpty;

                            return SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: LoginButton(
                                onPressed:
                                    (!isImageValid || isLoading)
                                        ? null
                                        : () async {
                                          if (_formKey.currentState!
                                              .validate()) {
                                            /// 🔥 upload
                                            // await cubit.uploadImage();

                                            /// 🔥 next step
                                            await context
                                                .read<GenerateCodeCubit>()
                                                .generateCode(
                                                  phoneNumber:
                                                      _phoneController.text,
                                                );
                                          }
                                        },
                                isLoading: isLoading,

                                /* style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0274C6),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),*/
                              ),
                            );
                          },
                        ),
                        /*BlocBuilder<UploadImageCubit, UploadImageState>(
                          builder: (context, state) {
                            final cubit = context.watch<UploadImageCubit>();
                            if (state is UploadImageLoading) {
                              return Center(child: const CircularProgressIndicator());
                            }
                            final isImageValid = cubit.selectedImage != null; // ✅ هنا التعديل

                            return LoginButton(
                              onPressed: !isImageValid
                                  ? null
                                  : () async {
                                if (_formKey.currentState!.validate()) {

                                  /// 🔥 اعمل upload هنا
                                  await cubit.uploadImage();

                                  /// بعد الرفع كمل باقي الفلو
                                  await context.read<GenerateCodeCubit>().generateCode(
                                    phoneNumber: _phoneController.text,
                                  );
                                }
                              },
                            );
                          },
                        ),*/
                        /*BlocBuilder<UploadImageCubit, UploadImageState>(
                          builder: (context, state) {
                            final imageUrl =
                                context.watch<UploadImageCubit>().uploadedUrl;

                            final isImageValid =
                                imageUrl != null && imageUrl.isNotEmpty;

                            return LoginButton(
                              onPressed: !isImageValid
                                  ? null
                                  : () async {
                                if (_formKey.currentState!.validate()) {
                                  await context
                                      .read<GenerateCodeCubit>()
                                      .generateCode(
                                    phoneNumber: _phoneController.text,
                                  );
                                }
                              },
                            );
                          },
                        ),*/
                        /*BlocBuilder<UploadImageCubit, UploadImageState>(
                          builder: (context, state) {
                            final imageUrl = context.watch<UploadImageCubit>().uploadedUrl;

                            final isImageValid = imageUrl != null && imageUrl.isNotEmpty;

                            return LoginButton(
                              onPressed: !isImageValid
                                  ? null
                                  : () async {
                                if (_formKey.currentState!.validate()) {
                                  await context.read<GenerateCodeCubit>().generateCode(
                                    phoneNumber: _phoneController.text,
                                  );
                                }
                              },
                            );
                          },
                        ),*/

                        SizedBox(height: 20.h),
                        /*
                        RegisterRow(
                          onRegister: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const RegisterPage()),
                            );
                          },
                        ),*/
                      ],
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
