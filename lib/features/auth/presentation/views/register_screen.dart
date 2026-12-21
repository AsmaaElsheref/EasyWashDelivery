/*
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:easy_washing_user/feature/auth/data/models/user_model.dart';
import 'package:easy_washing_user/feature/auth/presentation/manager/sign_up_cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'dart:math';
import 'package:flutter/material.dart';

import '../../../../core/constants/constants.dart';
import '../../../../core/data_provider/local/cache_helper.dart';
import '../../../../core/data_provider/remote/dio_helper.dart';
import '../manager/sign_up_cubit/sign_up_state.dart';

/*class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _acceptTerms = false;
  String generatedUserId = '';  // Variable to hold the generated random user ID

  // Generate Random String
  String generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random random = Random();

    return List.generate(length, (index) => chars[random.nextInt(chars.length)]).join();
  }

  // Print SignUpModel Details
  void printSignUpModel(SignUpModel model) {
    print("SignUpModel Details:");
    print("ID: ${model.id}");
    print("User ID: ${model.userId}");
    print("Name: ${model.name}");
    print("Family Name: ${model.familyName}");
    print("Phone Number: ${model.phoneNumber}");
    print("Email: ${model.email}");
    print("Password: ${model.password}");
    print("Gender: ${model.gender}");
    print("Image URL: ${model.imageUrl}");
    print("Wallet Balance: ${model.walletBalance}");
    print("Orders Total Number: ${model.ordersTotalNumber}");
    print("Total Loyalty Points: ${model.totalLoyaltyPointsNumber}");
    print("Shopping Cart: ${model.shoppingCart}");
    print("Addresses: ${model.addresses}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF2174bb).withOpacity(0.9),
              const Color(0xff64adec).withOpacity(0.8),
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
                  // Header
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.arrow_left, color: Colors.white),
                      ),
                      Expanded(
                        child: Text(
                          "إنشاء حساب جديد",
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Tajawal',
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      "انضم إلينا واستمتع بجميع الخدمات",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Registration Form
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
                            _buildFormField(
                              controller: _phoneController,
                              label: "رقم الهاتف",
                              icon: Icons.phone,
                              keyboardType: TextInputType.phone,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى إدخال رقم الهاتف";
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 16),

                            // Generate Random User ID Button
                            Row(
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      generatedUserId = generateRandomString(12); // Generate 12-character user ID
                                    });
                                  },
                                  child: Text("توليد معرف مستخدم عشوائي"),
                                ),
                                SizedBox(width: 10),
                                Text("معرف المستخدم: $generatedUserId"),
                              ],
                            ),

                            // Terms & Conditions
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Checkbox(
                                  value: _acceptTerms,
                                  onChanged: (value) {
                                    setState(() {
                                      _acceptTerms = value!;
                                    });
                                  },
                                  activeColor: Theme.of(context).primaryColor,
                                ),
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      style: TextStyle(color: Colors.grey[700]),
                                      children: [
                                        TextSpan(text: "أوافق على "),
                                        TextSpan(
                                          text: "الشروط والأحكام",
                                          style: TextStyle(
                                            color: Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        TextSpan(text: " و"),
                                        TextSpan(
                                          text: "سياسة الخصوصية",
                                          style: TextStyle(
                                            color: Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Register Button
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: _acceptTerms ? () async {
                                if (_formKey.currentState!.validate()) {
                                  final signUpModel = SignUpModel(
                                    id: 0,
                                    // generatedUserId.isNotEmpty ? generatedUserId : 'defaultUserId',
                                    userId: '' , // Use generated ID
                                    name: generateRandomString(7),
                                    familyName: generateRandomString(7),
                                    phoneNumber: _phoneController.text,
                                    email: generateRandomString(7)+'@easywash.com',
                                    password: generateRandomString(7),
                                    gender: 1,
                                    imageUrl: '',
                                    walletBalance: 0,
                                    ordersTotalNumber: 0,
                                    totalLoyaltyPointsNumber: 0,
                                    shoppingCart: ShoppingCart(
                                      id: 0,
                                      items: [],
                                      userId: 0,
                                      user: '',
                                    ),
                                    addresses: [],
                                  );

                                  // Log the SignUpModel details before passing to Cubit
                                  printSignUpModel(signUpModel);

                                  // Call the signUp method from the Cubit to process the data
                                  await context.read<SignUpCubit>().signUp(signUpModel: signUpModel);
                                }
                              } : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).primaryColor,
                                minimumSize: const Size(double.infinity, 56),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text("إنشاء حساب"),
                            ),

                            // Login Link
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("لديك حساب بالفعل؟"),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(context, '/login');
                                  },
                                  child: Text(
                                    "تسجيل الدخول",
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
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator,
    );
  }
}*/
/// Original Ui for Register Screen Before Screen Util
/*class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String generatedUserId = ''; // Variable to hold the generated random user ID
  bool _acceptTerms = false;

  String generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random random = Random();

    return List
        .generate(length, (index) => chars[random.nextInt(chars.length)])
        .join();
  }

  void printSignUpModel(UserModel model) {
    print("SignUpModel Details:");
    print("ID: ${model.id}");
    print("User ID: ${model.userId}");
    print("Name: ${model.name}");
    print("Family Name: ${model.familyName}");
    print("Phone Number: ${model.phoneNumber}");
    print("Email: ${model.email}");
    print("Password: ${model.password}");
    print("Gender: ${model.gender}");
    print("Image URL: ${model.imageUrl}");
    print("Wallet Balance: ${model.walletBalance}");
    print("Orders Total Number: ${model.ordersTotalNumber}");
    print("Total Loyalty Points: ${model.totalLoyaltyPointsNumber}");
    print("Shopping Cart: ${model.shoppingCart}");
    print("Addresses: ${model.addresses}");
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state is SignUpLoading) {
            // Show loading state, usually done inside a `BlocBuilder`
          } else if (state is SignUpSuccess) {
            // Show success message and navigate to the home screen
            Fluttertoast.showToast(
              msg: "تم إنشاء الحساب بنجاح".tr(),
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.green,
              textColor: Colors.white,
            );

            // Navigate to HomeScreen
            Navigator.pushReplacementNamed(context, '/home');
          } else if (state is SignUpFailure) {
            // Show error message if the sign-up fails
            Fluttertoast.showToast(
              msg: state.errMessage,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.red,
              textColor: Colors.white,
            );
          }
        },
        child: Scaffold(
            body: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF2174bb).withOpacity(0.9),
                    const Color(0xff64adec).withOpacity(0.8),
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
                        // Header
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Iconsax.arrow_left_2,
                                  color: Colors.white),
                            ),
                            Expanded(
                              child: Text(
                                "إنشاء حساب جديد".tr(),
                                //  ''
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Tajawal',
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            const SizedBox(width: 48), // للتوازن
                          ],
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            "انضم إلينا واستمتع بجميع الخدمات".tr(),
                            // 'انضم إلينا واستمتع بجميع الخدمات'
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Registration Form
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
                                  // Name Input
                                  // _buildFormField(
                                  //   controller: _nameController,
                                  //   label: 'الاسم الكامل',
                                  //   icon: Iconsax.user,
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'يرجى إدخال الاسم الكامل';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  // SizedBox(height: 16),
                                  //
                                  // // Email Input
                                  // _buildFormField(
                                  //   controller: _emailController,
                                  //   label: 'البريد الإلكتروني',
                                  //   icon: Iconsax.sms,
                                  //   keyboardType: TextInputType.emailAddress,
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'يرجى إدخال البريد الإلكتروني';
                                  //     }
                                  //     if (!value.contains('@')) {
                                  //       return 'بريد إلكتروني غير صالح';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  // SizedBox(height: 16),

                                  // Phone Input
                                  _buildFormField(
                                    controller: _phoneController,
                                    //  'رقم الهاتف'
                                    label: "رقم الهاتف".tr(),
                                    icon: Iconsax.mobile,
                                    keyboardType: TextInputType.phone,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        // 'يرجى إدخال رقم الهاتف'
                                        return "يرجى إدخال رقم الهاتف".tr();
                                      }
                                      return null;
                                    },
                                  ),
                                  // SizedBox(height: 16),
                                  //
                                  // // Password Input
                                  // _buildFormField(
                                  //   controller: _passwordController,
                                  //   label: 'كلمة المرور',
                                  //   icon: Iconsax.lock,
                                  //   isPassword: true,
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'يرجى إدخال كلمة المرور';
                                  //     }
                                  //     if (value.length < 6) {
                                  //       return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  // SizedBox(height: 16),
                                  //
                                  // // Confirm Password Input
                                  // _buildFormField(
                                  //   controller: _confirmPasswordController,
                                  //   label: 'تأكيد كلمة المرور',
                                  //   icon: Iconsax.lock_1,
                                  //   isPassword: true,
                                  //   validator: (value) {
                                  //     if (value != _passwordController.text) {
                                  //       return 'كلمات المرور غير متطابقة';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),

                                  // Terms & Conditions
                                  const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      Checkbox(
                                        value: _acceptTerms,
                                        onChanged: (value) {
                                          setState(() {
                                            _acceptTerms = value!;
                                          });
                                        },
                                        activeColor: Theme
                                            .of(context)
                                            .primaryColor,
                                      ),
                                      Expanded(
                                        child: RichText(
                                          text: TextSpan(
                                            style: TextStyle(
                                                color: Colors.grey[700]),
                                            children: [
                                              //  'أوافق على '
                                              TextSpan(text: "أوافق على ".tr()),
                                              TextSpan(
                                                // 'الشروط والأحكام'
                                                text: "الشروط والأحكام".tr(),
                                                style: TextStyle(
                                                  color: Theme
                                                      .of(context)
                                                      .primaryColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              // ' و'
                                              TextSpan(text: " و".tr()),
                                              TextSpan(
                                                // 'سياسة الخصوصية'
                                                text: "سياسة الخصوصية".tr(),
                                                style: TextStyle(
                                                  color: Theme
                                                      .of(context)
                                                      .primaryColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Register Button
                                  const SizedBox(height: 24),
                                  ElevatedButton(
                                    onPressed: _acceptTerms ? () async {
                                      if (_formKey.currentState!.validate()) {
                                        final signUpModel = UserModel(
                                          id: 0,
                                          userId: '',
                                          // Use generated ID
                                          name: generateRandomString(7),
                                          familyName: generateRandomString(7),
                                          phoneNumber: _phoneController.text,
                                          email: generateRandomString(7) +
                                              '@easywash.com',
                                          password: generateRandomString(7),
                                          gender: 1,
                                          imageUrl: '',
                                          walletBalance: 0,
                                          ordersTotalNumber: 0,
                                          totalLoyaltyPointsNumber: 0,
                                          shoppingCart: ShoppingCart(
                                              id: 0,
                                              items: [],
                                              userId: 0,
                                              user: generateRandomString(7),
                                              totalPrice: 0
                                          ),
                                          addresses: [],
                                          orders: [],
                                          userCoupons: [],
                                          laundry: '',
                                          laundryId: null,
                                          favouriteLaundries:[],
                                          ratings:[],
                                          favouritePieces: [],
                                          branch:'' ,
                                          branchId:null ,
                                        );
                                        // Log the SignUpModel details before passing to Cubit
                                        printSignUpModel(signUpModel);

                                        // Call the signUp method from the Cubit to process the data
                                        await context
                                            .read<SignUpCubit>()
                                            .signUp(signUpModel: signUpModel);
                                      }
                                      /*if (_formKey.currentState!.validate()) {
                                    // Create a new SignUpModel with the data from the form

                                    final signUpModel = SignUpModel(
                                      id: 0,
                                      userId: '',
                                      name: '',
                                      familyName: '',
                                      phoneNumber: _phoneController.text,
                                      email: 'fadyghazy2015@gmail.com',
                                      password: 'Fc@2020',
                                      gender: 1,
                                      imageUrl: '',
                                      walletBalance: 1000,
                                      ordersTotalNumber: 2,
                                      totalLoyaltyPointsNumber: 4,
                                      shoppingCart: ShoppingCart(
                                          id: 0,
                                          items: [],
                                          userId: 0,
                                          user: ''
                                      ),
                                      addresses: [],
                                    );

                                    // Log the SignUpModel details before passing to Cubit
                                    printSignUpModel(signUpModel);

                                    // Call the signUp method from the Cubit to process the data
                                    await context.read<SignUpCubit>().signUp(signUpModel: signUpModel);

                                    // await _register(); // If you have a register method
                                  }*/
                                      /* : null

                                onPressed: _acceptTerms ? () async {
                                if (_formKey.currentState!.validate()) {

                                  await context.read<SignUpCubit>().signUp(signUpModel: SignUpModel(
                                      id:0,
                                      userId:'',
                                      name:'',
                                      familyName:'',
                                      phoneNumber:_phoneController.text,
                                      email:'fadyghazy2015@gmail.com',
                                      password:'Fc@2020',
                                      gender:1,
                                      imageUrl:'',
                                      walletBalance:1000,
                                      ordersTotalNumber:2,
                                      totalLoyaltyPointsNumber:4,
                                      shoppingCart:ShoppingCart(
                                          id:0,items:[],userId:0, user:''
                                      ),
                                      addresses:[]
                                  ));

                                  // await _register();
                                }
                              }*/
                                    } : null,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Theme
                                          .of(context)
                                          .primaryColor,
                                      minimumSize: const Size(
                                          double.infinity, 56),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      "إنشاء حساب".tr(),
                                      // 'إنشاء حساب',
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),

                                  // Login Link
                                  const SizedBox(height: 24),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // 'لديك حساب بالفعل؟'
                                      Text("لديك حساب بالفعل؟".tr()),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pushReplacementNamed(
                                              context, '/login');
                                        },
                                        child: Text(
                                          // 'تسجيل الدخول'
                                          "تسجيل الدخول".tr(),
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Theme
                                                .of(context)
                                                .primaryColor,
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
            )));


  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  Future<void> _register() async {
    // API Logic هنا سيتم ربط الـ
    final userData = {
      'name': _nameController.text,
      'email': _emailController.text,
      'phone': _phoneController.text,
      'password': _passwordController.text,
    };

    // محاكاة API call
    await Future.delayed(Duration(seconds: 2));

    // بعد التسجيل، انتقل لشاشة OTP
    Navigator.pushReplacementNamed(
      context,
      '/otp',
      arguments: {
        'phone': _phoneController.text,
        'type': 'register',
      },
    );
  }
}*/
/// Original Ui for Register Screen Before Screen Util

