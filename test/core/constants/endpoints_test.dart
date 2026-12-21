import 'package:flutter/services.dart' show appFlavor;
import 'package:app/core/constants/endpoint.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const api =
      appFlavor == 'production'
          ? 'https://apis.ghaseelsahl.com/api/'
          : 'http://92.205.130.158:5052/api/';

  test('API matches the Flutter flavor', () {
    const expected = String.fromEnvironment('EXPECTED_FLAVOR');
    if (expected.isNotEmpty) expect(appFlavor, expected);
    expect(EndPoints.baseUrl, api);
  });

  group('EndPoints image URLs', () {
    test('login image upload uses the selected server', () {
      expect(EndPoints.uploadLoginImage, '${api}Login/UploadImage');
    });

    test('login image result uses the selected server', () {
      expect(
        EndPoints.resolveLoginImageUrl(
          'https://apis.ghaseelsahl.com/Resources/BranchUserImages/login.png',
        ),
        '${Uri.parse(api).origin}/Resources/BranchUserImages/login.png',
      );
    });

    test('configured file host matches the configured API host', () {
      expect(
        Uri.parse(EndPoints.fileBaseUrl).origin,
        Uri.parse(EndPoints.baseUrl).origin,
      );
    });

    test('test API files use the test host', () {
      expect(
        EndPoints.resolveFileUrl(
          'Resources/BranchUserImages/login.png',
          apiBaseUrl: EndPoints.testBaseUrl,
        ),
        'http://92.205.130.158:5052/Resources/BranchUserImages/login.png',
      );
    });

    test('production API files use the production host', () {
      expect(
        EndPoints.resolveFileUrl(
          'Resources/BranchUserImages/login.png',
          apiBaseUrl: EndPoints.productionBaseUrl,
        ),
        'https://apis.ghaseelsahl.com/Resources/BranchUserImages/login.png',
      );
    });

    test('an absolute test URL is rebased for a production APK', () {
      expect(
        EndPoints.resolveFileUrl(
          'http://92.205.130.158:5052/Resources/BranchUserImages/login.png',
          apiBaseUrl: EndPoints.productionBaseUrl,
        ),
        'https://apis.ghaseelsahl.com/Resources/BranchUserImages/login.png',
      );
    });
  });
}
