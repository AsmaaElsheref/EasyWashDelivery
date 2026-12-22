import 'dart:async';
import 'dart:math' as math;

import 'package:app/features/address/data/models/address_model.dart';
import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_state.dart';
import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_progress_info.dart';
import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_route_policy.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../core/services/road_directions.dart';

typedef TrackingRouteLoader =
    Future<PolylineResult> Function(TrackingRoute route);

class TrackingCubit extends Cubit<TrackingState> {
  TrackingCubit({
    TrackingRouteLoader? routeLoader,
    TrackingState initialState = const TrackingState(),
  }) : _routeLoader = routeLoader,
       super(initialState);

  final TrackingRouteLoader? _routeLoader;

  int status = 0;
  int orderTrackingStatus = 0;
  int receiptAndDeliveryMethod = 1;
  int trackingStatus = 0;

  AddressModel? pickupAddress;
  AddressModel? deliveryAddress;
  AddressModel? branchLocation;
  final List<String> receiptImages = [];
  final List<String> deliveryImages = [];

  GoogleMapController? mapController;
  StreamSubscription<Position>? _positionStream;
  TrackingRoute? _activeRoute;
  LatLng? _lastRequestedOrigin;
  LatLng? _lastRequestedDestination;
  int? _lastRequestedStatus;
  int _routeRequestVersion = 0;
  bool _mapReady = false;
  List<LatLng> _availableLocations = const [];
  LatLng? _preferredFocus;
  double _preferredFocusZoom = 16;

  void setReceiptAndDeliveryMethod(int value) {
    receiptAndDeliveryMethod = value;
    _notifyRouteInputsChanged();
  }

  void setStatus(int value) {
    status = value;
    _notifyRouteInputsChanged();
  }

  void setOrderTrackingStatus(int value) {
    orderTrackingStatus = value;
    _notifyRouteInputsChanged();
  }

  void setTrackingStatus(int value) {
    if (trackingStatus != value) {
      trackingStatus = value;
      _activeRoute = null;
      _preferredFocus = null;
      _routeRequestVersion++;
      _lastRequestedOrigin = null;
      _lastRequestedDestination = null;
      _lastRequestedStatus = null;
      if (isClosed) return;
      final progress = resolveTrackingProgress(value);
      emit(
        state.copyWith(
          trackingStatus: value,
          currentStep: progress.activeStep,
          allCompleted: progress.allCompleted,
          originLocation: null,
          targetLocation: null,
          polylines: const {},
          distanceKm: 0,
          routeDurationSeconds: null,
          estimatedArrivalAt: null,
          etaText: '',
          remainingTimeText: '',
          isLoadingRoute: false,
          routeError: null,
        ),
      );
      return;
    }
    trackingStatus = value;
    _notifyRouteInputsChanged();
  }

  void setPickupAddress(AddressModel address) {
    pickupAddress = address;
    _notifyRouteInputsChanged();
  }

  void setBranchLocation(AddressModel address) {
    branchLocation = address;
    _notifyRouteInputsChanged();
  }

  void setDeliveryAddress(AddressModel address) {
    deliveryAddress = address;
    _notifyRouteInputsChanged();
  }

  void _notifyRouteInputsChanged() {
    if (isClosed) return;
    final progress = resolveTrackingProgress(trackingStatus);
    emit(
      state.copyWith(
        trackingStatus: trackingStatus,
        currentStep: progress.activeStep,
        allCompleted: progress.allCompleted,
      ),
    );
  }

  void tryUpdateStep() => _notifyRouteInputsChanged();

  void updateStep(int value, [int? orderValue]) {
    status = value;
    trackingStatus = value;
    if (orderValue != null) orderTrackingStatus = orderValue;
    _notifyRouteInputsChanged();
  }

  void addReceiptImage(String url) {
    receiptImages.add(url);
    _notifyRouteInputsChanged();
  }

  void addDeliveryImage(String url) {
    deliveryImages.add(url);
    _notifyRouteInputsChanged();
  }

  void attachMap(GoogleMapController controller) {
    mapController = controller;
    _mapReady = true;
    focusActiveRoute(force: true);
  }

  void detachMap() {
    _mapReady = false;
    mapController = null;
  }

  void clearRouteLocations() {
    pickupAddress = null;
    deliveryAddress = null;
    branchLocation = null;
  }