import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:easy_washing_user/feature/auth/data/models/user_model.dart';
import 'package:easy_washing_user/feature/auth/presentation/manager/sign_up_cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'dart:math';
import 'package:flutter/material.dart';

import '../manager/sign_up_cubit/sign_up_state.dart';

/*class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _acceptTerms = false;
  String generatedUserId = '';  // Variable to hold the generated random user ID

  // Generate Random String
  String generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random random = Random();

    return List.generate(length, (index) => chars[random.nextInt(chars.length)]).join();
  }

  // Print SignUpModel Details
  void printSignUpModel(SignUpModel model) {
    print("SignUpModel Details:");
    print("ID: ${model.id}");
    print("User ID: ${model.userId}");
    print("Name: ${model.name}");
    print("Family Name: ${model.familyName}");
    print("Phone Number: ${model.phoneNumber}");
    print("Email: ${model.email}");
    print("Password: ${model.password}");
    print("Gender: ${model.gender}");
    print("Image URL: ${model.imageUrl}");
    print("Wallet Balance: ${model.walletBalance}");
    print("Orders Total Number: ${model.ordersTotalNumber}");
    print("Total Loyalty Points: ${model.totalLoyaltyPointsNumber}");
    print("Shopping Cart: ${model.shoppingCart}");
    print("Addresses: ${model.addresses}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF2174bb).withOpacity(0.9),
              const Color(0xff64adec).withOpacity(0.8),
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
                  // Header
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.arrow_left, color: Colors.white),
                      ),
                      Expanded(
                        child: Text(
                          "إنشاء حساب جديد",
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Tajawal',
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      "انضم إلينا واستمتع بجميع الخدمات",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Registration Form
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
                            _buildFormField(
                              controller: _phoneController,
                              label: "رقم الهاتف",
                              icon: Icons.phone,
                              keyboardType: TextInputType.phone,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى إدخال رقم الهاتف";
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 16),

                            // Generate Random User ID Button
                            Row(
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      generatedUserId = generateRandomString(12); // Generate 12-character user ID
                                    });
                                  },
                                  child: Text("توليد معرف مستخدم عشوائي"),
                                ),
                                SizedBox(width: 10),
                                Text("معرف المستخدم: $generatedUserId"),
                              ],
                            ),

                            // Terms & Conditions
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Checkbox(
                                  value: _acceptTerms,
                                  onChanged: (value) {
                                    setState(() {
                                      _acceptTerms = value!;
                                    });
                                  },
                                  activeColor: Theme.of(context).primaryColor,
                                ),
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      style: TextStyle(color: Colors.grey[700]),
                                      children: [
                                        TextSpan(text: "أوافق على "),
                                        TextSpan(
                                          text: "الشروط والأحكام",
                                          style: TextStyle(
                                            color: Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        TextSpan(text: " و"),
                                        TextSpan(
                                          text: "سياسة الخصوصية",
                                          style: TextStyle(
                                            color: Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Register Button
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: _acceptTerms ? () async {
                                if (_formKey.currentState!.validate()) {
                                  final signUpModel = SignUpModel(
                                    id: 0,
                                    // generatedUserId.isNotEmpty ? generatedUserId : 'defaultUserId',
                                    userId: '' , // Use generated ID
                                    name: generateRandomString(7),
                                    familyName: generateRandomString(7),
                                    phoneNumber: _phoneController.text,
                                    email: generateRandomString(7)+'@easywash.com',
                                    password: generateRandomString(7),
                                    gender: 1,
                                    imageUrl: '',
                                    walletBalance: 0,
                                    ordersTotalNumber: 0,
                                    totalLoyaltyPointsNumber: 0,
                                    shoppingCart: ShoppingCart(
                                      id: 0,
                                      items: [],
                                      userId: 0,
                                      user: '',
                                    ),
                                    addresses: [],
                                  );

                                  // Log the SignUpModel details before passing to Cubit
                                  printSignUpModel(signUpModel);

                                  // Call the signUp method from the Cubit to process the data
                                  await context.read<SignUpCubit>().signUp(signUpModel: signUpModel);
                                }
                              } : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).primaryColor,
                                minimumSize: const Size(double.infinity, 56),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text("إنشاء حساب"),
                            ),

                            // Login Link
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("لديك حساب بالفعل؟"),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(context, '/login');
                                  },
                                  child: Text(
                                    "تسجيل الدخول",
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
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator,
    );
  }
}*/
/// Original Ui for Register Screen Before Screen Util
/*class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String generatedUserId = ''; // Variable to hold the generated random user ID
  bool _acceptTerms = false;

  String generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random random = Random();

    return List
        .generate(length, (index) => chars[random.nextInt(chars.length)])
        .join();
  }

  void printSignUpModel(UserModel model) {
    print("SignUpModel Details:");
    print("ID: ${model.id}");
    print("User ID: ${model.userId}");
    print("Name: ${model.name}");
    print("Family Name: ${model.familyName}");
    print("Phone Number: ${model.phoneNumber}");
    print("Email: ${model.email}");
    print("Password: ${model.password}");
    print("Gender: ${model.gender}");
    print("Image URL: ${model.imageUrl}");
    print("Wallet Balance: ${model.walletBalance}");
    print("Orders Total Number: ${model.ordersTotalNumber}");
    print("Total Loyalty Points: ${model.totalLoyaltyPointsNumber}");
    print("Shopping Cart: ${model.shoppingCart}");
    print("Addresses: ${model.addresses}");
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state is SignUpLoading) {
            // Show loading state, usually done inside a `BlocBuilder`
          } else if (state is SignUpSuccess) {
            // Show success message and navigate to the home screen
            Fluttertoast.showToast(
              msg: "تم إنشاء الحساب بنجاح".tr(),
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.green,
              textColor: Colors.white,
            );

            // Navigate to HomeScreen
            Navigator.pushReplacementNamed(context, '/home');
          } else if (state is SignUpFailure) {
            // Show error message if the sign-up fails
            Fluttertoast.showToast(
              msg: state.errMessage,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.red,
              textColor: Colors.white,
            );
          }
        },
        child: Scaffold(
            body: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF2174bb).withOpacity(0.9),
                    const Color(0xff64adec).withOpacity(0.8),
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
                        // Header
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Iconsax.arrow_left_2,
                                  color: Colors.white),
                            ),
                            Expanded(
                              child: Text(
                                "إنشاء حساب جديد".tr(),
                                //  ''
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Tajawal',
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            const SizedBox(width: 48), // للتوازن
                          ],
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            "انضم إلينا واستمتع بجميع الخدمات".tr(),
                            // 'انضم إلينا واستمتع بجميع الخدمات'
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Registration Form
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
                                  // Name Input
                                  // _buildFormField(
                                  //   controller: _nameController,
                                  //   label: 'الاسم الكامل',
                                  //   icon: Iconsax.user,
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'يرجى إدخال الاسم الكامل';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  // SizedBox(height: 16),
                                  //
                                  // // Email Input
                                  // _buildFormField(
                                  //   controller: _emailController,
                                  //   label: 'البريد الإلكتروني',
                                  //   icon: Iconsax.sms,
                                  //   keyboardType: TextInputType.emailAddress,
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'يرجى إدخال البريد الإلكتروني';
                                  //     }
                                  //     if (!value.contains('@')) {
                                  //       return 'بريد إلكتروني غير صالح';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  // SizedBox(height: 16),

                                  // Phone Input
                                  _buildFormField(
                                    controller: _phoneController,
                                    //  'رقم الهاتف'
                                    label: "رقم الهاتف".tr(),
                                    icon: Iconsax.mobile,
                                    keyboardType: TextInputType.phone,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        // 'يرجى إدخال رقم الهاتف'
                                        return "يرجى إدخال رقم الهاتف".tr();
                                      }
                                      return null;
                                    },
                                  ),
                                  // SizedBox(height: 16),
                                  //
                                  // // Password Input
                                  // _buildFormField(
                                  //   controller: _passwordController,
                                  //   label: 'كلمة المرور',
                                  //   icon: Iconsax.lock,
                                  //   isPassword: true,
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'يرجى إدخال كلمة المرور';
                                  //     }
                                  //     if (value.length < 6) {
                                  //       return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  // SizedBox(height: 16),
                                  //
                                  // // Confirm Password Input
                                  // _buildFormField(
                                  //   controller: _confirmPasswordController,
                                  //   label: 'تأكيد كلمة المرور',
                                  //   icon: Iconsax.lock_1,
                                  //   isPassword: true,
                                  //   validator: (value) {
                                  //     if (value != _passwordController.text) {
                                  //       return 'كلمات المرور غير متطابقة';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),

                                  // Terms & Conditions
                                  const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      Checkbox(
                                        value: _acceptTerms,
                                        onChanged: (value) {
                                          setState(() {
                                            _acceptTerms = value!;
                                          });
                                        },
                                        activeColor: Theme
                                            .of(context)
                                            .primaryColor,
                                      ),
                                      Expanded(
                                        child: RichText(
                                          text: TextSpan(
                                            style: TextStyle(
                                                color: Colors.grey[700]),
                                            children: [
                                              //  'أوافق على '
                                              TextSpan(text: "أوافق على ".tr()),
                                              TextSpan(
                                                // 'الشروط والأحكام'
                                                text: "الشروط والأحكام".tr(),
                                                style: TextStyle(
                                                  color: Theme
                                                      .of(context)
                                                      .primaryColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              // ' و'
                                              TextSpan(text: " و".tr()),
                                              TextSpan(
                                                // 'سياسة الخصوصية'
                                                text: "سياسة الخصوصية".tr(),
                                                style: TextStyle(
                                                  color: Theme
                                                      .of(context)
                                                      .primaryColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Register Button
                                  const SizedBox(height: 24),
                                  ElevatedButton(
                                    onPressed: _acceptTerms ? () async {
                                      if (_formKey.currentState!.validate()) {
                                        final signUpModel = UserModel(
                                          id: 0,
                                          userId: '',
                                          // Use generated ID
                                          name: generateRandomString(7),
                                          familyName: generateRandomString(7),
                                          phoneNumber: _phoneController.text,
                                          email: generateRandomString(7) +
                                              '@easywash.com',
                                          password: generateRandomString(7),
                                          gender: 1,
                                          imageUrl: '',
                                          walletBalance: 0,
                                          ordersTotalNumber: 0,
                                          totalLoyaltyPointsNumber: 0,
                                          shoppingCart: ShoppingCart(
                                              id: 0,
                                              items: [],
                                              userId: 0,
                                              user: generateRandomString(7),
                                              totalPrice: 0
                                          ),
                                          addresses: [],
                                          orders: [],
                                          userCoupons: [],
                                          laundry: '',
                                          laundryId: null,
                                          favouriteLaundries:[],
                                          ratings:[],
                                          favouritePieces: [],
                                          branch:'' ,
                                          branchId:null ,
                                        );
                                        // Log the SignUpModel details before passing to Cubit
                                        printSignUpModel(signUpModel);

                                        // Call the signUp method from the Cubit to process the data
                                        await context
                                            .read<SignUpCubit>()
                                            .signUp(signUpModel: signUpModel);
                                      }
                                      /*if (_formKey.currentState!.validate()) {
                                    // Create a new SignUpModel with the data from the form

                                    final signUpModel = SignUpModel(
                                      id: 0,
                                      userId: '',
                                      name: '',
                                      familyName: '',
                                      phoneNumber: _phoneController.text,
                                      email: 'fadyghazy2015@gmail.com',
                                      password: 'Fc@2020',
                                      gender: 1,
                                      imageUrl: '',
                                      walletBalance: 1000,
                                      ordersTotalNumber: 2,
                                      totalLoyaltyPointsNumber: 4,
                                      shoppingCart: ShoppingCart(
                                          id: 0,
                                          items: [],
                                          userId: 0,
                                          user: ''
                                      ),
                                      addresses: [],
                                    );

                                    // Log the SignUpModel details before passing to Cubit
                                    printSignUpModel(signUpModel);

                                    // Call the signUp method from the Cubit to process the data
                                    await context.read<SignUpCubit>().signUp(signUpModel: signUpModel);

                                    // await _register(); // If you have a register method
                                  }*/
                                      /* : null

                                onPressed: _acceptTerms ? () async {
                                if (_formKey.currentState!.validate()) {

                                  await context.read<SignUpCubit>().signUp(signUpModel: SignUpModel(
                                      id:0,
                                      userId:'',
                                      name:'',
                                      familyName:'',
                                      phoneNumber:_phoneController.text,
                                      email:'fadyghazy2015@gmail.com',
                                      password:'Fc@2020',
                                      gender:1,
                                      imageUrl:'',
                                      walletBalance:1000,
                                      ordersTotalNumber:2,
                                      totalLoyaltyPointsNumber:4,
                                      shoppingCart:ShoppingCart(
                                          id:0,items:[],userId:0, user:''
                                      ),
                                      addresses:[]
                                  ));

                                  // await _register();
                                }
                              }*/
                                    } : null,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Theme
                                          .of(context)
                                          .primaryColor,
                                      minimumSize: const Size(
                                          double.infinity, 56),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      "إنشاء حساب".tr(),
                                      // 'إنشاء حساب',
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),

                                  // Login Link
                                  const SizedBox(height: 24),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // 'لديك حساب بالفعل؟'
                                      Text("لديك حساب بالفعل؟".tr()),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pushReplacementNamed(
                                              context, '/login');
                                        },
                                        child: Text(
                                          // 'تسجيل الدخول'
                                          "تسجيل الدخول".tr(),
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Theme
                                                .of(context)
                                                .primaryColor,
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
            )));


  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  Future<void> _register() async {
    // API Logic هنا سيتم ربط الـ
    final userData = {
      'name': _nameController.text,
      'email': _emailController.text,
      'phone': _phoneController.text,
      'password': _passwordController.text,
    };

    // محاكاة API call
    await Future.delayed(Duration(seconds: 2));

    // بعد التسجيل، انتقل لشاشة OTP
    Navigator.pushReplacementNamed(
      context,
      '/otp',
      arguments: {
        'phone': _phoneController.text,
        'type': 'register',
      },
    );
  }
}*/
/*class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  bool _acceptTerms = false;

  String generateRandomString(int length) {
    const chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return List.generate(length, (index) => chars[random.nextInt(chars.length)])
        .join();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          Fluttertoast.showToast(
            msg: "تم إنشاء الحساب بنجاح".tr(),
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );

          Navigator.pushReplacementNamed(context, '/home');
        } else if (state is SignUpFailure) {
          Fluttertoast.showToast(
            msg: state.errMessage,
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFF2174bb).withOpacity(0.9),
                const Color(0xff64adec).withOpacity(0.8),
                Colors.white,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔹 HEADER
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Iconsax.arrow_left_2,
                            color: Colors.white,
                            size: 22.sp,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            "إنشاء حساب جديد".tr(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 26.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Tajawal',
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 48.w),
                      ],
                    ),

                    SizedBox(height: 10.h),

                    Center(
                      child: Text(
                        "انضم إلينا واستمتع بجميع الخدمات".tr(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ),

                    SizedBox(height: 35.h),

                    /// 🔹 FORM CARD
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
                              /// 🔹 PHONE
                              _buildFormField(
                                controller: _phoneController,
                                label: "رقم الهاتف".tr(),
                                icon: Iconsax.mobile,
                                keyboardType: TextInputType.phone,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "يرجى إدخال رقم الهاتف".tr();
                                  }
                                  return null;
                                },
                              ),

                              SizedBox(height: 16.h),

                              /// 🔹 TERMS
                              Row(
                                children: [
                                  SizedBox(
                                    width: 24.w,
                                    child: Checkbox(
                                      value: _acceptTerms,
                                      onChanged: (value) {
                                        setState(() {
                                          _acceptTerms = value!;
                                        });
                                      },
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: RichText(
                                      text: TextSpan(
                                        style: TextStyle(
                                          color: Colors.grey[700],
                                          fontSize: 12.sp,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: "أوافق على ".tr(),
                                          ),
                                          TextSpan(
                                            text: "الشروط والأحكام".tr(),
                                            style: TextStyle(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          TextSpan(text: " و".tr()),
                                          TextSpan(
                                            text: "سياسة الخصوصية".tr(),
                                            style: TextStyle(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 24.h),

                              /// 🔹 REGISTER BUTTON
                              ElevatedButton(
                                onPressed: _acceptTerms
                                    ? () async {
                                  if (_formKey.currentState!.validate()) {
                                    final model = UserModel(
                                      id: 0,
                                      userId: '',
                                      name: generateRandomString(7),
                                      familyName: generateRandomString(7),
                                      phoneNumber:
                                      _phoneController.text,
                                      email:
                                      "${generateRandomString(6)}@easywash.com",
                                      password:
                                      generateRandomString(6),
                                      gender: 1,
                                      imageUrl: '',
                                      walletBalance: 0,
                                      ordersTotalNumber: 0,
                                      totalLoyaltyPointsNumber: 0,
                                      shoppingCart: ShoppingCart(
                                        id: 0,
                                        items: [],
                                        userId: 0,
                                        user: generateRandomString(5),
                                        totalPrice: 0,
                                      ),
                                      addresses: [],
                                      orders: [],
                                      userCoupons: [],
                                      laundry: '',
                                      laundryId: null,
                                      favouriteLaundries: [],
                                      ratings: [],
                                      favouritePieces: [],
                                      branch: '',
                                      branchId: null,
                                    );

                                    await context
                                        .read<SignUpCubit>()
                                        .signUp(signUpModel: model);
                                  }
                                }
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                  Theme.of(context).primaryColor,
                                  minimumSize: Size(double.infinity, 50.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(12.r),
                                  ),
                                ),
                                child: Text(
                                  "إنشاء حساب".tr(),
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ),

                              SizedBox(height: 20.h),

                              /// 🔹 LOGIN LINK
                              Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment:
                                WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    "لديك حساب بالفعل؟".tr(),
                                    style: TextStyle(fontSize: 12.sp),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pushReplacementNamed(
                                          context, '/login');
                                    },
                                    child: Text(
                                      "تسجيل الدخول".tr(),
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .primaryColor,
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

  /// 🔹 FORM FIELD
  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style: TextStyle(fontSize: 13.sp),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: 13.sp),
        prefixIcon: Icon(icon, size: 20.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }
}*/
/// Original Ui for Register Screen After Screen Util Before Validation
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:easy_washing_user/feature/auth/data/models/user_model.dart';
import 'package:easy_washing_user/feature/auth/presentation/manager/sign_up_cubit/sign_up_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'dart:math';
import 'package:flutter/material.dart';

