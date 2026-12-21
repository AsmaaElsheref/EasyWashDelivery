import 'dart:math';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:easy_localization/easy_localization.dart';

class RouteService {
  double calculateDistanceKm(LatLng a, LatLng b) {
    const R = 6371; // earth radius

    final dLat = (b.latitude - a.latitude) * pi / 180;
    final dLon = (b.longitude - a.longitude) * pi / 180;

    final x = sin(dLat / 2) * sin(dLat / 2) +
        cos(a.latitude * pi / 180) *
            cos(b.latitude * pi / 180) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final c = 2 * atan2(sqrt(x), sqrt(1 - x));

    return R * c;
  }

  int estimateMinutes({
    required LatLng origin,
    required LatLng destination,
    double speedKmh = 40,
  }) {
    final km = calculateDistanceKm(origin, destination);

    final minutes = ((km / speedKmh) * 60).round();

    return minutes;
  }

  String formatEta(int minutes) {
    if (minutes < 60) return "$minutes ${"دقيقة".tr()}";

    final hours = minutes ~/ 60;
    final mins = minutes % 60;

    return "$hours ${"ساعة".tr()} ${"و".tr()} $mins ${"دقيقة".tr()}";
  }
}
