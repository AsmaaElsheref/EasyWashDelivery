import 'dart:async';

import 'package:app/features/address/data/models/address_model.dart';
import 'package:app/features/address/presentation/manager/get_address_by_id_cubit/get_address_by_id_cubit.dart';
import 'package:app/features/address/presentation/manager/get_address_by_id_cubit/get_address_by_id_state.dart';
import 'package:app/features/branch/presentation/manager/get_branch_by_id_cubit/get_branch_by_id_cubit.dart';
import 'package:app/features/branch/presentation/manager/get_branch_by_id_cubit/get_branch_by_id_state.dart';
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:app/features/delivery_process/presentation/manager/delivery_details_cubit/delivery_details_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/delivery_details_cubit/delivery_details_state.dart';
import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_cubit.dart';
import 'package:app/features/delivery_process/presentation/manager/tracking_cubit/tracking_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../core/theme.dart';
import 'tracking_info_row.dart';

Uri buildGoogleMapsDirectionsUri(LatLng destination) {
  return Uri.https('www.google.com', '/maps/dir/', {
    'api': '1',
    'destination': '${destination.latitude},${destination.longitude}',
    'travelmode': 'driving',
    'dir_action': 'navigate',
  });
}

class TrackingMapSection extends StatefulWidget {
  const TrackingMapSection({super.key, required this.deliveryProcessId});

  final int deliveryProcessId;

  @override
  State<TrackingMapSection> createState() => _TrackingMapSectionState();
}

class _TrackingMapSectionState extends State<TrackingMapSection> {
  // Order.TrackingStatus values returned by the API. DeliveryProcess.status
  // uses a different sequence and must not be used to resolve map routes.
  static const int _waitingForCustomerPickup = 0;
  static const int _receivedFromCustomer = 1;
  static const int _arrivedAtLaundry = 2;
  static const int _laundryCompleted = 3;
  static const int _receivedFromLaundry = 4;
  static const int _shipmentLeftLaundry = 5;
  static const int _deliveredToCustomer = 6;

  bool _mapCreated = false;
  String? _mapMessage;
  Timer? _mapInitTimer;
  bool _mapUnavailable = false;
  late TrackingCubit _trackingCubit;
  List<_TrackingBranch> _validBranches = const [];
  int _selectedBranchIndex = 0;
  int _branchLoadVersion = 0;
  bool _isHydratingOrder = false;

  bool get _isArabic => context.locale.languageCode == 'ar';

  String _localized(String english, String arabic) =>
      _isArabic ? arabic : english;

