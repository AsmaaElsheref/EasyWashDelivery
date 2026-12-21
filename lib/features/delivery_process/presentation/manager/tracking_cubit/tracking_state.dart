import 'package:google_maps_flutter/google_maps_flutter.dart';

class TrackingRoute {
  final LatLng origin;
  final LatLng destination;
  final String originTitle;
  final String destinationTitle;
  final String originMarkerId;
  final String destinationMarkerId;
  final bool followsRepresentative;

  const TrackingRoute({
    required this.origin,
    required this.destination,
    required this.originTitle,
    required this.destinationTitle,
    this.originMarkerId = 'representative_location',
    this.destinationMarkerId = 'tracking_destination',
    this.followsRepresentative = false,
  });
}

class TrackingState {
  static const Object _unset = Object();

  final LatLng? currentLocation;
  final LatLng? originLocation;
  final LatLng? targetLocation;
  final Set<Marker> markers;
  final Set<Polyline> polylines;
  final int trackingStatus;
  final double distanceKm;
  final String etaText;
  final String remainingTimeText;
  final int? routeDurationSeconds;
  final DateTime? estimatedArrivalAt;
  final int currentStep;
  final bool allCompleted;
  final bool isLoadingRoute;
  final bool isTracking;
  final String? locationError;
  final String? routeError;

  const TrackingState({
    this.currentLocation,
    this.originLocation,
    this.targetLocation,
    this.trackingStatus = 0,
    this.markers = const {},
    this.polylines = const {},
    this.distanceKm = 0,
    this.etaText = '',
    this.remainingTimeText = '',
    this.routeDurationSeconds,
    this.estimatedArrivalAt,
    this.currentStep = 0,
    this.allCompleted = false,
    this.isLoadingRoute = false,
    this.isTracking = false,
    this.locationError,
    this.routeError,
  });

  TrackingState copyWith({
    Object? currentLocation = _unset,
    Object? originLocation = _unset,
    Object? targetLocation = _unset,
    Set<Marker>? markers,
    Set<Polyline>? polylines,
    int? trackingStatus,
    double? distanceKm,
    String? etaText,
    String? remainingTimeText,
    Object? routeDurationSeconds = _unset,
    Object? estimatedArrivalAt = _unset,
    int? currentStep,
    bool? allCompleted,
    bool? isLoadingRoute,
    bool? isTracking,
    Object? locationError = _unset,
    Object? routeError = _unset,
  }) {
    return TrackingState(
      currentLocation:
          identical(currentLocation, _unset)
              ? this.currentLocation
              : currentLocation as LatLng?,
      originLocation:
          identical(originLocation, _unset)
              ? this.originLocation
              : originLocation as LatLng?,
      targetLocation:
          identical(targetLocation, _unset)
              ? this.targetLocation
              : targetLocation as LatLng?,
      markers: markers ?? this.markers,
      polylines: polylines ?? this.polylines,
      trackingStatus: trackingStatus ?? this.trackingStatus,
      distanceKm: distanceKm ?? this.distanceKm,
      etaText: etaText ?? this.etaText,
      remainingTimeText: remainingTimeText ?? this.remainingTimeText,
      routeDurationSeconds:
          identical(routeDurationSeconds, _unset)
              ? this.routeDurationSeconds
              : routeDurationSeconds as int?,
      estimatedArrivalAt:
          identical(estimatedArrivalAt, _unset)
              ? this.estimatedArrivalAt
              : estimatedArrivalAt as DateTime?,
      currentStep: currentStep ?? this.currentStep,
      allCompleted: allCompleted ?? this.allCompleted,
      isLoadingRoute: isLoadingRoute ?? this.isLoadingRoute,
      isTracking: isTracking ?? this.isTracking,
      locationError:
          identical(locationError, _unset)
              ? this.locationError
              : locationError as String?,
      routeError:
          identical(routeError, _unset)
              ? this.routeError
              : routeError as String?,
    );
  }
}
