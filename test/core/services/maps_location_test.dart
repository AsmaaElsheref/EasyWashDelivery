import 'dart:async';

import 'package:app/core/services/road_directions.dart';
import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_cubit.dart';
import 'package:flutter/services.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

class _Location extends GeolocatorPlatform {
  bool enabled = true;
  LocationPermission permission = LocationPermission.denied;
  final permissionResult = Completer<LocationPermission>();
  final requested = Completer<void>();
  int fixes = 0;

  @override
  Future<bool> isLocationServiceEnabled() async => enabled;

  @override
  Future<LocationPermission> checkPermission() async => permission;

  @override
  Future<LocationPermission> requestPermission() {
    requested.complete();
    return permissionResult.future;
  }

  @override
  Future<Position> getCurrentPosition({LocationSettings? locationSettings}) {
    fixes++;
    throw StateError('Unexpected GPS request');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  group('iOS Directions', () {
    const channel = MethodChannel('com.easywashdelivery.app/maps');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    const origin = PointLatLng(30, 31);
    const destination = PointLatLng(30.02, 31);
    tearDown(() => messenger.setMockMethodCallHandler(channel, null));

    test(
      'sends native key and bundle header and sanitizes transport errors',
      () async {
        messenger.setMockMethodCallHandler(channel, (call) async {
          expect(call.method, 'directionsConfig');
          return {'key': 'mock-ios', 'bundle': 'com.easywashdelivery.app'};
        });
        var requests = 0;
        final result = await http.runWithClient(
          () => RoadDirections.loadIos(origin, destination),
          () => MockClient((request) async {
            requests++;
            expect(request.url.host, 'maps.googleapis.com');
            expect(request.url.path, '/maps/api/directions/json');
            expect(request.url.queryParameters['key'], 'mock-ios');
            expect(
              request.headers['X-Ios-Bundle-Identifier'],
              'com.easywashdelivery.app',
            );
            throw http.ClientException('offline', request.url);
          }),
        );
        expect(requests, 1);
        expect(result.points, isEmpty);
        expect(result.errorMessage, 'Road directions unavailable');
      },
    );

    test(
      'missing iOS config never falls back to Android credentials',
      () async {
        messenger.setMockMethodCallHandler(channel, (_) async => null);
        final result = await http.runWithClient(
          () => RoadDirections.loadIos(origin, destination),
          () => fail('Unexpected HTTP client'),
        );
        expect(result.points, isEmpty);
        expect(result.errorMessage, contains('Missing iOS'));
      },
    );
  });

  group('foreground tracking', () {
    late _Location location;
    late TrackingCubit cubit;
    setUp(() {
      final original = GeolocatorPlatform.instance;
      location = _Location();
      GeolocatorPlatform.instance = location;
      addTearDown(() => GeolocatorPlatform.instance = original);
      cubit = TrackingCubit();
      addTearDown(cubit.close);
    });

    test('disabled services do not prompt or start GPS', () async {
      location.enabled = false;
      await cubit.startTracking();
      expect(location.requested.isCompleted, isFalse);
      expect(location.fixes, 0);
      expect(cubit.state.isTracking, isFalse);
      expect(cubit.state.locationError, contains('disabled'));
    });

    for (final denied in [
      LocationPermission.denied,
      LocationPermission.deniedForever,
    ]) {
      test('handles $denied without starting GPS', () async {
        location.permission = denied;
        location.permissionResult.complete(denied);
        await cubit.startTracking();
        expect(
          location.requested.isCompleted,
          denied == LocationPermission.denied,
        );
        expect(location.fixes, 0);
        expect(cubit.state.isTracking, isFalse);
        expect(cubit.state.locationError, contains('denied'));
      });
    }

    test(
      'stopping during a permission prompt cancels pending tracking',
      () async {
        final pending = cubit.startTracking();
        await location.requested.future;
        await cubit.stopTracking();
        location.permissionResult.complete(LocationPermission.whileInUse);
        await pending;
        expect(location.fixes, 0);
        expect(cubit.state.isTracking, isFalse);
      },
    );
  });
}
