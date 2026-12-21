import 'package:flutter/cupertino.dart';
/// localization methods
bool isArabic(BuildContext context) {
  return Localizations.localeOf(context).languageCode == 'ar';
}
String localizedMessage(BuildContext context, {required String ar, required String en}) {
  return isArabic(context) ? ar : en;
}
enum CancelNowPage{
 cancelnowdialog 
}enum MapViewPage{
 mapviewdetails 
}enum MapOrderTrakingPage{
 trackorderbottomsheet 
}

class Constants{
  static String blueMapStyle = '''
[
  {
    "elementType": "geometry",
    "stylers": [{"color": "#e3f2fd"}]
  },
  {
    "featureType": "water",
    "elementType": "geometry",
    "stylers": [{"color": "#2196f3"}]
  }
]
''';
  static String appName ="easy_wash_user";
  static String currency ="\$";
  static Locale engLocal=Locale('en');
  static Locale arLocal=Locale('ar');
  static String googleIcon ='assets/icons/google.png';
  static String appleIcon ='assets/icons/apple.png';
  static String image ='assets/images/logo.png';
  static const  apiKey ='AIzaSyA_JTk4auRGbP65poa8gkdXyedIZLyCogw';
  /// Shared Preferences Keys
 static  String tokenKey = '';
  static String token = "";
  static  String addressKey = 'selected_address';
  static String dateKey = 'selected_date';
  static String timeKeyHour = 'selected_time_hour';
  static String timeKeyMinute ='selected_time_minute';
  static String timeKeyToHour = 'selected_time_to_hour';
  static String timeKeyTOMinute = 'selected_time_to_minute';
  static String timeKeyFromHour = 'selected_time_from_hour';
  static String timeKeyFromMinute = 'selected_time_from_minute';

  static String additionalNotes ='additional_notes';
  static String? firstname = '';
  static String email = "";
  static String ratingKey='';
  static double? rating;
  /// Publishable key
 static String publishableKey ='e2QhHh4Q2JqSjViuZfXe2MkHKQ7vq2exEHWsrRAg';
}

