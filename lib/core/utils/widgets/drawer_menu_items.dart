import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../features/auth/presentation/views/login_page.dart';
import '../../../features/profile/persentation/pages/profile/delete_account_tile.dart';
import '../../../pages/home_page.dart';
import '../../constants/constants.dart';
import '../../data_provider/local/cache_helper.dart';
import '../../data_provider/remote/dio_helper.dart';
import 'changeLanguage/change_language.dart';

class DrawerMenuItems extends StatelessWidget {
  const DrawerMenuItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.home),
          title: Text(context.tr("الرئيسية")),
          onTap: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
              (route) => false,
            );
          },
        ),
        const ChangeLanguage(),
        ListTile(
          leading: const Icon(Icons.logout),
          title: Text(context.tr("تسجيل الخروج")),
          onTap: () async {
            final navigator = Navigator.of(context);

            await CacheHelper.removeData(key: Constants.tokenKey);

            DioHelper.dio.options.headers['Authorization'] = null;

            navigator.pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => LoginPage()),
              (route) => false,
            );
          },
        ),
        const Divider(indent: 16, endIndent: 16, height: 20),
        const DeleteAccountTile(inDrawer: true),
      ],
    );
  }
}
