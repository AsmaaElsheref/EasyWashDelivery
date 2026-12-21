import 'package:dio/dio.dart';

import '../../constants/endpoint.dart';
import 'api_logger_interceptor.dart';

class DioHelper {
  static late Dio dio;

  /// Stored token globally
  static String? _token;

  /// Initialize Dio once
  static void init() {
    dio = Dio(
      BaseOptions(
        baseUrl: EndPoints.baseUrl,
        receiveDataWhenStatusError: true,
        headers: {Headers.contentTypeHeader: 'application/json', 'lang': 'en'},
      ),
    );

    /// 🔥 Interceptor (BEST PART)
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (_token != null && _token!.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $_token';
          }
          return handler.next(options);
        },
      ),
    );
    dio.interceptors.add(ApiLoggerInterceptor());
  }

  /// Set token after login/signup
  static void setToken(String token) {
    _token = token;

    dio.options.headers['Authorization'] = 'Bearer $_token';
  }

  /// التوكن الحالي — يستخدمه اتصال SignalR الخاص بالإشعارات.
  static String? get authToken => _token;

  static void clearToken() {
    _token = null;
    dio.options.headers.remove('Authorization');
  }

  /// ================= GET =================
  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? queryParameters,
    ProgressCallback? onReceiveProgress,
  }) async {
    return await dio.get(
      url,
      queryParameters: queryParameters,
      onReceiveProgress: onReceiveProgress,
    );
  }

  /// ================= PutListData =================
  static Future<Response> putListData({
    required String url,
    required List<Map<String, dynamic>> data,
  }) async {
    return await dio.put(url, data: data);
  }

  /// ================= POST =================
  static Future<Response> postData({
    required String url,
    required Map<String, dynamic> data,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    return await dio.post(
      url,
      data: data,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  /// ================= POST RAW STRING =================
  static Future<Response> postStringsData({
    required String url,
    required dynamic data,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    return await dio.post(
      url,
      data: data,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  /// ================= FORM DATA =================
  static Future<Response> postFormData({
    required String url,
    required FormData data,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    return await dio.post(
      url,
      data: data,
      options: Options(contentType: 'multipart/form-data'),
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  /// ================= PUT =================
  static Future<Response> putData({
    required String url,
    Map<String, dynamic>? data,
  }) async {
    return await dio.put(url, data: data);
  }

  /// ================= PUT Images List =================
  static Future<Response> putImagesList({
    required String url,
    dynamic data,
  }) async {
    return await dio.put(url, data: data);
  }

  /// ================= DELETE =================
  static Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? data,
  }) async {
    return await dio.delete(url, data: data);
  }

  /// ================= PATCH =================
  static Future<Response> patchData({
    required String url,
    required Map<String, dynamic> data,
  }) async {
    return await dio.patch(url, data: data);
  }
}

/*class DioHelper
{
  static late Dio dio;

  //Here The Initialize of Dio and Start Connect to API Using baseUrl.
  static init()
  {
    dio = Dio(
      BaseOptions(
        //Here the URL of API.
        //  baseUrl: EndPoints.baseUrl,
        baseUrl: EndPoints.baseUrl,
        //   receiveDataWhenStatusError: true,
        //Here we Put The Headers Needed in The API.
        headers:
        {
          Headers.contentTypeHeader:'application/json',
          'lang':'en'
        },
      ),
    );
  }
  // هنا بداخل ال dio helper بضيف بداخلها كل ال requests الخاصه بال api

  //This Function to call API and get Some Data based on url(End Points) and Headers needed in API to get the Specific Data.
  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? queryParameters,
    ProgressCallback? onReceiveProgress,
    String? token,
  }) async {
    dio.options.headers =
    {
      'lang': 'en',
      // Bearer
      'Authorization': 'Bearer ' + ' ${token ?? ''}'
    };
    final Response response = await dio.get(
      url,
      queryParameters: queryParameters,
      onReceiveProgress: onReceiveProgress,
    );
    return response;
  }

  static Future<Response> postStringsData({
    required String url,
    required dynamic data, // 👈 THIS IS THE FIX
    String? token,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    dio.options.headers = {
      Headers.contentTypeHeader: 'application/json',
      'lang': 'en',
      'Authorization': 'Bearer ${token ?? ''}',
    };

    final Response response = await dio.post(
      url,
      data: data, // can now be String OR Map
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return response;
  }

  //This Function that's Used To Post Data to API based on URL(End Points) and Headers.
  static Future<Response> postData({
    required String url,
    required Map<String, dynamic> data,
    String? token,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    dio.options.headers = {
      Headers.contentTypeHeader:'application/json',
      'lang': 'en',
      // Bearer
      // "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVc2VySWQiOiI5ODE1ZTNhOS00NDJkLTQzYTgtOTQxNS00MDYwNjA2NjYyMTIiLCJOYW1lIjoiQWRtaW4iLCJFbWFpbCI6IkFkbWluQEFkbWluLmNvbSIsInJvbGUiOiJBZG1pbiIsIm5iZiI6MTc1ODA1MDkwOSwiZXhwIjoxNzU4MTM3MzA5LCJpYXQiOjE3NTgwNTA5MDl9.tRX5KgjErvYw-QWE1Qrtv3oZSnovLSl2NQqOepAtRa0"
      'Authorization': 'Bearer ' + ' ${token ?? ''}'
     // 'Authorization': ' ${token ?? ''}',

    };
    final Response response = await dio.post(
      url,
      data: data,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return response;
  }
  ///      File Upload Method
  static Future<Response> postFormData({
    required String url,
    required FormData data,
    String? token,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    dio.options.headers = {
      Headers.contentTypeHeader: 'multipart/form-data',
      'lang': 'en',
      'Authorization': 'Bearer ' + ' ${token ?? ''}'
    };

    final Response response = await dio.post(
      url,
      data: data,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    return response;
  }

//This Function That's Used to Update Some Date based on URL(End Points) and Send what's you need to Update as Map.
  static Future<Response> putListData({
    required String url,
    required List<Map<String, dynamic>> data,
    String? token,
    //bool files = false,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    dio.options.headers =
    {
      'Authorization': 'Bearer ${token ?? ''}',
      'lang': 'en',
    };
    final Response response = await dio.put(
      url,
      data: data,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return response;
  }

  //This Function That's Used to Update Some Date based on URL(End Points) and Send what's you need to Update as Map.
  static Future<Response> putData({
    required String url,
    Map<String, dynamic>? data, // now optional
    // required Map<String, dynamic> data,

    String? token,
    //bool files = false,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    dio.options.headers =
    {
      'Authorization': 'Bearer ${token ?? ''}',
      'lang': 'en',
    };
    final Response response = await dio.put(
      url,
      data: data,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
    return response;
  }


  //This Function That's Used to Update Some Date based on URL(End Points) and Send what's you need to Update as Map.
  static Future<Response> patchData({
    required String url,
    required Map<String, dynamic> data,
    required String token,
    bool files = false,
  }) async {
    dio.options.headers =
    {
      'Authorization': 'Bearer $token',
      // 'Authorization': token ,
      'Content-Type': 'application/json',
      'lang': 'en',
    };
    return await dio.patch(
      url,
      data: data,
    );
  }

  //This Function that's Used To Delete Data to API based on URL(End Points) and Headers.
  static Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? data,
    String? token,
    //String lang = 'en',
  }) async {
    dio.options.headers =
    {
      'Authorization': 'Bearer $token',
      'lang': 'en',
      // 'Authorization': token ,
      //'Content-Type': 'application/json',
    };
    final Response response = await dio.delete(
      url,
      data: data,
    );
    return response;
  }

}*/
