import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/widgets.dart';

class TestCatalogs extends AssetLoader {
  Map<String, dynamic> read(String locale) =>
      jsonDecode(File('assets/translation/$locale.json').readAsStringSync());

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async =>
      read(locale.languageCode);
}
