import 'dart:async';

import 'package:app/core/constants/constants.dart';
import 'package:app/core/data_provider/local/cache_helper.dart';
import 'package:app/core/data_provider/remote/dio_helper.dart';
import 'package:app/core/utils/restart_app_widget.dart';
import 'package:app/core/utils/widgets/home_drawer.dart';
import 'package:app/features/profile/data/profile_repo/profile_repo.dart';
import 'package:app/features/profile/data/profile_repo/profile_repo_impl.dart';
import 'package:app/features/profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import 'package:app/features/profile/persentation/pages/profile/profile_page.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/localization/test_catalogs.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final repo = ProfileRepoImpl();
  late List<RequestOptions> requests;
  late Completer<dynamic> reply;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      Constants.tokenKey: 'session',
      'language': 'ar',
    });
    await CacheHelper.init();
    Constants.token = 'session';
    DioHelper.init();
    DioHelper.setToken('session');
    requests = [];
    DioHelper.dio.options.baseUrl = 'https://example.invalid/api/';
    DioHelper.dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (options.method == 'GET') {
            handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: {
                  'Id': 42,
                  'UserId': 'account-id',
                  'NameEn': 'Test',
                  'NameAr': 'أحمد حسن',
                },
              ),
            );
            return;
          }
          requests.add(options);
          handler.resolve(
            Response(
              requestOptions: options,
              statusCode: 200,
              data: await reply.future,
            ),
          );
        },
      ),
    );
  });

  tearDown(() {
    DioHelper.clearToken();
    DioHelper.dio.close(force: true);
    Constants.token = '';
  });

  test('missing user ID or authorization prevents any request', () async {
    expect(
      await repo.deleteAccount(userId: ' '),
      DeleteAccountResult.invalidSession,
    );
    DioHelper.clearToken();
    expect(
      await repo.deleteAccount(userId: 'id'),
      DeleteAccountResult.invalidSession,
    );
    expect(requests, isEmpty);
  });

  test('an explicit refusal with HTTP 200 preserves the session', () async {
    reply = Completer<dynamic>()..complete({'IsSuccess': false});
    expect(await repo.deleteAccount(userId: 'id'), DeleteAccountResult.failed);
    expect(DioHelper.authToken, 'session');
    expect(CacheHelper.get(key: Constants.tokenKey), 'session');
    expect(Constants.token, 'session');
  });

  Future<void> openDialog(
    WidgetTester tester,
    String language, {
    bool fromDrawer = false,
  }) async {
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('ar'), Locale('en')],
        startLocale: Locale(language),
        saveLocale: false,
        path: 'assets/translation',
        assetLoader: TestCatalogs(),
        child: RestartWidget(
          child: Builder(
            builder:
                (context) => MaterialApp(
                  locale: context.locale,
                  supportedLocales: context.supportedLocales,
                  localizationsDelegates: context.localizationDelegates,
                  home:
                      DioHelper.authToken == null
                          ? RestartWidget.home(
                            const Scaffold(body: Text('Login')),
                          )
                          : BlocProvider(
                            create: (_) => GetCurrentUserCubit(repo),
                            child:
                                fromDrawer
                                    ? Scaffold(
                                      appBar: AppBar(),
                                      drawer: const HomeDrawer(),
                                    )
                                    : const ProfilePage(),
                          ),
                ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    if (fromDrawer) {
      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      expect(
        tester.getTopLeft(find.text('حذف الحساب')).dy,
        greaterThan(tester.getTopLeft(find.text('تسجيل الخروج')).dy),
      );
    }
    final button = find.byIcon(Icons.delete_outline);
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pumpAndSettle();
  }

  testWidgets('drawer closes and confirmation uses the current account', (
    tester,
  ) async {
    reply = Completer<dynamic>()..complete({'Success': false});
    await openDialog(tester, 'ar', fromDrawer: true);
    expect(find.byType(HomeDrawer), findsNothing);
    expect(find.text('حذف الحساب؟'), findsOneWidget);
    expect(requests, isEmpty);
    await tester.tap(find.text('تأكيد الحذف'));
    await tester.pumpAndSettle();
    expect(requests.single.data, {
      'Id': 'account-id',
      'Type': 'DeliveryRepresentatives',
    });
    expect(find.text('تعذر تأكيد الحذف'), findsOneWidget);
    await tester.tap(find.text('إلغاء'));
    await tester.pumpAndSettle();
    expect(DioHelper.authToken, 'session');
  });

  testWidgets('cancel in Arabic keeps the account', (tester) async {
    await openDialog(tester, 'ar');
    expect(find.text('تأكيد الحذف'), findsOneWidget);
    await tester.tap(find.text('إلغاء'));
    await tester.pumpAndSettle();
    expect(requests, isEmpty);
    expect(DioHelper.authToken, 'session');
  });

  testWidgets('drawer deletion shows a temporary Arabic message on login', (
    tester,
  ) async {
    reply = Completer<dynamic>()..complete({'Success': true});
    await openDialog(tester, 'ar', fromDrawer: true);
    await tester.tap(find.text('تأكيد الحذف'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('تم حذف حسابك بنجاح.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsNothing);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets(
    'only one confirmed request uses the profile UserId and resets the session',
    (tester) async {
      reply = Completer<dynamic>();
      await openDialog(tester, 'en');
      expect(find.textContaining('permanently deleted'), findsOneWidget);
      expect(requests, isEmpty);
      final confirm = find.text('Confirm deletion');
      await tester.tap(confirm);
      await tester.tap(confirm);
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pump();
      expect(find.byType(AlertDialog), findsOneWidget);
      final request = requests.single;
      expect(request.method, 'POST');
      expect(request.uri.path, '/api/account/DeleteAccount');
      expect(request.headers['Authorization'], 'Bearer session');
      expect(request.data, {
        'Id': 'account-id',
        'Type': 'DeliveryRepresentatives',
      });
      expect(DioHelper.authToken, 'session');
      reply.complete(null);
      await tester.pumpAndSettle();
      expect(DioHelper.authToken, isNull);
      expect(DioHelper.dio.options.headers['Authorization'], isNull);
      expect(Constants.token, isEmpty);
      expect(CacheHelper.get(key: Constants.tokenKey), isNull);
      expect(CacheHelper.get(key: 'language'), 'ar');
      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Your account has been deleted.'), findsOneWidget);
      expect(find.text('Login'), findsOneWidget);
      expect(find.byType(ProfilePage), findsNothing);
    },
  );
}