import '../manager/sign_up_cubit/sign_up_state.dart';

/*class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _acceptTerms = false;
  String generatedUserId = '';  // Variable to hold the generated random user ID

  // Generate Random String
  String generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random random = Random();

    return List.generate(length, (index) => chars[random.nextInt(chars.length)]).join();
  }

  // Print SignUpModel Details
  void printSignUpModel(SignUpModel model) {
    print("SignUpModel Details:");
    print("ID: ${model.id}");
    print("User ID: ${model.userId}");
    print("Name: ${model.name}");
    print("Family Name: ${model.familyName}");
    print("Phone Number: ${model.phoneNumber}");
    print("Email: ${model.email}");
    print("Password: ${model.password}");
    print("Gender: ${model.gender}");
    print("Image URL: ${model.imageUrl}");
    print("Wallet Balance: ${model.walletBalance}");
    print("Orders Total Number: ${model.ordersTotalNumber}");
    print("Total Loyalty Points: ${model.totalLoyaltyPointsNumber}");
    print("Shopping Cart: ${model.shoppingCart}");
    print("Addresses: ${model.addresses}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF2174bb).withOpacity(0.9),
              const Color(0xff64adec).withOpacity(0.8),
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
                  // Header
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.arrow_left, color: Colors.white),
                      ),
                      Expanded(
                        child: Text(
                          "إنشاء حساب جديد",
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Tajawal',
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      "انضم إلينا واستمتع بجميع الخدمات",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.9),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Registration Form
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
                            _buildFormField(
                              controller: _phoneController,
                              label: "رقم الهاتف",
                              icon: Icons.phone,
                              keyboardType: TextInputType.phone,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "يرجى إدخال رقم الهاتف";
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: 16),

                            // Generate Random User ID Button
                            Row(
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      generatedUserId = generateRandomString(12); // Generate 12-character user ID
                                    });
                                  },
                                  child: Text("توليد معرف مستخدم عشوائي"),
                                ),
                                SizedBox(width: 10),
                                Text("معرف المستخدم: $generatedUserId"),
                              ],
                            ),

                            // Terms & Conditions
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Checkbox(
                                  value: _acceptTerms,
                                  onChanged: (value) {
                                    setState(() {
                                      _acceptTerms = value!;
                                    });
                                  },
                                  activeColor: Theme.of(context).primaryColor,
                                ),
                                Expanded(
                                  child: RichText(
                                    text: TextSpan(
                                      style: TextStyle(color: Colors.grey[700]),
                                      children: [
                                        TextSpan(text: "أوافق على "),
                                        TextSpan(
                                          text: "الشروط والأحكام",
                                          style: TextStyle(
                                            color: Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        TextSpan(text: " و"),
                                        TextSpan(
                                          text: "سياسة الخصوصية",
                                          style: TextStyle(
                                            color: Theme.of(context).primaryColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Register Button
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: _acceptTerms ? () async {
                                if (_formKey.currentState!.validate()) {
                                  final signUpModel = SignUpModel(
                                    id: 0,
                                    // generatedUserId.isNotEmpty ? generatedUserId : 'defaultUserId',
                                    userId: '' , // Use generated ID
                                    name: generateRandomString(7),
                                    familyName: generateRandomString(7),
                                    phoneNumber: _phoneController.text,
                                    email: generateRandomString(7)+'@easywash.com',
                                    password: generateRandomString(7),
                                    gender: 1,
                                    imageUrl: '',
                                    walletBalance: 0,
                                    ordersTotalNumber: 0,
                                    totalLoyaltyPointsNumber: 0,
                                    shoppingCart: ShoppingCart(
                                      id: 0,
                                      items: [],
                                      userId: 0,
                                      user: '',
                                    ),
                                    addresses: [],
                                  );

                                  // Log the SignUpModel details before passing to Cubit
                                  printSignUpModel(signUpModel);

                                  // Call the signUp method from the Cubit to process the data
                                  await context.read<SignUpCubit>().signUp(signUpModel: signUpModel);
                                }
                              } : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).primaryColor,
                                minimumSize: const Size(double.infinity, 56),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text("إنشاء حساب"),
                            ),

                            // Login Link
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("لديك حساب بالفعل؟"),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(context, '/login');
                                  },
                                  child: Text(
                                    "تسجيل الدخول",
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
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator,
    );
  }
}*/
/// Original Ui for Register Screen Before Screen Util
/*class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String generatedUserId = ''; // Variable to hold the generated random user ID
  bool _acceptTerms = false;

  String generateRandomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    Random random = Random();

    return List
        .generate(length, (index) => chars[random.nextInt(chars.length)])
        .join();
  }

  void printSignUpModel(UserModel model) {
    print("SignUpModel Details:");
    print("ID: ${model.id}");
    print("User ID: ${model.userId}");
    print("Name: ${model.name}");
    print("Family Name: ${model.familyName}");
    print("Phone Number: ${model.phoneNumber}");
    print("Email: ${model.email}");
    print("Password: ${model.password}");
    print("Gender: ${model.gender}");
    print("Image URL: ${model.imageUrl}");
    print("Wallet Balance: ${model.walletBalance}");
    print("Orders Total Number: ${model.ordersTotalNumber}");
    print("Total Loyalty Points: ${model.totalLoyaltyPointsNumber}");
    print("Shopping Cart: ${model.shoppingCart}");
    print("Addresses: ${model.addresses}");
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
        listener: (context, state) {
          if (state is SignUpLoading) {
            // Show loading state, usually done inside a `BlocBuilder`
          } else if (state is SignUpSuccess) {
            // Show success message and navigate to the home screen
            Fluttertoast.showToast(
              msg: "تم إنشاء الحساب بنجاح".tr(),
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.green,
              textColor: Colors.white,
            );

            // Navigate to HomeScreen
            Navigator.pushReplacementNamed(context, '/home');
          } else if (state is SignUpFailure) {
            // Show error message if the sign-up fails
            Fluttertoast.showToast(
              msg: state.errMessage,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.BOTTOM,
              backgroundColor: Colors.red,
              textColor: Colors.white,
            );
          }
        },
        child: Scaffold(
            body: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color(0xFF2174bb).withOpacity(0.9),
                    const Color(0xff64adec).withOpacity(0.8),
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
                        // Header
                        Row(
                          children: [
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Iconsax.arrow_left_2,
                                  color: Colors.white),
                            ),
                            Expanded(
                              child: Text(
                                "إنشاء حساب جديد".tr(),
                                //  ''
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Tajawal',
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            const SizedBox(width: 48), // للتوازن
                          ],
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            "انضم إلينا واستمتع بجميع الخدمات".tr(),
                            // 'انضم إلينا واستمتع بجميع الخدمات'
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Registration Form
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
                                  // Name Input
                                  // _buildFormField(
                                  //   controller: _nameController,
                                  //   label: 'الاسم الكامل',
                                  //   icon: Iconsax.user,
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'يرجى إدخال الاسم الكامل';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  // SizedBox(height: 16),
                                  //
                                  // // Email Input
                                  // _buildFormField(
                                  //   controller: _emailController,
                                  //   label: 'البريد الإلكتروني',
                                  //   icon: Iconsax.sms,
                                  //   keyboardType: TextInputType.emailAddress,
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'يرجى إدخال البريد الإلكتروني';
                                  //     }
                                  //     if (!value.contains('@')) {
                                  //       return 'بريد إلكتروني غير صالح';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  // SizedBox(height: 16),

                                  // Phone Input
                                  _buildFormField(
                                    controller: _phoneController,
                                    //  'رقم الهاتف'
                                    label: "رقم الهاتف".tr(),
                                    icon: Iconsax.mobile,
                                    keyboardType: TextInputType.phone,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        // 'يرجى إدخال رقم الهاتف'
                                        return "يرجى إدخال رقم الهاتف".tr();
                                      }
                                      return null;
                                    },
                                  ),
                                  // SizedBox(height: 16),
                                  //
                                  // // Password Input
                                  // _buildFormField(
                                  //   controller: _passwordController,
                                  //   label: 'كلمة المرور',
                                  //   icon: Iconsax.lock,
                                  //   isPassword: true,
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'يرجى إدخال كلمة المرور';
                                  //     }
                                  //     if (value.length < 6) {
                                  //       return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  // SizedBox(height: 16),
                                  //
                                  // // Confirm Password Input
                                  // _buildFormField(
                                  //   controller: _confirmPasswordController,
                                  //   label: 'تأكيد كلمة المرور',
                                  //   icon: Iconsax.lock_1,
                                  //   isPassword: true,
                                  //   validator: (value) {
                                  //     if (value != _passwordController.text) {
                                  //       return 'كلمات المرور غير متطابقة';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),

                                  // Terms & Conditions
                                  const SizedBox(height: 16),
                                  Row(
                                    children: [
                                      Checkbox(
                                        value: _acceptTerms,
                                        onChanged: (value) {
                                          setState(() {
                                            _acceptTerms = value!;
                                          });
                                        },
                                        activeColor: Theme
                                            .of(context)
                                            .primaryColor,
                                      ),
                                      Expanded(
                                        child: RichText(
                                          text: TextSpan(
                                            style: TextStyle(
                                                color: Colors.grey[700]),
                                            children: [
                                              //  'أوافق على '
                                              TextSpan(text: "أوافق على ".tr()),
                                              TextSpan(
                                                // 'الشروط والأحكام'
                                                text: "الشروط والأحكام".tr(),
                                                style: TextStyle(
                                                  color: Theme
                                                      .of(context)
                                                      .primaryColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              // ' و'
                                              TextSpan(text: " و".tr()),
                                              TextSpan(
                                                // 'سياسة الخصوصية'
                                                text: "سياسة الخصوصية".tr(),
                                                style: TextStyle(
                                                  color: Theme
                                                      .of(context)
                                                      .primaryColor,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  // Register Button
                                  const SizedBox(height: 24),
                                  ElevatedButton(
                                    onPressed: _acceptTerms ? () async {
                                      if (_formKey.currentState!.validate()) {
                                        final signUpModel = UserModel(
                                          id: 0,
                                          userId: '',
                                          // Use generated ID
                                          name: generateRandomString(7),
                                          familyName: generateRandomString(7),
                                          phoneNumber: _phoneController.text,
                                          email: generateRandomString(7) +
                                              '@easywash.com',
                                          password: generateRandomString(7),
                                          gender: 1,
                                          imageUrl: '',
                                          walletBalance: 0,
                                          ordersTotalNumber: 0,
                                          totalLoyaltyPointsNumber: 0,
                                          shoppingCart: ShoppingCart(
                                              id: 0,
                                              items: [],
                                              userId: 0,
                                              user: generateRandomString(7),
                                              totalPrice: 0
                                          ),
                                          addresses: [],
                                          orders: [],
                                          userCoupons: [],
                                          laundry: '',
                                          laundryId: null,
                                          favouriteLaundries:[],
                                          ratings:[],
                                          favouritePieces: [],
                                          branch:'' ,
                                          branchId:null ,
                                        );
                                        // Log the SignUpModel details before passing to Cubit
                                        printSignUpModel(signUpModel);

                                        // Call the signUp method from the Cubit to process the data
                                        await context
                                            .read<SignUpCubit>()
                                            .signUp(signUpModel: signUpModel);
                                      }
                                      /*if (_formKey.currentState!.validate()) {
                                    // Create a new SignUpModel with the data from the form

                                    final signUpModel = SignUpModel(
                                      id: 0,
                                      userId: '',
                                      name: '',
                                      familyName: '',
                                      phoneNumber: _phoneController.text,
                                      email: 'fadyghazy2015@gmail.com',
                                      password: 'Fc@2020',
                                      gender: 1,
                                      imageUrl: '',
                                      walletBalance: 1000,
                                      ordersTotalNumber: 2,
                                      totalLoyaltyPointsNumber: 4,
                                      shoppingCart: ShoppingCart(
                                          id: 0,
                                          items: [],
                                          userId: 0,
                                          user: ''
                                      ),
                                      addresses: [],
                                    );

                                    // Log the SignUpModel details before passing to Cubit
                                    printSignUpModel(signUpModel);

                                    // Call the signUp method from the Cubit to process the data
                                    await context.read<SignUpCubit>().signUp(signUpModel: signUpModel);

                                    // await _register(); // If you have a register method
                                  }*/
                                      /* : null

                                onPressed: _acceptTerms ? () async {
                                if (_formKey.currentState!.validate()) {

                                  await context.read<SignUpCubit>().signUp(signUpModel: SignUpModel(
                                      id:0,
                                      userId:'',
                                      name:'',
                                      familyName:'',
                                      phoneNumber:_phoneController.text,
                                      email:'fadyghazy2015@gmail.com',
                                      password:'Fc@2020',
                                      gender:1,
                                      imageUrl:'',
                                      walletBalance:1000,
                                      ordersTotalNumber:2,
                                      totalLoyaltyPointsNumber:4,
                                      shoppingCart:ShoppingCart(
                                          id:0,items:[],userId:0, user:''
                                      ),
                                      addresses:[]
                                  ));

                                  // await _register();
                                }
                              }*/
                                    } : null,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Theme
                                          .of(context)
                                          .primaryColor,
                                      minimumSize: const Size(
                                          double.infinity, 56),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      "إنشاء حساب".tr(),
                                      // 'إنشاء حساب',
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),

                                  // Login Link
                                  const SizedBox(height: 24),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      // 'لديك حساب بالفعل؟'
                                      Text("لديك حساب بالفعل؟".tr()),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pushReplacementNamed(
                                              context, '/login');
                                        },
                                        child: Text(
                                          // 'تسجيل الدخول'
                                          "تسجيل الدخول".tr(),
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Theme
                                                .of(context)
                                                .primaryColor,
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
            )));


  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  Future<void> _register() async {
    // API Logic هنا سيتم ربط الـ
    final userData = {
      'name': _nameController.text,
      'email': _emailController.text,
      'phone': _phoneController.text,
      'password': _passwordController.text,
    };

    // محاكاة API call
    await Future.delayed(Duration(seconds: 2));

    // بعد التسجيل، انتقل لشاشة OTP
    Navigator.pushReplacementNamed(
      context,
      '/otp',
      arguments: {
        'phone': _phoneController.text,
        'type': 'register',
      },
    );
  }
}*/

