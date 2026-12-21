import 'dart:async';

import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/utils/refresh_signals.dart';
import '../../../../core/errors/api_message.dart';
import '../../data/models/delivery_product_order_model.dart';
import '../../data/product_orders_service.dart';

/// رابط اتجاهات جوجل ماب من موقع المندوب إلى وجهة الطلب.
Uri buildGoogleMapsDirectionsUri(LatLng destination) => Uri.https(
      'www.google.com',
      '/maps/dir/',
      <String, String>{
        'api': '1',
        'destination': '${destination.latitude},${destination.longitude}',
        'travelmode': 'driving',
        'dir_action': 'navigate',
      },
    );

/// صفحة تتبع طلب المنتجات للمندوب:
/// تعرض خريطة من موقع المندوب إلى موقع العميل (الإحداثيات التي أرسلها عند الطلب)،
/// وزر «عرض المسار» يفتح تطبيق خرائط Google باتجاهات القيادة.
class ProductOrderTrackingPage extends StatefulWidget {
  const ProductOrderTrackingPage({super.key, required this.order});

  final DeliveryProductOrderModel order;

  @override
  State<ProductOrderTrackingPage> createState() =>
      _ProductOrderTrackingPageState();
}

class _ProductOrderTrackingPageState extends State<ProductOrderTrackingPage> {
  static const ProductOrdersService _service = ProductOrdersService();

  GoogleMapController? _mapController;
  LatLng? _customerLocation;
  LatLng? _representativeLocation;
  bool _mapUnavailable = false;
  Timer? _mapInitTimer;
  bool _locating = true;
  bool _delivering = false;

  DeliveryProductOrderModel get _order => widget.order;

  /// زر «تم التسليم» يظهر فقط للطلب المسند لهذا المندوب وغير المُسلَّم بعد.
  bool get _canDeliver =>
      _order.status == 2 && _order.deliveryRepresentativeId != null;

  @override
  void initState() {
    super.initState();
    _customerLocation = _validLatLng(
      _order.customerLatitude,
      _order.customerLongitude,
    );
    // لو الخريطة لم تُنشأ خلال 8 ثوانٍ (مشكلة في Google Maps) نعرض بديلاً
    // بدل شاشة سوداء.
    _mapInitTimer = Timer(const Duration(seconds: 8), () {
      if (!mounted || _mapController != null) return;
      setState(() => _mapUnavailable = true);
    });
    _loadRepresentativeLocation();
  }

  @override
  void dispose() {
    _mapInitTimer?.cancel();
    _mapController?.dispose();
    super.dispose();
  }

  LatLng? _validLatLng(double? latitude, double? longitude) {
    if (latitude == null || longitude == null) return null;
    if (!latitude.isFinite || !longitude.isFinite) return null;
    if (latitude.abs() > 90 || longitude.abs() > 180) return null;
    if (latitude == 0 && longitude == 0) return null;
    return LatLng(latitude, longitude);
  }

