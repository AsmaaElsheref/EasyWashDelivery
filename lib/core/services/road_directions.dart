import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';

import '../constants/constants.dart';

/// iOS uses the same restricted client key as its native Maps SDK.
abstract final class RoadDirections {
  static const _channel = MethodChannel('com.easywashdelivery.app/maps');

  static Future<PolylineResult> load(PointLatLng origin, PointLatLng end) {
    if (Platform.isAndroid) {
      return _request(origin, end, Constants.apiKey);
    }
    return loadIos(origin, end);
  }

  static Future<PolylineResult> loadIos(
    PointLatLng origin,
    PointLatLng end,
  ) async {
    final config = await _channel.invokeMapMethod<String, String>(
      'directionsConfig',
    );
    final key = config?['key'];
    final bundle = config?['bundle'];
    if (key == null || key.isEmpty || bundle == null || bundle.isEmpty) {
      return PolylineResult(errorMessage: 'Missing iOS Maps configuration');
    }
    return _request(
      origin,
      end,
      key,
      headers: {'X-Ios-Bundle-Identifier': bundle},
    );
  }

  static Future<PolylineResult> _request(
    PointLatLng origin,
    PointLatLng end,
    String key, {
    Map<String, String>? headers,
  }) async {
    try {
      return await PolylinePoints()
          .getRouteBetweenCoordinates(
            request: PolylineRequest(
              origin: origin,
              destination: end,
              mode: TravelMode.driving,
              headers: headers,
            ),
            googleApiKey: key,
          )
          .timeout(const Duration(seconds: 15));
    } on Exception {
      // Transport exceptions can include the full URI, coordinates and key.
      return PolylineResult(errorMessage: 'Road directions unavailable');
    }
  }
}