/// Original Ui for Register Screen After Screen Util Before Validation
/*class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  bool _acceptTerms = false;

  String generateRandomString(int length) {
    const chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return List.generate(length, (index) => chars[random.nextInt(chars.length)])
        .join();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) {
        if (state is SignUpSuccess) {
          Fluttertoast.showToast(
            msg: "تم إنشاء الحساب بنجاح".tr(),
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );

          Navigator.pushReplacementNamed(context, '/home');
        } else if (state is SignUpFailure) {
          Fluttertoast.showToast(
            msg: state.errMessage,
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFF2174bb).withOpacity(0.9),
                const Color(0xff64adec).withOpacity(0.8),
                Colors.white,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔹 HEADER
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Iconsax.arrow_left_2,
                            color: Colors.white,
                            size: 22.sp,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            "إنشاء حساب جديد".tr(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 26.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Tajawal',
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 48.w),
                      ],
                    ),

                    SizedBox(height: 10.h),

                    Center(
                      child: Text(
                        "انضم إلينا واستمتع بجميع الخدمات".tr(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ),

                    SizedBox(height: 35.h),

                    /// 🔹 FORM CARD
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
                              /// 🔹 PHONE
                              _buildFormField(
                                controller: _phoneController,
                                label: "رقم الهاتف".tr(),
                                icon: Iconsax.mobile,
                                keyboardType: TextInputType.phone,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "يرجى إدخال رقم الهاتف".tr();
                                  }
                                  return null;
                                },
                              ),

                              SizedBox(height: 16.h),

                              /// 🔹 TERMS
                              Row(
                                children: [
                                  SizedBox(
                                    width: 24.w,
                                    child: Checkbox(
                                      value: _acceptTerms,
                                      onChanged: (value) {
                                        setState(() {
                                          _acceptTerms = value!;
                                        });
                                      },
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: RichText(
                                      text: TextSpan(
                                        style: TextStyle(
                                          color: Colors.grey[700],
                                          fontSize: 12.sp,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: "أوافق على ".tr(),
                                          ),
                                          TextSpan(
                                            text: "الشروط والأحكام".tr(),
                                            style: TextStyle(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          TextSpan(text: " و".tr()),
                                          TextSpan(
                                            text: "سياسة الخصوصية".tr(),
                                            style: TextStyle(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 24.h),

                              /// 🔹 REGISTER BUTTON
                              ElevatedButton(
                                onPressed: _acceptTerms
                                    ? () async {
                                  if (_formKey.currentState!.validate()) {
                                    final model = UserModel(
                                      id: 0,
                                      userId: '',
                                      name: generateRandomString(7),
                                      familyName: generateRandomString(7),
                                      phoneNumber:
                                      _phoneController.text,
                                      email:
                                      "${generateRandomString(6)}@easywash.com",
                                      password:
                                      generateRandomString(6),
                                      gender: 1,
                                      imageUrl: '',
                                      walletBalance: 0,
                                      ordersTotalNumber: 0,
                                      totalLoyaltyPointsNumber: 0,
                                      shoppingCart: ShoppingCart(
                                        id: 0,
                                        items: [],
                                        userId: 0,
                                        user: generateRandomString(5),
                                        totalPrice: 0,
                                      ),
                                      addresses: [],
                                      orders: [],
                                      userCoupons: [],
                                      laundry: '',
                                      laundryId: null,
                                      favouriteLaundries: [],
                                      ratings: [],
                                      favouritePieces: [],
                                      branch: '',
                                      branchId: null,
                                    );

                                    await context
                                        .read<SignUpCubit>()
                                        .signUp(signUpModel: model);
                                  }
                                }
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                  Theme.of(context).primaryColor,
                                  minimumSize: Size(double.infinity, 50.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(12.r),
                                  ),
                                ),
                                child: Text(
                                  "إنشاء حساب".tr(),
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ),

                              SizedBox(height: 20.h),

                              /// 🔹 LOGIN LINK
                              Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment:
                                WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    "لديك حساب بالفعل؟".tr(),
                                    style: TextStyle(fontSize: 12.sp),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pushReplacementNamed(
                                          context, '/login');
                                    },
                                    child: Text(
                                      "تسجيل الدخول".tr(),
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .primaryColor,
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

  /// 🔹 FORM FIELD
  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      style: TextStyle(fontSize: 13.sp),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: 13.sp),
        prefixIcon: Icon(icon, size: 20.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }
}*/