  _TrackingBranch? get _selectedBranch =>
      _validBranches.isEmpty ? null : _validBranches[_selectedBranchIndex];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _loadOrder();
      _trackingCubit.startTracking();
    });

    // لو خريطة جوجل ما اتهيأتش خلال 8 ثواني (مفتاح API غير مفعّل أو مشكلة
    // شبكة) منسيبش شاشة سوداء: بنحوّل لبديل يوضح إن الخريطة غير متاحة
    // مع إمكانية فتح المسار في تطبيق خرائط جوجل.
    _mapInitTimer = Timer(const Duration(seconds: 8), () {
      if (!mounted || _mapCreated) return;
      setState(() => _mapUnavailable = true);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Cache the inherited Cubit while this element is active. Looking it up
    // through context from dispose() is unsafe because the element is already
    // deactivated at that point.
    _trackingCubit = context.read<TrackingCubit>();
  }

  @override
  void didUpdateWidget(covariant TrackingMapSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.deliveryProcessId != widget.deliveryProcessId) {
      _loadOrder();
    }
  }

  @override
  void dispose() {
    _mapInitTimer?.cancel();
    _trackingCubit.detachMap();
    _trackingCubit.stopTracking();
    super.dispose();
  }

  Future<void> _loadOrder() {
    return context
        .read<GetDeliveryProcessWithOrderDetailsByIdCubit>()
        .getDeliveryProcessWithOrderDetailsById(ID: widget.deliveryProcessId);
  }

  Future<void> _openGoogleMapsDirections() async {
    final destination = context.read<TrackingCubit>().activeRouteDestination;
    if (destination == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _localized(
              'The route destination is not available yet.',
              'وجهة المسار غير متاحة حتى الآن.',
            ),
          ),
        ),
      );
      return;
    }

    var launched = false;
    try {
      launched = await launchUrl(
        buildGoogleMapsDirectionsUri(destination),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      launched = false;
    }
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _localized('Could not open Google Maps.', 'تعذر فتح خرائط Google.'),
          ),
        ),
      );
    }
  }

  Future<void> _handleOrderDetails(
    GetDeliveryProcessWithOrderDetailsByIdSuccess state,
  ) async {
    final loadVersion = ++_branchLoadVersion;
    _isHydratingOrder = true;

    try {
      final details = state.orderDetailsByDeliveryProcessIdModel;
      final order = details.order;
      final trackingCubit = context.read<TrackingCubit>();

      trackingCubit.clearRouteLocations();
      trackingCubit.clearActiveRoute(
        keepCurrentLocation: true,
        currentLocationTitle: _localized('Current Location', 'الموقع الحالي'),
      );
      _setMapMessage(null);

      trackingCubit
        ..setReceiptAndDeliveryMethod(order?.receiptAndDeliveryMethods ?? 0)
        ..setOrderTrackingStatus(order?.trackingStatus ?? 0)
        ..setTrackingStatus(order?.trackingStatus ?? 0);

      final addressCubit = context.read<GetAddressByIdCubit>();
      final branchCubit = context.read<GetBranchByIdCubit>();

      final branches = await _loadValidBranches(
        details.branchFee,
        branchCubit,
        loadVersion,
      );
      if (!mounted || loadVersion != _branchLoadVersion) return;

      final previousBranchId = _selectedBranch?.id;
      var selectedIndex = branches.indexWhere(
        (branch) => branch.id == previousBranchId,
      );
      if (selectedIndex < 0) selectedIndex = 0;
      setState(() {
        _validBranches = branches;
        _selectedBranchIndex = selectedIndex;
      });
      _updateSelectedBranchInCubit();

      if (order?.pickupLocationId != null) {
        await addressCubit.getAddressById(ID: order!.pickupLocationId!);
      }
      if (!mounted || loadVersion != _branchLoadVersion) return;

      if (order?.deliveryLocationId != null) {
        await addressCubit.getAddressById(ID: order!.deliveryLocationId!);
      }
      if (!mounted || loadVersion != _branchLoadVersion) return;
    } finally {
      if (mounted && loadVersion == _branchLoadVersion) {
        _isHydratingOrder = false;
        _syncRoute();
      }
    }
  }

  Future<List<_TrackingBranch>> _loadValidBranches(
    List<BranchFee>? branchFees,
    GetBranchByIdCubit branchCubit,
    int loadVersion,
  ) async {
    if (branchFees == null || branchFees.isEmpty) return const [];

    final result = <_TrackingBranch>[];
    final seenBranchIds = <int>{};

    for (var index = 0; index < branchFees.length; index++) {
      if (!mounted || loadVersion != _branchLoadVersion) return const [];
      final fee = branchFees[index];
      final branchId = fee.branchId;
      if (branchId != null && seenBranchIds.contains(branchId)) continue;

      var location = _validLatLng(fee.latitude, fee.longitude);
      var name = fee.branch;

      // Older API responses only contain BranchId in BranchFee. Reuse the
      // existing branch Cubit to obtain coordinates without adding a new API.
      if (location == null && branchId != null) {
        await branchCubit.getBranchById(ID: branchId);
        if (!mounted || loadVersion != _branchLoadVersion) return const [];
        final branchState = branchCubit.state;
        if (branchState is GetBranchByIdSuccess &&
            branchState.branchByIDModel.id == branchId) {
          final branch = branchState.branchByIDModel;
          location = _validLatLng(branch.latitude, branch.longitude);
          name ??= branch.name;
        }
      }

      if (location == null) continue;
      if (branchId != null) seenBranchIds.add(branchId);
      result.add(
        _TrackingBranch(
          id: branchId ?? fee.id ?? -(index + 1),
          name: _localizedBranchName(name, index),
          location: location,
        ),
      );
    }
    return result;
  }

  String _localizedBranchName(String? name, int index) {
    final fallback = _localized('Branch ${index + 1}', 'الفرع ${index + 1}');
    if (name == null || name.trim().isEmpty) return fallback;
    if (_isArabic && RegExp(r'[A-Za-z]').hasMatch(name)) return fallback;
    return name;
  }

  void _updateSelectedBranchInCubit() {
    final selectedBranch = _selectedBranch;
    if (selectedBranch == null) return;
    _trackingCubit.setBranchLocation(
      AddressModel(
        id: selectedBranch.id,
        latitude: selectedBranch.location.latitude,
        longitude: selectedBranch.location.longitude,
      ),
    );
  }

  void _selectBranch(int index) {
    if (index == _selectedBranchIndex ||
        index < 0 ||
        index >= _validBranches.length) {
      return;
    }
    setState(() => _selectedBranchIndex = index);
    _updateSelectedBranchInCubit();
    _syncRoute();
  }

  /// Resolves the logical route for each active API tracking status.
  TrackingRoute resolveTrackingRoute({
    required int trackingStatus,
    required LatLng representativeLocation,
    required LatLng pickupLocation,
    required LatLng branchLocation,
    required LatLng deliveryLocation,
    String? branchTitle,
  }) {
    switch (trackingStatus) {
      case _waitingForCustomerPickup:
        return TrackingRoute(
          origin: representativeLocation,
          destination: pickupLocation,
          originTitle: _localized('Current Location', 'الموقع الحالي'),
          destinationTitle: _localized(
            'Customer Pickup Location',
            'موقع استلام العميل',
          ),
          destinationMarkerId: 'pickup_location',
          followsRepresentative: true,
        );
      case _receivedFromCustomer:
        return TrackingRoute(
          origin: representativeLocation,
          destination: branchLocation,
          originTitle: _localized('Current Location', 'الموقع الحالي'),
          destinationTitle:
              branchTitle ?? _localized('Laundry Location', 'موقع المغسلة'),
          destinationMarkerId: 'selected_branch',
          followsRepresentative: true,
        );
      case _laundryCompleted:
        return TrackingRoute(
          origin: representativeLocation,
          destination: branchLocation,
          originTitle: _localized('Current Location', 'الموقع الحالي'),
          destinationTitle:
              branchTitle ?? _localized('Laundry Location', 'موقع المغسلة'),
          destinationMarkerId: 'selected_branch',
          followsRepresentative: true,
        );
      case _receivedFromLaundry:
      case _shipmentLeftLaundry:
        return TrackingRoute(
          origin: representativeLocation,
          destination: deliveryLocation,
          originTitle: _localized('Current Location', 'الموقع الحالي'),
          destinationTitle: _localized(
            'Customer Delivery Location',
            'موقع تسليم العميل',
          ),
          destinationMarkerId: 'delivery_location',
          followsRepresentative: true,
        );
      default:
        throw StateError(
          'There is no active route for status $trackingStatus.',
        );
    }
  }

  void _syncRoute() {
    if (!mounted || _isHydratingOrder) return;

    final cubit = context.read<TrackingCubit>();
    final trackingStatus = cubit.trackingStatus;
    final representative = cubit.state.currentLocation;
    final pickup = _validPosition(cubit.pickupAddress);
    final selectedBranch = _selectedBranch;
    final branch = selectedBranch?.location;
    final delivery = _validPosition(cubit.deliveryAddress);

    if (trackingStatus == _arrivedAtLaundry) {
      _setMapMessage(null);
      cubit.showAvailableLocations(
        representativeLocation: representative,
        branchLocation: branch,
        branchTitle:
            selectedBranch?.name ??
            _localized('Laundry Location', 'موقع المغسلة'),
        branchSnippet: _localized(
          'The shipment is currently at this branch',
          'الشحنة موجودة حاليًا في هذا الفرع',
        ),
        currentLocationTitle: _localized('Current Location', 'الموقع الحالي'),
        preferredFocus: branch,
      );
      return;
    }

    if (trackingStatus == _deliveredToCustomer) {
      _setMapMessage(null);
      cubit.showAvailableLocations(
        representativeLocation: representative,
        deliveryLocation: delivery,
        currentLocationTitle: _localized('Current Location', 'الموقع الحالي'),
        deliveryLocationTitle: _localized(
          'Customer Delivery Location',
          'موقع تسليم العميل',
        ),
      );
      return;
    }

    final isActiveLaundryRoute =
        trackingStatus == _receivedFromCustomer ||
        trackingStatus == _laundryCompleted;

    // Missing laundry coordinates are intentionally silent. Keep the map
    // usable and show only the representative until a valid branch arrives.
    if (isActiveLaundryRoute && selectedBranch == null) {
      _setMapMessage(null);
      cubit.showAvailableLocations(
        representativeLocation: representative,
        currentLocationTitle: _localized('Current Location', 'الموقع الحالي'),
      );
      return;
    }

    String? missingLocation;
    switch (trackingStatus) {
      case _waitingForCustomerPickup:
        if (representative == null) {
          missingLocation = _localized(
            'Current location is not available.',
            'الموقع الحالي غير متاح.',
          );
        } else if (pickup == null) {
          missingLocation = _localized(
            'Customer pickup location is not available.',
            'موقع استلام العميل غير متاح.',
          );
        }
        break;
      case _receivedFromCustomer:
        if (representative == null) {
          missingLocation = _localized(
            'Current location is not available.',
            'الموقع الحالي غير متاح.',
          );
        }
        break;
      case _laundryCompleted:
        if (representative == null) {
          missingLocation = _localized(
            'Current location is not available.',
            'الموقع الحالي غير متاح.',
          );
        }
        break;
      case _receivedFromLaundry:
      case _shipmentLeftLaundry:
        if (representative == null) {
          missingLocation = _localized(
            'Current location is not available.',
            'الموقع الحالي غير متاح.',
          );
        } else if (delivery == null) {
          missingLocation = _localized(
            'Customer delivery location is not available.',
            'موقع تسليم العميل غير متاح.',
          );
        }
        break;
      default:
        missingLocation = _localized(
          'There is no active route for this order status.',
          'لا يوجد مسار نشط لحالة الطلب الحالية.',
        );
    }

    _setMapMessage(missingLocation);
    if (missingLocation != null) {
      switch (trackingStatus) {
        case _waitingForCustomerPickup:
          cubit.showAvailableLocations(
            representativeLocation: representative,
            pickupLocation: pickup,
            currentLocationTitle: _localized(
              'Current Location',
              'الموقع الحالي',
            ),
            pickupLocationTitle: _localized(
              'Customer Pickup Location',
              'موقع استلام العميل',
            ),
          );
          break;
        case _receivedFromCustomer:
        case _laundryCompleted:
          cubit.showAvailableLocations(
            representativeLocation: representative,
            branchLocation: branch,
            branchTitle:
                selectedBranch?.name ??
                _localized('Laundry Location', 'موقع المغسلة'),
            currentLocationTitle: _localized(
              'Current Location',
              'الموقع الحالي',
            ),
          );
          break;
        case _receivedFromLaundry:
        case _shipmentLeftLaundry:
          cubit.showAvailableLocations(
            representativeLocation: representative,
            deliveryLocation: delivery,
            currentLocationTitle: _localized(
              'Current Location',
              'الموقع الحالي',
            ),
            deliveryLocationTitle: _localized(
              'Customer Delivery Location',
              'موقع تسليم العميل',
            ),
          );
          break;
        default:
          cubit.showAvailableLocations(
            representativeLocation: representative,
            currentLocationTitle: _localized(
              'Current Location',
              'الموقع الحالي',
            ),
          );
      }
      return;
    }

    // The resolver has a uniform signature, while each stage only consumes two
    // of these values. Reuse a validated point for stage-irrelevant arguments.
    final fallback = representative ?? pickup ?? branch ?? delivery!;

    cubit.setTrackingRoute(
      resolveTrackingRoute(
        trackingStatus: trackingStatus,
        representativeLocation: representative ?? fallback,
        pickupLocation: pickup ?? fallback,
        branchLocation: branch ?? fallback,
        deliveryLocation: delivery ?? fallback,
        branchTitle:
            selectedBranch?.name ??
            _localized('Laundry Location', 'موقع المغسلة'),
      ),
    );
  }

  LatLng? _validPosition(AddressModel? address) {
    return _validLatLng(address?.latitude, address?.longitude);
  }

  LatLng? _validLatLng(double? latitude, double? longitude) {
    if (latitude == null || longitude == null) return null;
    if (!latitude.isFinite || !longitude.isFinite) return null;
    if (latitude < -90 || latitude > 90) return null;
    if (longitude < -180 || longitude > 180) return null;
    if (latitude == 0 && longitude == 0) return null;
    return LatLng(latitude, longitude);
  }

  void _setMapMessage(String? value) {
    if (_mapMessage == value || !mounted) return;
    setState(() => _mapMessage = value);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<
          GetDeliveryProcessWithOrderDetailsByIdCubit,
          GetDeliveryProcessWithOrderDetailsByIdState
        >(
          listener: (context, state) {
            if (state is GetDeliveryProcessWithOrderDetailsByIdSuccess) {
              _handleOrderDetails(state);
            }
          },
        ),
        BlocListener<GetAddressByIdCubit, GetAddressByIdState>(
          listener: (context, state) {
            if (state is! GetAddressByIdSuccess) return;
            final detailsState =
                context
                    .read<GetDeliveryProcessWithOrderDetailsByIdCubit>()
                    .state;
            if (detailsState
                is! GetDeliveryProcessWithOrderDetailsByIdSuccess) {
              return;
            }

            final address = state.addressByIDModel;
            final order =
                detailsState.orderDetailsByDeliveryProcessIdModel.order;
            final cubit = context.read<TrackingCubit>();
            if (address.id == order?.pickupLocationId) {
              cubit.setPickupAddress(address);
            }
            if (address.id == order?.deliveryLocationId) {
              cubit.setDeliveryAddress(address);
            }
            if (_isHydratingOrder) return;
            _syncRoute();
          },
        ),
        BlocListener<TrackingCubit, TrackingState>(
          listenWhen:
              (previous, current) =>
                  previous.currentLocation != current.currentLocation ||
                  previous.trackingStatus != current.trackingStatus ||
                  previous.locationError != current.locationError,
          listener: (context, state) {
            if (_isHydratingOrder) return;
            _syncRoute();
          },
        ),
      ],
      child: BlocBuilder<
        GetDeliveryProcessWithOrderDetailsByIdCubit,
        GetDeliveryProcessWithOrderDetailsByIdState
      >(
        builder: (context, detailsState) {
          if (detailsState is GetDeliveryProcessWithOrderDetailsByIdLoading ||
              detailsState is GetDeliveryProcessWithOrderDetailsByIdInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (detailsState is GetDeliveryProcessWithOrderDetailsByIdFailure) {
            return _MessageState(
              message:
                  _isArabic
                      ? 'تعذر تحميل بيانات تتبع الطلب.'
                      : 'Could not load order tracking details.',
              actionText: _localized('Retry', 'إعادة المحاولة'),
              onAction: _loadOrder,
            );
          }

          return BlocBuilder<TrackingCubit, TrackingState>(
            builder: (context, trackingState) {
              final routeOrigin = trackingState.originLocation;
              final cameraTarget =
                  routeOrigin ??
                  trackingState.currentLocation ??
                  const LatLng(30.0444, 31.2357);

              return Stack(
                children: [
                  if (_mapUnavailable)
                    Positioned.fill(
                      child: ColoredBox(
                        color: const Color(0xFFEFF3F7),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.map_outlined,
                                  size: 44,
                                  color: Colors.blueGrey,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _localized(
                                    'The map could not be loaded. You can still follow the route in Google Maps.',
                                    'تعذر تحميل الخريطة. يمكنك متابعة المسار من تطبيق خرائط جوجل.',
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 12),
                                ElevatedButton.icon(
                                  onPressed: _openGoogleMapsDirections,
                                  icon: const Icon(Icons.navigation),
                                  label: Text(
                                    _localized(
                                      'Open in Google Maps',
                                      'افتح في خرائط جوجل',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  else
                    GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: cameraTarget,
                        zoom: 14,
                      ),
                      onMapCreated: (controller) {
                        context.read<TrackingCubit>().attachMap(controller);
                        if (mounted) setState(() => _mapCreated = true);
                      },
                      markers: trackingState.markers,
                      polylines: trackingState.polylines,
                      myLocationEnabled: trackingState.currentLocation != null,
                      myLocationButtonEnabled: false,
                      zoomControlsEnabled: false,
                      mapToolbarEnabled: false,
                    ),
                  if (!_mapCreated && !_mapUnavailable)
                    const Positioned.fill(
                      child: ColoredBox(
                        color: Colors.white54,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),
                  Positioned(
                    top: 20,
                    left: 16,
                    right: 16,
                    child: Material(
                      elevation: 2,
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _statusText(trackingState.trackingStatus),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (trackingState.distanceKm > 0)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  _routeSummary(trackingState),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            if (trackingState.isLoadingRoute)
                              const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: LinearProgressIndicator(),
                              ),
                            if (trackingState.routeError != null &&
                                context
                                        .read<TrackingCubit>()
                                        .activeRouteDestination !=
                                    null)
                              TextButton.icon(
                                onPressed:
                                    context
                                        .read<TrackingCubit>()
                                        .retryActiveRoute,
                                icon: const Icon(Icons.refresh, size: 18),
                                label: Text(
                                  _localized(
                                    'Retry Route',
                                    'إعادة تحميل المسار',
                                  ),
                                ),
                              ),
                            if (_mapMessage != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        _mapMessage!,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.deepOrange,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    if (trackingState.locationError != null)
                                      TextButton(
                                        onPressed:
                                            context
                                                .read<TrackingCubit>()
                                                .startTracking,
                                        child: Text(
                                          _localized('Retry', 'إعادة المحاولة'),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (_validBranches.length > 1)
                    Positioned(
                      top: 112,
                      left: 16,
                      right: 16,
                      child: Material(
                        elevation: 2,
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _isArabic
                                    ? 'يحتوي هذا الطلب على ${_validBranches.length} فروع للمغسلة'
                                    : 'This order contains ${_validBranches.length} laundry branches',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                _isArabic
                                    ? 'الفرع الحالي: ${_selectedBranchIndex + 1} من ${_validBranches.length}'
                                    : 'Current branch: ${_selectedBranchIndex + 1} of ${_validBranches.length}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.black54,
                                ),
                              ),
                              const SizedBox(height: 6),
                              SizedBox(
                                height: 38,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: _validBranches.length,
                                  separatorBuilder:
                                      (_, __) => const SizedBox(width: 6),
                                  itemBuilder: (context, index) {
                                    final branch = _validBranches[index];
                                    final selected =
                                        index == _selectedBranchIndex;
                                    return ChoiceChip(
                                      selected: selected,
                                      onSelected: (_) => _selectBranch(index),
                                      avatar:
                                          selected
                                              ? const Icon(
                                                Icons.check,
                                                size: 16,
                                              )
                                              : null,
                                      label: Text(
                                        '${index + 1}. ${branch.name}',
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  Positioned(
                    bottom: 200,
                    right: 16,
                    child: FloatingActionButton.extended(
                      heroTag: 'tracking_view_route',
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      onPressed: _openGoogleMapsDirections,
                      icon: const Icon(Icons.directions),
                      label: Text(_localized('View Route', 'عرض المسار')),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  String _routeSummary(TrackingState state) {
    final remaining = formatRemainingRouteTime(
      state.routeDurationSeconds,
      isArabic: _isArabic,
    );
    final distance =
        _isArabic
            ? '${state.distanceKm.toStringAsFixed(1)} كم'
            : '${state.distanceKm.toStringAsFixed(1)} km';
    final arrival = formatRouteArrivalTime(
      state.estimatedArrivalAt,
      context.locale.toString(),
    );
    return _isArabic
        ? 'المتبقي: $remaining  •  المسافة: $distance  •  الوصول: $arrival'
        : 'Remaining: $remaining  •  Distance: $distance  •  Arrival: $arrival';
  }

  String _statusText(int trackingStatus) {
    switch (trackingStatus) {
      case _waitingForCustomerPickup:
        return _localized('Pickup from Customer', 'استلام من العميل');
      case _receivedFromCustomer:
        return _localized('Deliver to Laundry', 'توصيل إلى المغسلة');
      case _arrivedAtLaundry:
        return _localized(
          'Shipment Arrived at Laundry',
          'الشحنة وصلت إلى المغسلة',
        );
      case _laundryCompleted:
        return _localized('Pickup from Laundry', 'استلام من المغسلة');
      case _receivedFromLaundry:
        return _localized('Deliver to Customer', 'توصيل إلى العميل');
      case _shipmentLeftLaundry:
        return _localized('Shipment Left Laundry', 'الشحنة خرجت من المغسلة');
      case _deliveredToCustomer:
        return _localized('Delivered to Customer', 'تم التسليم للعميل');
      default:
        return _localized('Order tracking', 'تتبع الطلب');
    }
  }
}

class _MessageState extends StatelessWidget {
  const _MessageState({required this.message, this.actionText, this.onAction});

  final String message;
  final String? actionText;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.grey.shade100,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_off_outlined, size: 40),
              const SizedBox(height: 12),
              Text(message, textAlign: TextAlign.center),
              if (actionText != null && onAction != null) ...[
                const SizedBox(height: 12),
                ElevatedButton(onPressed: onAction, child: Text(actionText!)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _TrackingBranch {
  const _TrackingBranch({
    required this.id,
    required this.name,
    required this.location,
  });

  final int id;
  final String name;
  final LatLng location;
}
