import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Reusable in-app map popup widget displayed inside a modal bottom sheet.
/// Replaces external Google Maps navigation.
class InAppMapPopup extends StatelessWidget {
  final double latitude;
  final double longitude;
  final String? title;

  const InAppMapPopup({
    super.key,
    required this.latitude,
    required this.longitude,
    this.title,
  });

  /// Shows the map popup as a modal bottom sheet.
  /// Validates coordinates first — shows a toast if invalid.
  static void show(
    BuildContext context, {
    required double? latitude,
    required double? longitude,
    String? title,
  }) {
    if (latitude == null ||
        longitude == null ||
        latitude == 0 ||
        longitude == 0) {
      Fluttertoast.showToast(
        msg: "بيانات الموقع غير متاحة".tr(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.orange,
        textColor: Colors.white,
      );
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        final size = MediaQuery.of(dialogContext).size;

        return Dialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 24,
          ),
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: SizedBox(
            width: size.width,
            height: size.height * 0.72,
            child: InAppMapPopup(
              latitude: latitude,
              longitude: longitude,
              title: title,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final LatLng position = LatLng(latitude, longitude);

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Column(
        children: [
          /// Header with title and close button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.location_on, color: Color(0xFF0274C6)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title ?? 'الموقع'.tr(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),

          /// Google Map
          Expanded(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(target: position, zoom: 15),
              markers: {
                Marker(
                  markerId: const MarkerId('selected_location'),
                  position: position,
                  infoWindow: InfoWindow(title: title ?? 'الموقع'.tr()),
                ),
              },
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              zoomControlsEnabled: true,
              mapType: MapType.normal,
            ),
          ),
        ],
      ),
    );
  }
}
