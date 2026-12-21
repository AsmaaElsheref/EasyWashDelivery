import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
  _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'Laundry Delivery Partner',
      'login': 'Login',
      'welcome_back': 'Welcome Back',
      'phone_number': 'Phone Number',
      'password': 'Password',
      'remember_me': 'Remember Me',
      'forgot_password': 'Forgot Password?',
      'login_button': 'Login',
      'no_account': 'Don\'t have an account?',
      'register': 'Register',
      'full_name': 'Full Name',
      'email': 'Email',
      'confirm_password': 'Confirm Password',
      'create_account': 'Create Account',
      'already_have_account': 'Already have an account?',
      'home': 'Home',
      'orders': 'Orders',
      'earnings': 'Earnings',
      'profile': 'Profile',
      'new_orders': 'New Orders',
      'active_orders': 'Active Orders',
      'view_all': 'View All',
      'total_orders': 'Total Orders',
      'today_earnings': 'Today\'s Earnings',
      'rating': 'Rating',
      'working_hours': 'Working Hours',
      'accept_order': 'Accept Order',
      'order_details': 'Order Details',
      'customer_info': 'Customer Information',
      'address': 'Address',
      'notes': 'Notes',
      'order_items': 'Order Items',
      'total': 'Total',
      'delivery_fee': 'Delivery Fee',
      'discount': 'Discount',
      'grand_total': 'Grand Total',
      'reject_order': 'Reject Order',
      'tracking': 'Tracking',
      'order_tracking': 'Order Tracking',
      'laundry': 'Laundry',
      'customer': 'Customer',
      'delivery': 'Delivery',
      'time_left': 'Time Left',
      'distance': 'Distance',
      'arrival': 'Arrival',
      'call': 'Call',
      'delivered': 'Delivered',
      'statistics': 'Statistics',
      'this_week': 'This Week',
      'yesterday': 'Yesterday',
      'this_month': 'This Month',
      'transactions': 'Transactions',
      'withdraw': 'Withdraw Earnings',
      'available_balance': 'Available Balance',
      'account_settings': 'Account Settings',
      'edit_profile': 'Edit Profile',
      'security': 'Security',
      'payment_methods': 'Payment Methods',
      'app_settings': 'App Settings',
      'notifications': 'Notifications',
      'sound': 'Sound',
      'vibration': 'Vibration',
      'language': 'Language',
      'theme': 'Theme',
      'support': 'Support',
      'faq': 'FAQ',
      'contact_support': 'Contact Support',
      'terms': 'Terms & Conditions',
      'privacy': 'Privacy Policy',
      'about': 'About App',
      'version': 'Version',
      'updates': 'Updates',
      'logout': 'Logout',
      'logout_confirmation': 'Are you sure you want to logout?',
      'cancel': 'Cancel',
      'confirm': 'Confirm',
      'pending': 'Pending',
      'in_progress': 'In Progress',
      'completed': 'Completed',
      'pickup': 'Pickup',
      'delivery_type': 'Delivery',
      'status': 'Status',
      'items': 'Items',
      'time': 'Time',
      'earnings_today': 'Earnings Today',
      'recent_activity': 'Recent Activity',
      'documents': 'Documents',
      'vehicle_info': 'Vehicle Information',
      'license': 'License',
      'national_id': 'National ID',
      'insurance': 'Insurance',
      'type': 'Type',
      'model': 'Model',
      'plate': 'Plate Number',
      'color': 'Color',
      'light': 'Light',
      'dark': 'Dark',
      'auto': 'Auto',
      'english': 'English',
      'arabic': 'العربية',
    },
    'ar': {
      'app_title': 'مندوب توصيل المغسلة',
      'login': 'تسجيل الدخول',
      'welcome_back': 'مرحباً بعودتك',
      'phone_number': 'رقم الهاتف',
      'password': 'كلمة المرور',
      'remember_me': 'تذكرني',
      'forgot_password': 'نسيت كلمة المرور؟',
      'login_button': 'تسجيل الدخول',
      'no_account': 'ليس لديك حساب؟',
      'register': 'إنشاء حساب',
      'full_name': 'الاسم الكامل',
      'email': 'البريد الإلكتروني',
      'confirm_password': 'تأكيد كلمة المرور',
      'create_account': 'إنشاء حساب',
      'already_have_account': 'لديك حساب بالفعل؟',
      'home': 'الرئيسية',
      'orders': 'الطلبات',
      'earnings': 'الأرباح',
      'profile': 'الملف الشخصي',
      'new_orders': 'طلبات جديدة',
      'active_orders': 'الطلبات النشطة',
      'view_all': 'عرض الكل',
      'total_orders': 'إجمالي الطلبات',
      'today_earnings': 'أرباح اليوم',
      'rating': 'التقييم',
      'working_hours': 'ساعات العمل',
      'accept_order': 'قبول الطلب',
      'order_details': 'تفاصيل الطلب',
      'customer_info': 'معلومات العميل',
      'address': 'العنوان',
      'notes': 'ملاحظات',
      'order_items': 'عناصر الطلب',
      'total': 'المجموع',
      'delivery_fee': 'رسوم التوصيل',
      'discount': 'الخصم',
      'grand_total': 'الإجمالي النهائي',
      'reject_order': 'رفض الطلب',
      'tracking': 'التتبع',
      'order_tracking': 'تتبع الطلب',
      'laundry': 'المغسلة',
      'customer': 'العميل',
      'delivery': 'التسليم',
      'time_left': 'الوقت المتبقي',
      'distance': 'المسافة',
      'arrival': 'الوصول',
      'call': 'اتصال',
      'delivered': 'تم التسليم',
      'statistics': 'الإحصائيات',
      'this_week': 'هذا الأسبوع',
      'yesterday': 'الأمس',
      'this_month': 'هذا الشهر',
      'transactions': 'المعاملات',
      'withdraw': 'سحب الأرباح',
      'available_balance': 'الرصيد المتاح',
      'account_settings': 'إعدادات الحساب',
      'edit_profile': 'تعديل الملف الشخصي',
      'security': 'الأمان والخصوصية',
      'payment_methods': 'طرق الدفع',
      'app_settings': 'إعدادات التطبيق',
      'notifications': 'الإشعارات',
      'sound': 'الصوت',
      'vibration': 'الاهتزاز',
      'language': 'اللغة',
      'theme': 'المظهر',
      'support': 'الدعم والمساعدة',
      'faq': 'الأسئلة الشائعة',
      'contact_support': 'الدعم الفني',
      'terms': 'الشروط والأحكام',
      'privacy': 'سياسة الخصوصية',
      'about': 'عن التطبيق',
      'version': 'الإصدار',
      'updates': 'التحديثات',
      'logout': 'تسجيل الخروج',
      'logout_confirmation': 'هل أنت متأكد من رغبتك في تسجيل الخروج؟',
      'cancel': 'إلغاء',
      'confirm': 'تأكيد',
      'pending': 'معلق',
      'in_progress': 'قيد التنفيذ',
      'completed': 'مكتمل',
      'pickup': 'استلام',
      'delivery_type': 'توصيل',
      'status': 'الحالة',
      'items': 'القطع',
      'time': 'الوقت',
      'earnings_today': 'أرباح اليوم',
      'recent_activity': 'النشاط الأخير',
      'documents': 'المستندات',
      'vehicle_info': 'معلومات المركبة',
      'license': 'رخصة القيادة',
      'national_id': 'الهوية الوطنية',
      'insurance': 'التأمين',
      'type': 'النوع',
      'model': 'الموديل',
      'plate': 'رقم اللوحة',
      'color': 'اللون',
      'light': 'فاتح',
      'dark': 'داكن',
      'auto': 'تلقائي',
      'english': 'English',
      'arabic': 'العربية',
    },
  };

  String? translate(String key) {
    return _localizedValues[locale.languageCode]?[key];
  }

  String get appTitle => translate('app_title') ?? 'Laundry Delivery Partner';
  String get login => translate('login') ?? 'Login';
  String get welcomeBack => translate('welcome_back') ?? 'Welcome Back';
  String get phoneNumber => translate('phone_number') ?? 'Phone Number';
  String get password => translate('password') ?? 'Password';
  String get rememberMe => translate('remember_me') ?? 'Remember Me';
  String get forgotPassword => translate('forgot_password') ?? 'Forgot Password?';
  String get loginButton => translate('login_button') ?? 'Login';
  String get noAccount => translate('no_account') ?? 'Don\'t have an account?';
  String get register => translate('register') ?? 'Register';
  String get fullName => translate('full_name') ?? 'Full Name';
  String get email => translate('email') ?? 'Email';
  String get confirmPassword => translate('confirm_password') ?? 'Confirm Password';
  String get createAccount => translate('create_account') ?? 'Create Account';
  String get alreadyHaveAccount => translate('already_have_account') ?? 'Already have an account?';
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ar'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}