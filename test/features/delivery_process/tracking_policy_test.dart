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

    const route = TrackingRoute(
      origin: LatLng(30, 31),
      destination: LatLng(30.02, 31),
      originTitle: 'Current',
      destinationTitle: 'Customer',
    );

    Future<TrackingState> loadRoute(TrackingCubit cubit, TrackingRoute input) {
      final result = cubit.stream.firstWhere((state) => !state.isLoadingRoute);
      cubit.setTrackingRoute(input);
      return result;
    }

    void expectArrival(TrackingState state, DateTime started, Duration travel) {
      final arrival = state.estimatedArrivalAt;
      expect(arrival, isNotNull);
      expect(arrival!.isBefore(started.add(travel)), isFalse);
      expect(arrival.isAfter(DateTime.now().add(travel)), isFalse);
    }

    void expectFallback(TrackingState state, DateTime started) {
      // With Geolocator's 6378.137 km radius, 0.02 degrees along a meridian
      // spans 2.2264 km. The 1.3 road factor gives 347 seconds at 30 km/h.
      expect(state.distanceKm, closeTo(2.2264 * 1.3, 0.001));
      expect(state.routeDurationSeconds, 347);
      expectArrival(state, started, const Duration(seconds: 347));
      expect(state.routeError, isNotEmpty);
      expect(state.polylines, isEmpty);
      expect(state.etaText, isEmpty);
      expect(state.remainingTimeText, isEmpty);
    }

    test('no road points replace stale ETA with a fallback only', () async {
      final oldArrival = DateTime(2026, 7, 22, 19, 34);
      final cubit = TrackingCubit(
        initialState: TrackingState(
          distanceKm: 12,
          routeDurationSeconds: 600,
          estimatedArrivalAt: oldArrival,
          etaText: '19:34',
          remainingTimeText: '10m',
        ),
        routeLoader:
            (_) async =>
                PolylineResult(points: const [], errorMessage: 'ZERO_RESULTS'),
      );
      addTearDown(cubit.close);
      final started = DateTime.now();
      final state = await loadRoute(cubit, route);
      expect(state.estimatedArrivalAt, isNot(oldArrival));
      expect(state.routeError, contains('ZERO_RESULTS'));
      expectFallback(state, started);
    });

    test(
      'a routing exception still gives an estimate without a road line',
      () async {
        final cubit = TrackingCubit(
          routeLoader: (_) async => throw StateError('offline'),
        );
        addTearDown(cubit.close);
        final started = DateTime.now();
        final state = await loadRoute(cubit, route);
        expect(state.routeError, contains('offline'));
        expectFallback(state, started);
      },
    );

    test(
      'coincident points cannot produce a positive fallback or ETA',
      () async {
        final cubit = TrackingCubit(
          routeLoader: (_) async => PolylineResult(points: const []),
        );
        addTearDown(cubit.close);
        final state = await loadRoute(
          cubit,
          const TrackingRoute(
            origin: LatLng(30, 31),
            destination: LatLng(30, 31),
            originTitle: 'Current',
            destinationTitle: 'Customer',
          ),
        );
        expect(state.routeError, isNotEmpty);
        expect(state.distanceKm, 0);
        expect(state.routeDurationSeconds, isNull);
        expect(state.estimatedArrivalAt, isNull);
        expect(state.polylines, isEmpty);
      },
    );

    test('missing origin never requests a route or invents an ETA', () async {
      var requests = 0;
      final cubit = TrackingCubit(
        routeLoader: (_) async {
          requests++;
          return PolylineResult(points: const []);
        },
      );
      addTearDown(cubit.close);
      await cubit.drawRoute(30.02, 31);
      expect(requests, 0);
      expect(cubit.state.distanceKm, 0);
      expect(cubit.state.routeDurationSeconds, isNull);
      expect(cubit.state.estimatedArrivalAt, isNull);
      expect(cubit.state.polylines, isEmpty);
    });

    test(
      'missing and invalid destinations cannot be used for navigation',
      () async {
        for (final point in [
          null,
          const LatLng(0, 0),
          LatLng(double.nan, 31),
        ]) {
          final cubit = TrackingCubit(
            initialState: TrackingState(targetLocation: point),
          );
          addTearDown(cubit.close);
          expect(cubit.activeRouteDestination, isNull);
        }
      },
    );

    test(
      'route leg values populate distance, remaining time, and ETA',
      () async {
        final cubit = TrackingCubit(
          routeLoader:
              (_) async => PolylineResult(
                points: const [
                  PointLatLng(30, 31),
                  PointLatLng(30.01, 31.005),
                  PointLatLng(30.02, 31),
                ],
                distanceValues: const [2500],
                durationValues: const [18 * 60],
              ),
        );
        final started = DateTime.now();
        await loadRoute(cubit, route);
        expect(cubit.state.routeError, isNull);
        expectArrival(cubit.state, started, const Duration(minutes: 18));
        expect(cubit.state.distanceKm, 2.5);
        expect(cubit.state.routeDurationSeconds, 18 * 60);
        expect(cubit.state.estimatedArrivalAt, isNotNull);
        expect(cubit.state.polylines.single.points, hasLength(3));
        expect(
          cubit.state.polylines.single.points[1],
          const LatLng(30.01, 31.005),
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
              PointLatLng(30.01, 31.005),
              PointLatLng(30.02, 31),
            ],
            totalDistanceValue: 2500,
            totalDurationValue: 18 * 60,
          );
        },
      );
      final started = DateTime.now();
      final failed = await loadRoute(cubit, route);
      expectFallback(failed, started);

      final retried = cubit.stream.firstWhere((state) => !state.isLoadingRoute);
      final retryStarted = DateTime.now();
      cubit.retryActiveRoute();
      await retried;
      expectArrival(cubit.state, retryStarted, const Duration(minutes: 18));
      expect(cubit.state.estimatedArrivalAt, isNot(failed.estimatedArrivalAt));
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
