import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

LatLng? validBranchPosition({
  required double? latitude,
  required double? longitude,
}) {
  if (latitude == null || longitude == null) return null;
  if (!latitude.isFinite || !longitude.isFinite) return null;
  if (latitude < -90 || latitude > 90) return null;
  if (longitude < -180 || longitude > 180) return null;
  if (latitude == 0 && longitude == 0) return null;
  return LatLng(latitude, longitude);
}

Future<void> showBranchLocationBottomSheet({
  required BuildContext context,
  required String branchName,
  required LatLng location,
  String? locationDescription,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder:
        (_) => BranchLocationBottomSheet(
          branchName: branchName,
          location: location,
          locationDescription: locationDescription,
        ),
  );
}

class BranchLocationBottomSheet extends StatelessWidget {
  const BranchLocationBottomSheet({
    super.key,
    required this.branchName,
    required this.location,
    this.locationDescription,
  });

  final String branchName;
  final LatLng location;
  final String? locationDescription;

  @override
  Widget build(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';

    return Container(
      height: MediaQuery.sizeOf(context).height * .70,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          const SizedBox(height: 10),
          Container(
            width: 45,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
            child: Row(
              children: [
                const Icon(Icons.local_laundry_service_outlined),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    branchName,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          Expanded(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(target: location, zoom: 16),
              markers: {
                Marker(
                  markerId: MarkerId(
                    'branch_${location.latitude}_${location.longitude}',
                  ),
                  position: location,
                  infoWindow: InfoWindow(
                    title: branchName,
                    snippet:
                        locationDescription ??
                        (isArabic
                            ? 'موقع فرع المغسلة'
                            : 'Laundry branch location'),
                  ),
                ),
              },
              mapType: MapType.normal,
              myLocationButtonEnabled: false,
              zoomControlsEnabled: true,
              mapToolbarEnabled: false,
            ),
          ),
        ],
      ),
    );
  }
}
