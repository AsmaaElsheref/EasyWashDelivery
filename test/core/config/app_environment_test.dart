import 'package:app/core/config/app_environment.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppEnvironmentConfig', () {
    test('maps the test flavor to the test API', () {
      final environment = AppEnvironmentConfig.fromFlavorName('development');

      expect(environment, AppEnvironment.test);
      expect(
        AppEnvironmentConfig.apiBaseUrlFor(environment),
        'http://92.205.130.158:5052/api/',
      );
    });

    test('maps the production flavor to the production API', () {
      final environment = AppEnvironmentConfig.fromFlavorName('production');

      expect(environment, AppEnvironment.production);
      expect(
        AppEnvironmentConfig.apiBaseUrlFor(environment),
        'https://apis.ghaseelsahl.com/api/',
      );
    });

    test('defaults to test only when no flavor exists, such as unit tests', () {
      expect(AppEnvironmentConfig.fromFlavorName(null), AppEnvironment.test);
    });

    test('rejects an unknown flavor', () {
      expect(
        () => AppEnvironmentConfig.fromFlavorName('staging'),
        throwsUnsupportedError,
      );
    });
  });
}