  Future<void> _loadRepresentativeLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        if (mounted) setState(() => _locating = false);
        return;
      }
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        if (mounted) setState(() => _locating = false);
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      if (!mounted) return;
      setState(() {
        _representativeLocation = LatLng(position.latitude, position.longitude);
        _locating = false;
      });
      _fitCamera();
    } catch (_) {
      if (mounted) setState(() => _locating = false);
    }
  }

  void _fitCamera() {
    final controller = _mapController;
    if (controller == null) return;
    final points = <LatLng>[
      if (_representativeLocation != null) _representativeLocation!,
      if (_customerLocation != null) _customerLocation!,
    ];
    if (points.isEmpty) return;
    if (points.length == 1) {
      controller.animateCamera(
        CameraUpdate.newLatLngZoom(points.first, 15),
      );
      return;
    }
    final bounds = LatLngBounds(
      southwest: LatLng(
        points.map((p) => p.latitude).reduce((a, b) => a < b ? a : b),
        points.map((p) => p.longitude).reduce((a, b) => a < b ? a : b),
      ),
      northeast: LatLng(
        points.map((p) => p.latitude).reduce((a, b) => a > b ? a : b),
        points.map((p) => p.longitude).reduce((a, b) => a > b ? a : b),
      ),
    );
    controller.animateCamera(CameraUpdate.newLatLngBounds(bounds, 70));
  }

  Set<Marker> _buildMarkers() {
    final markers = <Marker>{};
    final customer = _customerLocation;
    if (customer != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('customer_location'),
          position: customer,
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueOrange,
          ),
          infoWindow: InfoWindow(title: 'موقع العميل'.tr()),
        ),
      );
    }
    final representative = _representativeLocation;
    if (representative != null) {
      markers.add(
        Marker(
          markerId: const MarkerId('representative_location'),
          position: representative,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueAzure),
          infoWindow: InfoWindow(title: 'موقعك الحالي'.tr()),
        ),
      );
    }
    return markers;
  }

  Set<Polyline> _buildPolylines() {
    final customer = _customerLocation;
    final representative = _representativeLocation;
    if (customer == null || representative == null) return const <Polyline>{};
    return <Polyline>{
      Polyline(
        polylineId: const PolylineId('product_order_route'),
        points: <LatLng>[representative, customer],
        color: const Color(0xFF0274C6),
        width: 4,
      ),
    };
  }

  double? get _distanceKm {
    final customer = _customerLocation;
    final representative = _representativeLocation;
    if (customer == null || representative == null) {
      return _order.distanceKm > 0 ? _order.distanceKm : null;
    }
    final meters = Geolocator.distanceBetween(
      representative.latitude,
      representative.longitude,
      customer.latitude,
      customer.longitude,
    );
    return meters / 1000;
  }

  Future<void> _openDirections() async {
    final customer = _customerLocation;
    if (customer == null) {
      final address = _order.address.trim();
      if (address.isEmpty) {
        _toast('لا تتوافر إحداثيات أو عنوان للعميل.'.tr(), error: true);
        return;
      }
      final uri = Uri.https('www.google.com', '/maps/dir/', <String, String>{
        'api': '1',
        'destination': address,
        'travelmode': 'driving',
        'dir_action': 'navigate',
      });
      await _launch(uri);
      return;
    }
    await _launch(buildGoogleMapsDirectionsUri(customer));
  }

  Future<void> _launch(Uri uri) async {
    try {
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!opened && mounted) _toast('تعذر فتح خرائط Google.'.tr(), error: true);
    } catch (_) {
      if (mounted) _toast('تعذر فتح خرائط Google.'.tr(), error: true);
    }
  }

  /// تسليم الطلب للعميل من داخل شاشة التتبع.
  Future<void> _deliver() async {
    if (_delivering) return;
    setState(() => _delivering = true);
    try {
      await _service.deliver(_order.id);
      if (!mounted) return;
      DeliveryRefreshSignals.bumpProductOrders();
      _toast('productDelivered'.tr(namedArgs: {'number': _order.orderNo.toString()}));
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      _toast(_extractMessage(e), error: true);
    } finally {
      if (mounted) setState(() => _delivering = false);
    }
  }

  String _extractMessage(Object e) =>
      apiErrorMessage(e) ?? 'تعذر تنفيذ العملية. حاول مرة أخرى.'.tr();

  void _toast(String message, {bool error = false}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: error ? const Color(0xCCD32F2F) : const Color(0xCC1E293B),
      textColor: Colors.white,
      fontSize: 15,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تتبع طلب المنتجات'.tr())),
      body: Stack(
        children: [
          Positioned.fill(child: _buildMapArea()),
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: _buildOrderCard(context),
          ),
          Positioned(
            bottom: 20,
            left: 16,
            right: 16,
            child: _buildActions(context),
          ),
        ],
      ),
    );
  }

  Widget _buildMapArea() {
    if (_mapUnavailable) {
      return _buildMapFallback();
    }
    final target = _representativeLocation ??
        _customerLocation ??
        const LatLng(24.7136, 46.6753);
    return GoogleMap(
      initialCameraPosition: CameraPosition(target: target, zoom: 14),
      onMapCreated: (controller) {
        _mapController = controller;
        _mapInitTimer?.cancel();
        if (mounted) setState(() => _mapUnavailable = false);
        _fitCamera();
      },
      markers: _buildMarkers(),
      polylines: _buildPolylines(),
      myLocationEnabled: _representativeLocation != null,
      myLocationButtonEnabled: false,
      zoomControlsEnabled: false,
      mapToolbarEnabled: false,
    );
  }

  Widget _buildMapFallback() {
    return ColoredBox(
      color: Colors.grey.shade200,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.map_outlined, size: 56, color: Colors.grey),
              const SizedBox(height: 12),
              Text(
                'تعذر تحميل الخريطة، يمكنك فتح المسار مباشرة في خرائط Google.'.tr(),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _openDirections,
                icon: const Icon(Icons.directions),
                label: Text('افتح في خرائط جوجل'.tr()),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context) {
    final distance = _distanceKm;
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFF7C3AED).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'منتجات'.tr(),
                    style: TextStyle(
                      color: Color(0xFF7C3AED),
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'orderNumber'.tr(namedArgs: {'number': _order.orderNo.toString()}),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
                if (distance != null)
                  Text(
                    'distanceKm'.tr(namedArgs: {'distance': distance.toStringAsFixed(1)}),
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            _infoRow(
              Icons.location_on_outlined,
              _order.address.isEmpty ? '—' : _order.address,
            ),
            if (_order.userName.isNotEmpty)
              _infoRow(Icons.person_outline, _order.userName),
            if (_order.phoneNumber.isNotEmpty)
              _infoRow(Icons.phone_outlined, _order.phoneNumber),
            if (_customerLocation == null)
              Padding(
                padding: EdgeInsets.only(top: 4),
                child: Text(
                  'لا تتوافر إحداثيات دقيقة للعميل؛ سيتم استخدام العنوان المكتوب.'.tr(),
                  style: TextStyle(color: Colors.orange, fontSize: 12),
                ),
              ),
            if (_locating)
              Padding(
                padding: EdgeInsets.only(top: 6),
                child: Row(
                  children: [
                    SizedBox(
                      width: 12,
                      height: 12,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'جاري تحديد موقعك…'.tr(),
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: Colors.grey),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _openDirections,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0274C6),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            icon: const Icon(Icons.directions),
            label: Text(
              'عرض المسار'.tr(),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        if (_canDeliver) ...[
          const SizedBox(width: 10),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _delivering ? null : _deliver,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF16A34A),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: _delivering
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.done_all),
              label: Text(
                'تم التسليم'.tr(),
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