  void clearActiveRoute({
    bool keepCurrentLocation = true,
    String currentLocationTitle = 'Current Location',
  }) {
    _activeRoute = null;
    _preferredFocus = null;
    _routeRequestVersion++;
    _lastRequestedOrigin = null;
    _lastRequestedDestination = null;
    _lastRequestedStatus = null;
    if (isClosed) return;

    final currentLocation = state.currentLocation;
    final markers = <Marker>{};
    if (keepCurrentLocation && currentLocation != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('representative_location'),
          position: currentLocation,
          infoWindow: InfoWindow(title: currentLocationTitle),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        ),
      );
    }
    _availableLocations =
        keepCurrentLocation && currentLocation != null
            ? [currentLocation]
            : const [];

    emit(
      state.copyWith(
        originLocation: null,
        targetLocation: null,
        markers: markers,
        polylines: const {},
        distanceKm: 0,
        routeDurationSeconds: null,
        estimatedArrivalAt: null,
        etaText: '',
        remainingTimeText: '',
        isLoadingRoute: false,
        routeError: null,
      ),
    );
    focusActiveRoute(force: true);
  }

  void clearTrackingRoute() {
    clearActiveRoute(keepCurrentLocation: false);
    if (!isClosed) emit(state.copyWith(isLoadingRoute: false));
  }

  void showAvailableLocations({
    LatLng? representativeLocation,
    LatLng? pickupLocation,
    LatLng? branchLocation,
    LatLng? deliveryLocation,
    String branchTitle = 'Laundry Location',
    String? branchSnippet,
    String currentLocationTitle = 'Current Location',
    String pickupLocationTitle = 'Customer Pickup Location',
    String deliveryLocationTitle = 'Customer Delivery Location',
    LatLng? preferredFocus,
    double preferredFocusZoom = 16,
  }) {
    _activeRoute = null;
    final preferredFocusChanged =
        _preferredFocus != preferredFocus ||
        _preferredFocusZoom != preferredFocusZoom;
    _preferredFocus = preferredFocus;
    _preferredFocusZoom = preferredFocusZoom;
    _routeRequestVersion++;
    _lastRequestedOrigin = null;
    _lastRequestedDestination = null;
    _lastRequestedStatus = null;

    final markers = <Marker>{};
    final locations = <LatLng>[];

    void addMarker(
      String id,
      String title,
      LatLng? position,
      double hue, {
      String? snippet,
    }) {
      if (position == null) return;
      locations.add(position);
      markers.add(
        Marker(
          markerId: MarkerId(id),
          position: position,
          infoWindow: InfoWindow(title: title, snippet: snippet),
          icon: BitmapDescriptor.defaultMarkerWithHue(hue),
        ),
      );
    }

    addMarker(
      'representative_location',
      currentLocationTitle,
      representativeLocation,
      BitmapDescriptor.hueBlue,
    );
    addMarker(
      'pickup_location',
      pickupLocationTitle,
      pickupLocation,
      BitmapDescriptor.hueGreen,
    );
    addMarker(
      'selected_branch',
      branchTitle,
      branchLocation,
      BitmapDescriptor.hueOrange,
      snippet: branchSnippet,
    );
    addMarker(
      'delivery_location',
      deliveryLocationTitle,
      deliveryLocation,
      BitmapDescriptor.hueRed,
    );

    final navigationDestination = switch (resolveTrackingDestinationType(
      trackingStatus,
    )) {
      TrackingDestinationType.pickup => pickupLocation,
      TrackingDestinationType.branch => branchLocation,
      TrackingDestinationType.delivery => deliveryLocation,
      TrackingDestinationType.none => null,
    };

    _availableLocations = locations;
    emit(
      state.copyWith(
        originLocation: null,
        targetLocation: navigationDestination,
        markers: markers,
        polylines: const {},
        distanceKm: 0,
        routeDurationSeconds: null,
        estimatedArrivalAt: null,
        etaText: '',
        remainingTimeText: '',
        isLoadingRoute: false,
        routeError: null,
      ),
    );
    if (preferredFocus != null && preferredFocusChanged) {
      focusLocation(location: preferredFocus, zoom: preferredFocusZoom);
    } else if (preferredFocus == null) {
      focusActiveRoute(force: true);
    }
  }

  void setTrackingRoute(TrackingRoute route) {
    _activeRoute = route;
    _preferredFocus = null;

    final markers = <Marker>{
      Marker(
        markerId: MarkerId(route.originMarkerId),
        position: route.origin,
        infoWindow: InfoWindow(title: route.originTitle),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
      ),
      Marker(
        markerId: MarkerId(route.destinationMarkerId),
        position: route.destination,
        infoWindow: InfoWindow(title: route.destinationTitle),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
    };

    final representative = state.currentLocation;
    if (representative != null && !route.followsRepresentative) {
      markers.add(
        Marker(
          markerId: const MarkerId('representative_location'),
          position: representative,
          infoWindow: const InfoWindow(title: 'Current Location'),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        ),
      );
    }

    final statusChanged = _lastRequestedStatus != trackingStatus;
    final originMoved =
        _lastRequestedOrigin == null ||
        _distanceBetween(_lastRequestedOrigin!, route.origin) >= 25;
    final destinationChanged =
        _lastRequestedDestination == null ||
        _distanceBetween(_lastRequestedDestination!, route.destination) >= 5;
    final shouldRequestRoute =
        statusChanged || originMoved || destinationChanged;
    final shouldFocusRoute = statusChanged || destinationChanged;
    if (shouldRequestRoute || _availableLocations.isEmpty) {
      _availableLocations = [route.origin, route.destination];
    }

    final progress = resolveTrackingProgress(trackingStatus);
    emit(
      state.copyWith(
        originLocation: route.origin,
        targetLocation: route.destination,
        markers: markers,
        polylines: shouldRequestRoute ? const {} : null,
        trackingStatus: trackingStatus,
        currentStep: progress.activeStep,
        allCompleted: progress.allCompleted,
        distanceKm: shouldRequestRoute ? 0 : state.distanceKm,
        routeDurationSeconds:
            shouldRequestRoute ? null : state.routeDurationSeconds,
        estimatedArrivalAt:
            shouldRequestRoute ? null : state.estimatedArrivalAt,
        etaText: shouldRequestRoute ? '' : state.etaText,
        remainingTimeText: shouldRequestRoute ? '' : state.remainingTimeText,
        isLoadingRoute: shouldRequestRoute,
        routeError: null,
      ),
    );

    if (shouldRequestRoute) {
      _lastRequestedOrigin = route.origin;
      _lastRequestedDestination = route.destination;
      _lastRequestedStatus = trackingStatus;
      if (shouldFocusRoute) focusActiveRoute(force: true);
      _loadRoadRoute(route, focusWhenLoaded: shouldFocusRoute);
    }
  }

  void retryActiveRoute() {
    final route = _activeRoute;
    if (route == null || isClosed) return;
    _lastRequestedOrigin = null;
    _lastRequestedDestination = null;
    _lastRequestedStatus = null;
    setTrackingRoute(route);
  }

  Future<void> _loadRoadRoute(
    TrackingRoute route, {
    required bool focusWhenLoaded,
  }) async {
    final requestVersion = ++_routeRequestVersion;
    emit(
      state.copyWith(
        polylines: const {},
        distanceKm: 0,
        routeDurationSeconds: null,
        estimatedArrivalAt: null,
        etaText: '',
        remainingTimeText: '',
        isLoadingRoute: true,
        routeError: null,
      ),
    );

    try {
      final result =
          await (_routeLoader?.call(route) ??
              RoadDirections.load(
                PointLatLng(route.origin.latitude, route.origin.longitude),
                PointLatLng(
                  route.destination.latitude,
                  route.destination.longitude,
                ),
              ));

      if (isClosed || requestVersion != _routeRequestVersion) return;

      final points = result.points
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList(growable: false);

      if (points.isEmpty) {
        _handleRouteFailure(
          'Directions API returned no road-route points: ${result.errorMessage}',
        );
        return;
      }

      // Prefer the distance returned by Google Directions for the exact
      // origin/destination pair. Summing decoded polyline segments is only a
      // fallback because encoded points are simplified and can lose distance.
      final directionsDistanceMeters = _positiveRouteMetric(
        result.totalDistanceValue,
        result.distanceValues,
      );
      final distanceKm =
          directionsDistanceMeters != null && directionsDistanceMeters > 0
              ? directionsDistanceMeters / 1000
              : _polylineDistance(points) / 1000;
      final routeDurationSeconds = _positiveRouteMetric(
        result.totalDurationValue,
        result.durationValues,
      );
      // لو Directions ما رجعتش مدة (أو رجعت صفر) بنقدّر المدة من نفس مسافة
      // الطريق بمتوسط سرعة داخل المدينة، بدل ما الوقت المتبقي يظهر "--".
      final estimatedSeconds =
          routeDurationSeconds != null && routeDurationSeconds > 0
              ? routeDurationSeconds
              : (distanceKm / _averageCitySpeedKmh * 3600).round();
      final effectiveDurationSeconds =
          estimatedSeconds > 0 ? estimatedSeconds : 60;
      final estimatedArrivalAt = calculateEstimatedArrival(
        currentTime: DateTime.now(),
        routeDurationSeconds: effectiveDurationSeconds,
      );
      _availableLocations = points;
      emit(
        state.copyWith(
          polylines: {
            Polyline(
              polylineId: const PolylineId('tracking_route'),
              width: 6,
              color: Colors.blue,
              points: points,
            ),
          },
          distanceKm: distanceKm,
          routeDurationSeconds: effectiveDurationSeconds,
          estimatedArrivalAt: estimatedArrivalAt,
          isLoadingRoute: false,
          routeError: null,
        ),
      );
      if (focusWhenLoaded) focusActiveRoute(force: true);
    } catch (error, stackTrace) {
      if (isClosed || requestVersion != _routeRequestVersion) return;
      debugPrint('Directions API failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      _handleRouteFailure('Directions API failed: $error');
    }
  }

  void _handleRouteFailure(String message) {
    if (isClosed) return;
    debugPrint(message);

    // لو خدمة المسارات (Directions API) رجعت خطأ أو مش مفعّلة، منعرضش أصفار:
    // بنحسب تقدير مباشر من إحداثيات نقطة البداية والنهاية عشان المندوب يفضل
    // شايف مسافة تقريبية ووقت وصول متوقع بدل "--".
    final estimate = _buildFallbackEstimate(_activeRoute);
    emit(
      state.copyWith(
        polylines: const {},
        distanceKm: estimate.distanceKm,
        routeDurationSeconds: estimate.durationSeconds,
        estimatedArrivalAt: estimate.arrivalAt,
        etaText: '',
        remainingTimeText: '',
        isLoadingRoute: false,
        routeError: message,
      ),
    );
  }

  /// تقدير احتياطي: مسافة الطريق الفعلية ≈ 1.3 × المسافة على الخط المستقيم،
  /// وبسرعة متوسطة 30 كم/س داخل المدينة.
  _TrackingFallbackEstimate _buildFallbackEstimate(TrackingRoute? route) {
    if (route == null) return const _TrackingFallbackEstimate();

    final straightLineMeters = _distanceBetween(
      route.origin,
      route.destination,
    );
    if (straightLineMeters <= 0) return const _TrackingFallbackEstimate();

    final roadDistanceKm = (straightLineMeters / 1000) * _roadDistanceFactor;
    final seconds = (roadDistanceKm / _averageCitySpeedKmh * 3600).round();
    final safeSeconds = seconds > 0 ? seconds : 60;

    return _TrackingFallbackEstimate(
      distanceKm: roadDistanceKm,
      durationSeconds: safeSeconds,
      arrivalAt: DateTime.now().add(Duration(seconds: safeSeconds)),
    );
  }

  static const double _roadDistanceFactor = 1.3;
  static const double _averageCitySpeedKmh = 30;

  LatLng? get activeRouteDestination {
    if (resolveTrackingDestinationType(trackingStatus) ==
        TrackingDestinationType.none) {
      return null;
    }
    final destination = state.targetLocation;
    if (destination == null ||
        !destination.latitude.isFinite ||
        !destination.longitude.isFinite ||
        destination.latitude < -90 ||
        destination.latitude > 90 ||
        destination.longitude < -180 ||
        destination.longitude > 180 ||
        (destination.latitude == 0 && destination.longitude == 0)) {
      return null;
    }
    return destination;
  }

  // Kept for existing callers. New route resolution uses setTrackingRoute.
  Future<void> drawRoute(double targetLat, double targetLng) async {
    final origin = state.currentLocation;
    if (origin == null) return;
    setTrackingRoute(
      TrackingRoute(
        origin: origin,
        destination: LatLng(targetLat, targetLng),
        originTitle: 'Current Location',
        destinationTitle: 'Destination',
        followsRepresentative: true,
      ),
    );
  }

  LatLng? getTargetPosition(int value) => state.targetLocation;

  Future<void> focusLocation({
    required LatLng location,
    double zoom = 16,
  }) async {
    final controller = mapController;
    if (!_mapReady || controller == null) return;
    try {
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(location, zoom),
      );
    } catch (error) {
      debugPrint('Tracking camera error: $error');
    }
  }

  Future<void> focusActiveRoute({bool force = false}) async {
    final route = _activeRoute;
    final controller = mapController;
    if (!_mapReady || controller == null) return;

    try {
      if (route == null) {
        final preferredFocus = _preferredFocus;
        if (preferredFocus != null) {
          await controller.animateCamera(
            CameraUpdate.newLatLngZoom(preferredFocus, _preferredFocusZoom),
          );
          return;
        }
        await _focusLocations(controller, _availableLocations);
        return;
      }
      if (_distanceBetween(route.origin, route.destination) < 2) {
        await controller.animateCamera(
          CameraUpdate.newLatLngZoom(route.destination, 17),
        );
        return;
      }

      await _focusLocations(controller, _availableLocations);
    } catch (error) {
      debugPrint('Tracking camera error: $error');
    }
  }

  Future<void> _focusLocations(
    GoogleMapController controller,
    List<LatLng> locations,
  ) async {
    if (locations.isEmpty) return;
    if (locations.length == 1) {
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(locations.first, 16),
      );
      return;
    }

    var minLatitude = locations.first.latitude;
    var maxLatitude = locations.first.latitude;
    var minLongitude = locations.first.longitude;
    var maxLongitude = locations.first.longitude;
    for (final location in locations.skip(1)) {
      minLatitude = math.min(minLatitude, location.latitude);
      maxLatitude = math.max(maxLatitude, location.latitude);
      minLongitude = math.min(minLongitude, location.longitude);
      maxLongitude = math.max(maxLongitude, location.longitude);
    }

    if (minLatitude == maxLatitude && minLongitude == maxLongitude) {
      await controller.animateCamera(
        CameraUpdate.newLatLngZoom(locations.first, 16),
      );
      return;
    }

    await controller.animateCamera(
      CameraUpdate.newLatLngBounds(
        LatLngBounds(
          southwest: LatLng(minLatitude, minLongitude),
          northeast: LatLng(maxLatitude, maxLongitude),
        ),
        72,
      ),
    );
  }

  int _locationSession = 0;
  bool _startingLocation = false;

  Future<void> startTracking() async {
    if (isClosed || _startingLocation || _positionStream != null) return;
    final session = ++_locationSession;
    _startingLocation = true;
    bool active() => !isClosed && session == _locationSession;

    void unavailable(String message) {
      if (!active()) return;
      _positionStream = null;
      emit(
        state.copyWith(
          isTracking: false,
          currentLocation: null,
          locationError: message,
        ),
      );
    }

    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        unavailable('Location services are disabled.');
        return;
      }
      if (!active()) return;
      var permission = await Geolocator.checkPermission();
      if (!active()) return;
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (!active()) return;
      if (permission != LocationPermission.always &&
          permission != LocationPermission.whileInUse) {
        unavailable(
          permission == LocationPermission.deniedForever
              ? 'Location permission is permanently denied.'
              : 'Location permission was denied.',
        );
        return;
      }

      emit(state.copyWith(isTracking: true, locationError: null));
      final initialPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );
      if (!active()) return;
      _onPosition(initialPosition);
      _positionStream = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 10,
        ),
      ).listen(
        (position) {
          if (active()) _onPosition(position);
        },
        cancelOnError: true,
        onError:
            (Object error) =>
                unavailable('Live location updates are unavailable.'),
        onDone: () => unavailable('Live location updates are unavailable.'),
      );
    } on TimeoutException {
      unavailable('Timed out while getting the current location.');
    } on Exception {
      unavailable('Current location is not available.');
    } finally {
      if (active()) _startingLocation = false;
    }
  }

  void _onPosition(Position position) {
    if (isClosed) return;
    emit(
      state.copyWith(
        currentLocation: LatLng(position.latitude, position.longitude),
        isTracking: true,
        locationError: null,
      ),
    );
  }

  Future<void> stopTracking() async {
    _locationSession++;
    _startingLocation = false;
    final stream = _positionStream;
    _positionStream = null;
    if (!isClosed) emit(state.copyWith(isTracking: false));
    await stream?.cancel();
  }

  double _polylineDistance(List<LatLng> points) {
    var distance = 0.0;
    for (var index = 1; index < points.length; index++) {
      distance += _distanceBetween(points[index - 1], points[index]);
    }
    return distance;
  }

  int? _positiveRouteMetric(int? total, List<int>? legValues) {
    if (total != null && total > 0) return total;
    if (legValues == null || legValues.isEmpty) return null;
    final positiveValues = legValues.where((value) => value > 0);
    if (positiveValues.isEmpty) return null;
    return positiveValues.reduce((sum, value) => sum + value);
  }

  double _distanceBetween(LatLng first, LatLng second) {
    return Geolocator.distanceBetween(
      first.latitude,
      first.longitude,
      second.latitude,
      second.longitude,
    );
  }

  @override
  Future<void> close() async {
    _locationSession++;
    await _positionStream?.cancel();
    return super.close();
  }
}

/// نتيجة التقدير الاحتياطي للمسافة/الوقت لما خدمة المسارات تكون غير متاحة.
class _TrackingFallbackEstimate {
  const _TrackingFallbackEstimate({
    this.distanceKm = 0,
    this.durationSeconds,
    this.arrivalAt,
  });

  final double distanceKm;
  final int? durationSeconds;
  final DateTime? arrivalAt;
}
