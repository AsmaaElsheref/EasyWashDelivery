import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_progress_info.dart';
import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_state.dart';
import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_route_policy.dart';
import 'package:app/features/delivery_process/presentation/views/widgets/tracking_bottom_panel.dart';
import 'package:app/features/delivery_process/presentation/views/widgets/tracking_info_row.dart';
import 'package:app/features/delivery_process/presentation/views/widgets/tracking_map_section.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  group('tracking progress', () {
    const expectedSteps = <int, int>{0: 0, 1: 1, 2: 2, 3: 3, 4: 4, 5: 4};

    for (final entry in expectedSteps.entries) {
      test('status ${entry.key} activates step ${entry.value}', () {
        final progress = resolveTrackingProgress(entry.key);
        expect(progress.activeStep, entry.value);
        expect(progress.allCompleted, isFalse);
      });
    }

    test('status 6 completes every step', () {
      final progress = resolveTrackingProgress(6);
      expect(progress.activeStep, 4);
      expect(progress.allCompleted, isTrue);
    });
  });

  group('route ETA', () {
    test('Google Maps directions URL contains the active destination', () {
      final uri = buildGoogleMapsDirectionsUri(const LatLng(30.1, 31.2));

      expect(uri.host, 'www.google.com');
      expect(uri.path, '/maps/dir/');
      expect(uri.queryParameters['api'], '1');
      expect(uri.queryParameters['destination'], '30.1,31.2');
      expect(uri.queryParameters['travelmode'], 'driving');
      expect(uri.queryParameters['dir_action'], 'navigate');
    });

    test('scheduled time is the difference between pickup and delivery', () {
      final seconds = calculateScheduledOrderDurationSeconds(
        pickupTimeFrom: DateTime(2026, 7, 26, 10),
        deliveryTimeTo: DateTime(2026, 7, 26, 12, 30),
      );

      expect(seconds, const Duration(hours: 2, minutes: 30).inSeconds);
      expect(formatRemainingRouteTime(seconds, isArabic: false), '2h 30m');
    });

    test('scheduled time safely handles missing and invalid values', () {
      expect(
        calculateScheduledOrderDurationSeconds(
          pickupTimeFrom: DateTime(2026, 7, 26, 10),
        ),
        isNull,
      );
      expect(
        calculateScheduledOrderDurationSeconds(
          pickupTimeFrom: DateTime(2026, 7, 27, 10),
          deliveryTimeTo: DateTime(2026, 7, 26, 12),
        ),
        isNull,
      );
    });

    test('active route distance takes precedence over API fallback', () {
      expect(
        selectDisplayedRouteDistanceKm(
          routeDistanceKm: 8.4,
          apiDistanceKm: 12.9,
        ),
        8.4,
      );
    });

    test('API distance is used while active route is unavailable', () {
      expect(
        selectDisplayedRouteDistanceKm(routeDistanceKm: 0, apiDistanceKm: 12.9),
        12.9,
      );
    });

    test('18 minute route arriving from 7:24 PM ends at 7:42 PM', () {
      final arrival = calculateEstimatedArrival(
        currentTime: DateTime(2026, 7, 22, 19, 24),
        routeDurationSeconds: const Duration(minutes: 18).inSeconds,
      );
      expect(arrival, DateTime(2026, 7, 22, 19, 42));
    });

    test('nullable ETA fields can be explicitly cleared', () {
      final withEta = TrackingState(
        routeDurationSeconds: const Duration(minutes: 18).inSeconds,
        estimatedArrivalAt: DateTime(2026, 7, 22, 19, 42),
      );
      final cleared = withEta.copyWith(
        routeDurationSeconds: null,
        estimatedArrivalAt: null,
      );
      expect(cleared.routeDurationSeconds, isNull);
      expect(cleared.estimatedArrivalAt, isNull);
    });

    test('remaining route time is formatted without seconds', () {
      expect(formatRemainingRouteTime(18 * 60, isArabic: false), '18m');
      expect(formatRemainingRouteTime(75 * 60, isArabic: false), '1h 15m');
      expect(
        formatRemainingRouteTime(
          const Duration(days: 2, hours: 3, minutes: 15).inSeconds,
          isArabic: false,
        ),
        '2d 3h 15m',
      );
      expect(
        formatRemainingRouteTime(
          const Duration(days: 1, hours: 2).inSeconds,
          isArabic: true,
        ),
        '1ي 2س',
      );
    });

    test('old ETA is cleared as soon as the destination changes', () async {
      final cubit = TrackingCubit(
        initialState: TrackingState(
          routeDurationSeconds: 600,
          estimatedArrivalAt: DateTime(2026, 7, 22, 19, 34),
        ),
        routeLoader: (_) async => PolylineResult(points: const []),
      );

      cubit.setTrackingRoute(
        const TrackingRoute(
          origin: LatLng(30, 31),
          destination: LatLng(30.1, 31.1),
          originTitle: 'Current',
          destinationTitle: 'Customer',
        ),
      );

      expect(cubit.state.routeDurationSeconds, isNull);
      expect(cubit.state.estimatedArrivalAt, isNull);
      await cubit.close();
    });

    for (final status in const [2, 6]) {
      test('ETA is cleared for no-route status $status', () async {
        final cubit = TrackingCubit(
          initialState: TrackingState(
            routeDurationSeconds: 600,
            estimatedArrivalAt: DateTime(2026, 7, 22, 19, 34),
          ),
        );
        cubit.setTrackingStatus(status);
        cubit.showAvailableLocations(branchLocation: const LatLng(30, 31));

        expect(cubit.state.routeDurationSeconds, isNull);
        expect(cubit.state.estimatedArrivalAt, isNull);
        expect(cubit.activeRouteDestination, isNull);
        await cubit.close();
      });
    }

    test('a failed route does not retain the previous ETA', () async {
      final cubit = TrackingCubit(
        initialState: TrackingState(
          routeDurationSeconds: 600,
          estimatedArrivalAt: DateTime(2026, 7, 22, 19, 34),
        ),
        routeLoader:
            (_) async =>
                PolylineResult(points: const [], errorMessage: 'ZERO_RESULTS'),
      );
      cubit.setTrackingRoute(
        const TrackingRoute(
          origin: LatLng(30, 31),
          destination: LatLng(30.1, 31.1),
          originTitle: 'Current',
          destinationTitle: 'Customer',
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state.polylines, isEmpty);
      expect(cubit.state.routeDurationSeconds, isNull);
      expect(cubit.state.estimatedArrivalAt, isNull);
      await cubit.close();
    });

    test(
      'route leg values populate distance, remaining time, and ETA',
      () async {
        final cubit = TrackingCubit(
          routeLoader:
              (_) async => PolylineResult(
                points: const [
                  PointLatLng(30, 31),
                  PointLatLng(30.04, 31.08),
                  PointLatLng(30.1, 31.1),
                ],
                distanceValues: const [2500],
                durationValues: const [18 * 60],
              ),
        );
        cubit.setTrackingRoute(
          const TrackingRoute(
            origin: LatLng(30, 31),
            destination: LatLng(30.1, 31.1),
            originTitle: 'Current',
            destinationTitle: 'Customer',
          ),
        );
        await Future<void>.delayed(Duration.zero);

        expect(cubit.state.distanceKm, 2.5);
        expect(cubit.state.routeDurationSeconds, 18 * 60);
        expect(cubit.state.estimatedArrivalAt, isNotNull);
        expect(cubit.state.polylines.single.points, hasLength(3));
        expect(
          cubit.state.polylines.single.points[1],
          const LatLng(30.04, 31.08),
        );
        await cubit.close();
      },
    );

    test('a failed in-app route can be retried', () async {
      var attempts = 0;
      final cubit = TrackingCubit(
        routeLoader: (_) async {
          attempts++;
          if (attempts == 1) {
            return PolylineResult(points: const [], errorMessage: 'failed');
          }
          return PolylineResult(
            points: const [
              PointLatLng(30, 31),
              PointLatLng(30.05, 31.07),
              PointLatLng(30.1, 31.1),
            ],
            totalDistanceValue: 2500,
            totalDurationValue: 18 * 60,
          );
        },
      );
      cubit.setTrackingRoute(
        const TrackingRoute(
          origin: LatLng(30, 31),
          destination: LatLng(30.1, 31.1),
          originTitle: 'Current',
          destinationTitle: 'Customer',
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(cubit.state.routeError, isNotNull);
      expect(cubit.state.distanceKm, 0);

      cubit.retryActiveRoute();
      await Future<void>.delayed(Duration.zero);
      expect(attempts, 2);
      expect(cubit.state.routeError, isNull);
      expect(cubit.state.polylines.single.points, hasLength(3));
      expect(cubit.state.distanceKm, 2.5);
      expect(cubit.state.routeDurationSeconds, 18 * 60);
      await cubit.close();
    });
  });

  group('route destinations', () {
    test('status 3 targets the selected laundry branch', () {
      expect(resolveTrackingDestinationType(3), TrackingDestinationType.branch);
    });

    test('statuses 4 and 5 target the customer', () {
      expect(
        resolveTrackingDestinationType(4),
        TrackingDestinationType.delivery,
      );
      expect(
        resolveTrackingDestinationType(5),
        TrackingDestinationType.delivery,
      );
    });

    test('the in-app route reads the latest active destination', () async {
      final cubit = TrackingCubit(
        routeLoader: (_) async => PolylineResult(points: const []),
      );
      const branch = LatLng(30.1, 31.1);
      const customer = LatLng(30.2, 31.2);

      cubit.setTrackingStatus(3);
      cubit.setTrackingRoute(
        const TrackingRoute(
          origin: LatLng(30, 31),
          destination: branch,
          originTitle: 'Current',
          destinationTitle: 'Branch',
        ),
      );
      expect(cubit.activeRouteDestination, branch);

      cubit.setTrackingStatus(4);
      cubit.setTrackingRoute(
        const TrackingRoute(
          origin: LatLng(30, 31),
          destination: customer,
          originTitle: 'Current',
          destinationTitle: 'Customer',
        ),
      );
      expect(cubit.activeRouteDestination, customer);
      await cubit.close();
    });

    test('destination remains available without location permission', () async {
      final cubit = TrackingCubit();
      const branch = LatLng(30.1, 31.1);
      cubit.setTrackingStatus(3);
      cubit.showAvailableLocations(branchLocation: branch);

      expect(cubit.state.currentLocation, isNull);
      expect(cubit.activeRouteDestination, branch);
      await cubit.close();
    });
  });
}