/// Original Register Screen After Screen Util And Validation

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}
class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  bool _acceptTerms = false;
  bool _isPhoneValid = false;
  String generateRandomString(int length) {
    const chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return List.generate(length, (index) => chars[random.nextInt(chars.length)])
        .join();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) async{
        if (state is SignUpSuccess) {
          await CacheHelper.put(
            key: Constants.tokenKey,
            value: state.token,
          );

          DioHelper.setToken(state.token);

// ensure sync before navigation
          await Future.microtask(() {});

          Navigator.pushNamedAndRemoveUntil(
            context,
            '/home',
                (_) => false,
          );
        }
        /*if (state is SignUpSuccess) {

          await CacheHelper.put(
            key: Constants.tokenKey,
            value: state.token,
          );
          Fluttertoast.showToast(
            msg: "تم إنشاء الحساب بنجاح".tr(),
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );

          Navigator.pushNamedAndRemoveUntil(
              context, '/home', (_) => false);
         /* Fluttertoast.showToast(
            msg: "تم إنشاء الحساب بنجاح".tr(),
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );*/
          // Navigator.pushReplacementNamed(context, '/login');
        //   Navigator.pushReplacementNamed(context, '/home');
        }*/
        else if (state is SignUpFailure) {
          Fluttertoast.showToast(
            msg: state.errMessage,
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFF2174bb).withOpacity(0.9),
                const Color(0xff64adec).withOpacity(0.8),
                Colors.white,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔹 HEADER
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Iconsax.arrow_left_2,
                            color: Colors.white,
                            size: 22.sp,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            "إنشاء حساب جديد".tr(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 26.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Tajawal',
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 48.w),
                      ],
                    ),

                    SizedBox(height: 10.h),

                    Center(
                      child: Text(
                        "انضم إلينا واستمتع بجميع الخدمات".tr(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ),

                    SizedBox(height: 35.h),

                    /// 🔹 FORM CARD
                    Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20.w),
                        child: Form(
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          key: _formKey,
                          child: Column(
                            children: [
                              /// 🔹 PHONE
                              _buildFormField(
                                controller: _phoneController,
                                label: "رقم الهاتف".tr(),
                                icon: Iconsax.mobile,
                                onChanged: (value) {
                                  final cleaned = value.replaceAll(RegExp(r'\D'), '');

                                  final valid = (cleaned.startsWith('05') && cleaned.length == 10) ||
                                      (cleaned.startsWith('5') && cleaned.length == 9);

                                  setState(() {
                                    _isPhoneValid = valid;
                                  });
                                },
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10),
                                ],
                                keyboardType: TextInputType.phone,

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
                                /*validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "يرجى إدخال رقم الهاتف";
                                  }

                                  final cleaned = value.replaceAll(RegExp(r'\s+'), '');

                                  final regex = RegExp(r'^(05\d{8}|5\d{8}|\+9665\d{8}|9665\d{8})$');

                                  if (!regex.hasMatch(cleaned)) {
                                    return "يرجى إدخال رقم سعودي صحيح";
                                  }

                                  return null;
                                },*/
                                /*validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "يرجى إدخال رقم الهاتف".tr();
                                  }
                                  return null;
                                },*/
                              ),

                              SizedBox(height: 16.h),

                              /// 🔹 TERMS
                              Row(
                                children: [
                                  SizedBox(
                                    width: 24.w,
                                    child: Checkbox(
                                      value: _acceptTerms,
                                      onChanged: (value) {
                                        setState(() {
                                          _acceptTerms = value!;
                                        });
                                      },
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: RichText(
                                      text: TextSpan(
                                        style: TextStyle(
                                          color: Colors.grey[700],
                                          fontSize: 12.sp,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: "أوافق على ".tr(),
                                          ),
                                          TextSpan(
                                            text: "الشروط والأحكام".tr(),
                                            style: TextStyle(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          TextSpan(text: " و".tr()),
                                          TextSpan(
                                            text: "سياسة الخصوصية".tr(),
                                            style: TextStyle(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 24.h),

                              /// 🔹 REGISTER BUTTON
                              ElevatedButton(
                                onPressed: _acceptTerms&&_isPhoneValid
                                    ? () async {
                                  if (_formKey.currentState!.validate()) {
                                    final model = UserModel(
                                      id: 0,
                                      userId: '',
                                      name: generateRandomString(7),
                                      familyName: generateRandomString(7),
                                      phoneNumber:
                                      _phoneController.text,
                                      email:
                                      "${generateRandomString(6)}@easywash.com",
                                      password:
                                      generateRandomString(6),
                                      gender: 1,
                                      imageUrl: '',
                                      walletBalance: 0,
                                      ordersTotalNumber: 0,
                                      totalLoyaltyPointsNumber: 0,
                                      shoppingCart: ShoppingCart(
                                        id: 0,
                                        items: [],
                                        userId: 0,
                                        user: generateRandomString(5),
                                        totalPrice: 0,
                                      ),
                                      addresses: [],
                                      orders: [],
                                      userCoupons: [],
                                      favouriteLaundries: [],
                                      ratings: [],
                                      favouritePieces: [],
                                      /*laundry: '',
                                      laundryId: null,*/
                                      /*branch: '',
                                      branchId: null,*/
                                    );

                                    await context
                                        .read<SignUpCubit>()
                                        .signUp(signUpModel: model);
                                  }
                                }
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                  Theme.of(context).primaryColor,
                                  minimumSize: Size(double.infinity, 50.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(12.r),
                                  ),
                                ),
                                child: Text(
                                  "إنشاء حساب".tr(),
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ),

                              SizedBox(height: 20.h),

                              /// 🔹 LOGIN LINK
                              Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment:
                                WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    "لديك حساب بالفعل؟".tr(),
                                    style: TextStyle(fontSize: 12.sp),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pushReplacementNamed(
                                          context, '/login');
                                    },
                                    child: Text(
                                      "تسجيل الدخول".tr(),
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .primaryColor,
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
  /// 🔹 FORM FIELD
  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    void Function(String)? onChanged,
     List<TextInputFormatter>? inputFormatters,

    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      style: TextStyle(fontSize: 13.sp),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: 13.sp),
        suffixText: "+966 ",
        suffixStyle: TextStyle(color:Colors.black),
        prefixIcon: Icon(icon, size: 20.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      /*decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: 13.sp),
        prefixIcon: Icon(icon, size: 20.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),*/
    );
  }
}
/// After Updates
/*class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}
class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  bool _acceptTerms = false;
  bool _isPhoneValid = false;
  String generateRandomString(int length) {
    const chars =
        'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final random = Random();
    return List.generate(length, (index) => chars[random.nextInt(chars.length)])
        .join();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (context, state) async{
        if (state is SignUpSuccess) {
          await CacheHelper.put(
            key: Constants.tokenKey,
            value: state.token,
          );
          print("✅ SignUp Success");
          print("Token: ${state.token}");
          Fluttertoast.showToast(
            msg: "تم إنشاء الحساب بنجاح".tr(),
            backgroundColor: Colors.green,
            textColor: Colors.white,
          );
          Navigator.pushNamedAndRemoveUntil(
              context, '/home', (_) => false);
          // Navigator.pushReplacementNamed(context, '/login');
        //   Navigator.pushReplacementNamed(context, '/home');
        }
        else if (state is SignUpFailure) {
          Fluttertoast.showToast(
            msg: state.errMessage,
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        }
      },
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFF2174bb).withOpacity(0.9),
                const Color(0xff64adec).withOpacity(0.8),
                Colors.white,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔹 HEADER
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(
                            Iconsax.arrow_left_2,
                            color: Colors.white,
                            size: 22.sp,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            "إنشاء حساب جديد".tr(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 26.sp,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Tajawal',
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 48.w),
                      ],
                    ),

                    SizedBox(height: 10.h),

                    Center(
                      child: Text(
                        "انضم إلينا واستمتع بجميع الخدمات".tr(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ),

                    SizedBox(height: 35.h),

                    /// 🔹 FORM CARD
                    Card(
                      elevation: 8,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(20.w),
                        child: Form(
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          key: _formKey,
                          child: Column(
                            children: [
                              /// 🔹 PHONE
                              _buildFormField(
                                controller: _phoneController,
                                label: "رقم الهاتف".tr(),
                                icon: Iconsax.mobile,
                                onChanged: (value) {
                                  final cleaned = value.replaceAll(RegExp(r'\D'), '');

                                  final valid = (cleaned.startsWith('05') && cleaned.length == 10) ||
                                      (cleaned.startsWith('5') && cleaned.length == 9);

                                  setState(() {
                                    _isPhoneValid = valid;
                                  });
                                },
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(10),
                                ],
                                keyboardType: TextInputType.phone,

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
                                /*validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "يرجى إدخال رقم الهاتف";
                                  }

                                  final cleaned = value.replaceAll(RegExp(r'\s+'), '');

                                  final regex = RegExp(r'^(05\d{8}|5\d{8}|\+9665\d{8}|9665\d{8})$');

                                  if (!regex.hasMatch(cleaned)) {
                                    return "يرجى إدخال رقم سعودي صحيح";
                                  }

                                  return null;
                                },*/
                                /*validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "يرجى إدخال رقم الهاتف".tr();
                                  }
                                  return null;
                                },*/
                              ),

                              SizedBox(height: 16.h),

                              /// 🔹 TERMS
                              Row(
                                children: [
                                  SizedBox(
                                    width: 24.w,
                                    child: Checkbox(
                                      value: _acceptTerms,
                                      onChanged: (value) {
                                        setState(() {
                                          _acceptTerms = value!;
                                        });
                                      },
                                    ),
                                  ),
                                  SizedBox(width: 8.w),
                                  Expanded(
                                    child: RichText(
                                      text: TextSpan(
                                        style: TextStyle(
                                          color: Colors.grey[700],
                                          fontSize: 12.sp,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: "أوافق على ".tr(),
                                          ),
                                          TextSpan(
                                            text: "الشروط والأحكام".tr(),
                                            style: TextStyle(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          TextSpan(text: " و".tr()),
                                          TextSpan(
                                            text: "سياسة الخصوصية".tr(),
                                            style: TextStyle(
                                              color: Theme.of(context)
                                                  .primaryColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 24.h),

                              /// 🔹 REGISTER BUTTON
                              ElevatedButton(
                                onPressed: _acceptTerms&&_isPhoneValid
                                    ? () async {
                                  if (_formKey.currentState!.validate()) {
                                    final model = UserModel(
                                      id: 0,
                                      userId: '',
                                      name: generateRandomString(7),
                                      familyName: generateRandomString(7),
                                      phoneNumber:
                                      _phoneController.text,
                                      email:
                                      "${generateRandomString(6)}@easywash.com",
                                      password:
                                      generateRandomString(6),
                                      gender: 1,
                                      imageUrl: '',
                                      walletBalance: 0,
                                      ordersTotalNumber: 0,
                                      totalLoyaltyPointsNumber: 0,
                                      shoppingCart: ShoppingCart(
                                        id: 0,
                                        items: [],
                                        userId: 0,
                                        user: generateRandomString(5),
                                        totalPrice: 0,
                                      ),
                                      addresses: [],
                                      orders: [],
                                      userCoupons: [],
                                      laundry: '',
                                      laundryId: null,
                                      favouriteLaundries: [],
                                      ratings: [],
                                      favouritePieces: [],
                                      branch: '',
                                      branchId: null,
                                    );

                                    await context
                                        .read<SignUpCubit>()
                                        .signUp(signUpModel: model);
                                  }
                                }
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                  Theme.of(context).primaryColor,
                                  minimumSize: Size(double.infinity, 50.h),
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(12.r),
                                  ),
                                ),
                                child: Text(
                                  "إنشاء حساب".tr(),
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ),

                              SizedBox(height: 20.h),

                              /// 🔹 LOGIN LINK
                              Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment:
                                WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    "لديك حساب بالفعل؟".tr(),
                                    style: TextStyle(fontSize: 12.sp),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pushReplacementNamed(
                                          context, '/login');
                                    },
                                    child: Text(
                                      "تسجيل الدخول".tr(),
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .primaryColor,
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

  /// 🔹 FORM FIELD
  Widget _buildFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    void Function(String)? onChanged,
     List<TextInputFormatter>? inputFormatters,

    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      validator: validator,
      onChanged: onChanged,
      style: TextStyle(fontSize: 13.sp),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: 13.sp),
        suffixText: "+966 ",
        suffixStyle: TextStyle(color:Colors.black),
        prefixIcon: Icon(icon, size: 20.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      /*decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(fontSize: 13.sp),
        prefixIcon: Icon(icon, size: 20.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),*/
    );
  }
}*/*/
