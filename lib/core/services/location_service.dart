/*
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationService {
  /// ✅ Request Location Permission
  Future<bool> requestLocationPermission() async {
    PermissionStatus status = await Permission.location.request();

    if (status.isGranted) {
      return true; // Permission granted
    } else if (status.isPermanentlyDenied) {
      openAppSettings(); // Open settings for manual permission
    }
    return false; // Permission denied
  }

  /// ✅ Check if Location Service is Enabled
  Future<bool> isLocationServiceEnabled() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    return serviceEnabled;
  }

  /// ✅ Get Current Location
  Future<Position?> getCurrentLocation() async {
    bool hasPermission = await requestLocationPermission();
    if (!hasPermission) {
      return null; // Permission not granted
    }

    bool isServiceEnabled = await isLocationServiceEnabled();
    if (!isServiceEnabled) {
      print("⚠️ Please enable location services!");
      return null;
    }

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}

 */