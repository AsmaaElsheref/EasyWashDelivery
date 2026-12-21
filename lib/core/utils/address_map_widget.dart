import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/*class AddressMapWidget extends StatefulWidget {
  const AddressMapWidget({super.key});

  @override
  State<AddressMapWidget> createState() => _AddressMapWidgetState();
}

class _AddressMapWidgetState extends State<AddressMapWidget> {
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};

  void _updateMapLocation(double lat, double lng) {
    final position = LatLng(lat, lng);

    setState(() {
      _markers = {
        Marker(
          markerId: const MarkerId("selected_location"),
          position: position,
        ),
      };
    });

    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(position, 15),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<GetAddressByIdCubit, GetAddressByIdState>(
      listener: (context, state) {
        if (state is GetAddressByIdSuccess) {
          final address = state.addressByIDModel;

          if (address.latitude != null && address.longitude != null) {
            _updateMapLocation(
              address.latitude!,
              address.longitude!,
            );
          }
        }
      },
      child: SizedBox(
        height: 250,
        child: GoogleMap(
          initialCameraPosition: const CameraPosition(
            target: LatLng(30.0444, 31.2357), // القاهرة
            zoom: 12,
          ),
          onMapCreated: (controller) {
            _mapController = controller;
          },
          markers: _markers,
        ),
      ),
    );
  }
}*/