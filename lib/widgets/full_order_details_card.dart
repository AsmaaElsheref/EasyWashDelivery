import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../features/delivery_process/presentation/views/in_app_map_page.dart';

import '../features/delivery_process/data/models/location_model.dart';
import '../features/delivery_process/presentation/policies/order_display_policy.dart';
import '../features/delivery_process/presentation/views/widgets/info_row.dart';
import '../features/delivery_process/presentation/views/widgets/reusable_card.dart';
import '../features/order/data/models/order_model.dart';

/*class FullOrderDetailsCard extends StatefulWidget {
  final OrdersForRepresentativeModel order;
  final List<BranchModel> branches; // ✅ لازم تبعتها

  const FullOrderDetailsCard({
    super.key,
    required this.order,
    required this.branches,
  });

  @override
  State<FullOrderDetailsCard> createState() =>
      _FullOrderDetailsCardState();
}

class _FullOrderDetailsCardState
    extends State<FullOrderDetailsCard> {

  /// ================= HELPERS =================

  String _safeLocation(String? primary, String? fallback) {
    return primary ?? fallback ?? "--";
  }

  String _formatDate(DateTime? date) {
    if (date == null) return "--";

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year;

    int hour = date.hour;
    final minute = date.minute.toString().padLeft(2, '0');

    final period = hour >= 12 ? "PM" : "AM";
    hour = hour % 12;
    if (hour == 0) hour = 12;

    return "$day-$month-$year $hour:$minute $period";
  }

  bool get _hasUrgent =>
      widget.order.items?.any((e) => e.isUrgent == true) ?? false;

  /// ================= BRANCH =================

  List<String> _getBranchNames() {
    final ids = widget.order.items
        ?.map((e) => e.branchId)
        .where((e) => e != null)
        .toSet()
        .toList() ??
        [];

    return widget.branches
        .where((b) => ids.contains(b.id))
        .map((b) => b.name ?? "--")
        .toSet()
        .toList();
  }

  String _getBranchName() {
    final names = _getBranchNames();
    return names.isNotEmpty ? names.join(" , ") : "--";
  }

  LocationModel? _getBranchLocation() {
    for (final item in widget.order.items ?? []) {
      if (item.branchLatitude != null && item.branchLongitude != null) {
        return LocationModel(
          id: item.branchId,
          name: item.branch ?? "--",
          residenceAddress: item.branch ?? "--",
          latitude: item.branchLatitude,
          longitude: item.branchLongitude,
        );
      }
    }

    return null;
  }

  /// ================= UI =================

  Widget _buildFlowSection({
    required String title,
    required IconData icon,
    required String location,
    required DateTime? from,
    required DateTime? to,
    bool isUrgent = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isUrgent ? Colors.red.shade50 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isUrgent ? Colors.red : Colors.grey.shade300,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 6),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          InfoRowWidget(label: "المكان".tr(), value: location),
          InfoRowWidget(label: "من".tr(), value: _formatDate(from)),
          InfoRowWidget(label: "إلى".tr(), value: _formatDate(to)),
        ],
      ),
    );
  }

  /// ================= FLOW =================

  List<Widget> _buildFlowDetails() {
    final order = widget.order;

    final pickupLocation =
    _safeLocation(order.pickupLocation, order.deliveryLocation);

    final deliveryLocation =
    _safeLocation(order.deliveryLocation, order.pickupLocation);

    final branchName = _getBranchName();

    /// ================= CASE 🔥 =================
    /// تسليم للمغسلة
    if (order.receiptAndDeliveryMethods == 2) {
      return [
        _buildFlowSection(
          title: "المغسلة".tr(),
          icon: Icons.store,
          location: branchName,
          from: order.deliveryTimeFrom,
          to: order.deliveryTimeTo,
        ),

        const SizedBox(height: 10),

        _buildFlowSection(
          title: "التسليم للعميل".tr(),
          icon: Icons.home,
          location: deliveryLocation,
          from: order.pickupTimeFrom,
          to: order.pickupTimeTo,
        ),
      ];
    }

    /// ================= DEFAULT =================
    return [
      _buildFlowSection(
        title: "الاستلام".tr(),
        icon: Icons.download,
        location: deliveryLocation,
        from: order.deliveryTimeFrom,
        to: order.deliveryTimeTo,
      ),

      const SizedBox(height: 10),

      if (_hasUrgent)
        Column(
          children: [
            _buildFlowSection(
              title: "التسليم (عادي)".tr(),
              icon: Icons.local_shipping_outlined,
              location: pickupLocation,
              from: order.pickupTimeFrom,
              to: order.pickupTimeTo,
            ),
            const SizedBox(height: 10),
            _buildFlowSection(
              title: "التسليم (مستعجل)".tr(),
              icon: Icons.priority_high,
              location:
              order.urgentPickupLocation ?? pickupLocation,
              from: order.urgentPickupTimeFrom,
              to: order.urgentpickupTimeTo,
              isUrgent: true,
            ),
          ],
        )
      else
        _buildFlowSection(
          title: "التسليم".tr(),
          icon: Icons.upload,
          location: pickupLocation,
          from: order.pickupTimeFrom,
          to: order.pickupTimeTo,
        ),
    ];
  }

  /// ================= RECEIPT =================

  String _receiptMethod(int? value) {
    switch (value) {
      case 1:
        return "توصيل من خلال مندوب".tr();
      case 2:
        return "تسليم للمغسلة".tr();
      case 3:
        return "استلام من المغسلة".tr();
      case 4:
        return "تسليم واستلام من المغسلة".tr();
      default:
        return "--";
    }
  }

  /// ================= BUILD =================

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// CUSTOMER
        CustomSectionCard(
          title: "معلومات العميل".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                  label: "الاسم".tr(),
                  value: widget.order.user ?? ''),
              InfoRowWidget(
                  label: "الهاتف".tr(),
                  value: widget.order.userPhoneNumber ?? ''),
              InfoRowWidget(
                  label: "العنوان".tr(),
                  value: widget.order.deliveryLocation ?? ''),
            ],
          ),
        ),

        /// FLOW
        CustomSectionCard(
          title: "تفاصيل الاستلام والتوصيل".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                label: "نوع الطلب".tr(),
                value: _receiptMethod(
                    widget.order.receiptAndDeliveryMethods),
              ),
              const SizedBox(height: 8),
              ..._buildFlowDetails(),
            ],
          ),
        ),
      ],
    );
  }
}*/
class FullOrderDetailsCard extends StatefulWidget {
  final OrderModel order;
  const FullOrderDetailsCard({super.key, required this.order});

  @override
  State<FullOrderDetailsCard> createState() => _FullOrderDetailsCardState();
}

class _FullOrderDetailsCardState extends State<FullOrderDetailsCard> {
  /// ================= BRANCH =================
  List<String> _getBranchNames() {
    return widget.order.items
            ?.map((e) => e.branch ?? "--")
            .where((name) => name != "--")
            .toSet()
            .toList() ??
        [];
  }

  /* List<String> _getBranchNames() {
    final names = widget.order.items
        ?.map((e) => e.branch)
        .where((e) => e != null)
        .toSet()
        .toList() ??
        [];

    return widget.branches
        .where((b) => ids.contains(b.id))
        .map((b) => b.name ?? "--")
        .toSet()
        .toList();
  }*/

  String _getBranchName() {
    final names = _getBranchNames();
    return names.isNotEmpty ? names.join(" , ") : "--";
  }

  LocationModel? _getBranchLocation() {
    for (final item in widget.order.items ?? []) {
      if (item.branchLatitude != null && item.branchLongitude != null) {
        return LocationModel(
          id: item.branchId,
          name: item.branch ?? "--",
          residenceAddress: item.branch ?? "--",
          latitude: item.branchLatitude,
          longitude: item.branchLongitude,
        );
      }
    }

    return null;
  }

  String _pickupLocationTypeLabel(int? type) {
    switch (type) {
      case 1:
        return "نفس موقع الاستلام والتسليم".tr();
      case 2:
        return "موقع تسليم مختلف".tr();
      case 3:
        return "موقع منفصل (عادي / مستعجل)".tr();
      default:
        return "--";
    }
  }

  String _trackingStatusLabel(int? status) {
    return orderDisplayStatusLabel(
      resolveOrderDisplayStatus(
        orderCancelled: widget.order.isCancelled == true,
        trackingStatus: status,
        deliveryConfirmed: widget.order.shipmentDeliveredToClient != null,
      ),
      isArabic: context.locale.languageCode == 'ar',
    );
  }

  IconData _trackingStatusIcon(int? status) {
    final resolved = resolveOrderDisplayStatus(
      orderCancelled: widget.order.isCancelled == true,
      trackingStatus: status,
      deliveryConfirmed: widget.order.shipmentDeliveredToClient != null,
    );
    return switch (resolved) {
      OrderDisplayStatus.cancelled => Icons.cancel_outlined,
      OrderDisplayStatus.deliveredToCustomer => Icons.check_circle_outline,
      OrderDisplayStatus.assigned => Icons.assignment_ind,
      OrderDisplayStatus.receivedFromCustomer => Icons.download_done,
      OrderDisplayStatus.arrivedAtLaundry ||
      OrderDisplayStatus.laundryCompleted => Icons.local_laundry_service,
      OrderDisplayStatus.receivedFromLaundry ||
      OrderDisplayStatus.leftLaundry => Icons.local_shipping_outlined,
      OrderDisplayStatus.unknown => Icons.help_outline,
    };
  }

  Color _trackingStatusColor(int? status) {
    final resolved = resolveOrderDisplayStatus(
      orderCancelled: widget.order.isCancelled == true,
      trackingStatus: status,
      deliveryConfirmed: widget.order.shipmentDeliveredToClient != null,
    );
    return switch (resolved) {
      OrderDisplayStatus.cancelled => Colors.red,
      OrderDisplayStatus.deliveredToCustomer => Colors.green,
      OrderDisplayStatus.assigned => Colors.blueGrey,
      OrderDisplayStatus.unknown => Colors.grey,
      _ => Colors.orange,
    };
  }

  Widget _buildTrackingStatus(int? status) {
    final color = _trackingStatusColor(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color),
      ),
      child: Row(
        children: [
          Icon(_trackingStatusIcon(status), color: color, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _trackingStatusLabel(status),
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return "--";

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year;

    int hour = date.hour;
    final minute = date.minute.toString().padLeft(2, '0');

    final period = hour >= 12 ? "PM" : "AM";
    hour = hour % 12;
    if (hour == 0) hour = 12;

    return "$day-$month-$year $hour:$minute $period";
  }

  /*String _formatDate(DateTime? date) {
    if (date == null) return "--";

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year;

    int hour = date.hour;
    final minute = date.minute.toString().padLeft(2, '0');
    final second = date.second.toString().padLeft(2, '0');

    final period = hour >= 12 ? "PM" : "AM";
    hour = hour % 12;
    if (hour == 0) hour = 12;

    return "$day-$month-$year $hour:$minute:$second $period";
  }*/
  String _formatOnlyDate(DateTime? date) {
    if (date == null) return "--";

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year;

    return "$day-$month-$year";
  }

  String _formatOnlyTime(DateTime? date) {
    if (date == null) return "--";

    int hour = date.hour;
    final minute = date.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? "PM" : "AM";

    hour = hour % 12;
    if (hour == 0) hour = 12;

    return "$hour:$minute $period";
  }

  /*Widget _buildDateRange({
    required DateTime? from,
    required DateTime? to,
  }) {
    if (from == null && to == null) return Text("--");

    final sameDay = from != null &&
        to != null &&
        from.year == to.year &&
        from.month == to.month &&
        from.day == to.day;

    if (sameDay) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_formatOnlyDate(from)),
          Text(
            "${_formatOnlyTime(from)} : ${_formatOnlyTime(to)}",
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("${"من".tr()}: ${_formatDate(from)}"),
        Text("${"إلى".tr()}: ${_formatDate(to)}"),
      ],
    );
  }*/
  Widget _buildDateRange({required DateTime? from, required DateTime? to}) {
    if (from == null || to == null) {
      return const Text("--");
    }

    DateTime adjustedTo = to;

    /// لو النهاية قبل البداية
    /// اعتبرها في اليوم التالي
    if (adjustedTo.isBefore(from)) {
      adjustedTo = adjustedTo.add(const Duration(days: 1));
    }

    final sameDay =
        from.year == adjustedTo.year &&
        from.month == adjustedTo.month &&
        from.day == adjustedTo.day;

    if (sameDay) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_formatOnlyDate(from)),
          Text("${_formatOnlyTime(from)} : ${_formatOnlyTime(adjustedTo)}"),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${"من".tr()}: ${_formatOnlyDate(from)} - ${_formatOnlyTime(from)}",
        ),
        Text(
          "${"إلى".tr()}: ${_formatOnlyDate(adjustedTo)} - ${_formatOnlyTime(adjustedTo)}",
        ),
      ],
    );
  }
  /*Widget _buildDateRange({
    required DateTime? from,
    required DateTime? to,
  }) {
    if (from == null && to == null) {
      return const Text("--");
    }
    DateTime adjustedTo = to!;

    /// لو النهاية قبل البداية
    /// أو البداية PM والنهاية AM
    /// اعتبر النهاية في اليوم التالي
    final isNextDay =
        adjustedTo.isBefore(from!) ||
            (from.hour >= 12 && adjustedTo.hour < 12);

    if (isNextDay) {
      adjustedTo = adjustedTo.add(const Duration(days: 1));
    }
    // لو وقت النهاية قبل البداية
    // اعتبر النهاية في اليوم التالي
    // DateTime adjustedTo = to!;

    /*if (adjustedTo.isBefore(from!)) {
      adjustedTo = adjustedTo.add(const Duration(days: 1));
    }*/

    final sameDay = from.year == adjustedTo.year &&
        from.month == adjustedTo.month &&
        from.day == adjustedTo.day;

    if (sameDay) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_formatOnlyDate(from)),
          Text(
            "${_formatOnlyTime(from)} : ${_formatOnlyTime(adjustedTo)}",
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${"من".tr()}: ${_formatOnlyDate(from)} - ${_formatOnlyTime(from)}",
        ),
        Text(
          "${"إلى".tr()}: ${_formatOnlyDate(adjustedTo)} - ${_formatOnlyTime(adjustedTo)}",
        ),
      ],
    );
  }*/
  /*Widget _buildDateRange({
    required DateTime? from,
    required DateTime? to,
  }) {
    if (from == null && to == null) {
      return const Text("--");
    }

    final sameDay = from != null &&
        to != null &&
        from.year == to.year &&
        from.month == to.month &&
        from.day == to.day;

    // from PM -> to AM => next day
    final isNextDay = from != null &&
        to != null &&
        from.hour >= 12 &&
        to.hour < 12;

    if (sameDay && !isNextDay) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_formatOnlyDate(from)),
          Text(
            "${_formatOnlyTime(from)} : ${_formatOnlyTime(to)}",
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${"من".tr()}: ${_formatOnlyDate(from)} - ${_formatOnlyTime(from)}",
        ),
        Text(
          "${"إلى".tr()}:     ${_formatOnlyDate(
            isNextDay ? to.add(const Duration(days: 1)) : to,
          )} - ${_formatOnlyTime(to)}",
        ),
      ],
    );
  }*/
  /*Widget _buildDateRange({
    required DateTime? from,
    required DateTime? to,
  }) {
    if (from == null && to == null) {
      return const Text("--");
    }

    final sameDay = from != null &&
        to != null &&
        from.year == to.year &&
        from.month == to.month &&
        from.day == to.day;

    // check if one AM and the other PM
    final differentPeriod = from != null &&
        to != null &&
        ((from.hour < 12 && to.hour >= 12) ||
            (from.hour >= 12 && to.hour < 12));

    if (sameDay && !differentPeriod) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_formatOnlyDate(from)),
          Text(
            "${_formatOnlyTime(from)} : ${_formatOnlyTime(to)}",
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${"من".tr()}: ${_formatOnlyDate(from)} - ${_formatOnlyTime(from)}",
        ),
        Text(
          "${"إلى".tr()}: ${_formatOnlyDate(to)} - ${_formatOnlyTime(to)}",
        ),
      ],
    );
  }*/
  /*Widget _formatDateRangeWidget(DateTime? from, DateTime? to) {
    if (from == null || to == null) {
      return Text("--");
    }

    String formatDate(DateTime d) {
      final day = d.day.toString().padLeft(2, '0');
      final month = d.month.toString().padLeft(2, '0');
      final year = d.year;
      return "$day-$month-$year";
    }

    String formatTime(DateTime d) {
      int h = d.hour;
      final period = h >= 12 ? "PM" : "AM";
      h = h % 12;
      if (h == 0) h = 12;

      final minute = d.minute.toString().padLeft(2, '0');
      return "$h:$minute $period";
    }

    final isSameDay =
        from.year == to.year &&
            from.month == to.month &&
            from.day == to.day;

    if (isSameDay) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            formatDate(from),
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text("من ${formatTime(from)} إلى ${formatTime(to)}"),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "من: ${formatDate(from)} ${formatTime(from)}",
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          "إلى: ${formatDate(to)} ${formatTime(to)}",
        ),
      ],
    );
  }*/

  /// ✅ helper لتفادي null
  String _safeLocation(String? primary, String? fallback) {
    return primary ?? fallback ?? "--";
  }

  /*List<int> _extractUniqueBranchIds(OrdersForRepresentativeModel order) {
    final ids =
        order.items
            ?.map((e) => e.branchId) // أو branchId لو متوفر
            .where((id) => id != null)
            .cast<int>()
            .toSet() // 🔥 remove duplicates
            .toList() ??
        [];

    return ids;
  }*/

  bool get _hasUrgent =>
      widget.order.items?.any((e) => e.isUrgent == true) ?? false;

  /// Opens the location in an in-app map popup (modal bottom sheet).
  /// Shows a toast if coordinates are invalid.
  void _openLocationInMaps(BuildContext context, LocationModel? location) {
    if (location == null || !location.hasValidCoordinates) {
      Fluttertoast.showToast(
        msg: "بيانات الموقع غير متاحة".tr(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.orange,
        textColor: Colors.white,
      );
      return;
    }

    InAppMapPopup.show(
      context,
      latitude: location.latitude,
      longitude: location.longitude,
      title: location.displayName,
    );
  }

  Widget _buildLocationInfoRow({
    required String label,
    required String value,
    LocationModel? location,
  }) {
    if (value.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF666666),
              ),
            ),
          ),
          Expanded(child: Text(value)),
          const SizedBox(width: 6),
          IconButton(
            constraints: const BoxConstraints.tightFor(width: 34, height: 34),
            padding: EdgeInsets.zero,
            tooltip: "عرض على الخريطة".tr(),
            icon: Icon(
              Icons.location_on,
              size: 22,
              color:
                  location?.hasValidCoordinates == true
                      ? const Color(0xFF0274C6)
                      : Colors.grey,
            ),
            onPressed: () => _openLocationInMaps(context, location),
          ),
        ],
      ),
    );
  }

  /*bool _hasUrgent(OrderModel order) {
    return order.items?.any((e) => e.isUrgent == true) ?? false;
  }*/
  /*List<String> _getBranchNames(
      OrdersForRepresentativeModel order,
      List<BranchModel> branches,
      ) {
    final ids = order.items
        ?.map((e) => e.branchId)
        .where((e) => e != null)
        .toSet()
        .toList() ?? [];

    return branches
        .where((b) => ids.contains(b.id))
        .map((b) => b.name ?? "--")
        .toSet()
        .toList();
  }
  Widget _buildBranchNames(
      OrdersForRepresentativeModel order,
      List<BranchModel> branches,
      ) {
    final names = _getBranchNames(order, branches);

    if (names.isEmpty) return Text("--");

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: names.map((name) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              const Icon(Icons.store, size: 16, color: Colors.blue),
              const SizedBox(width: 6),
              Expanded(child: Text(name)),
            ],
          ),
        );
      }).toList(),
    );
  }*/
  Widget _buildDualSection({
    required String title,
    required IconData icon,
    required String normalLocation,
    required DateTime? normalFrom,
    required DateTime? normalTo,
    required String urgentLocation,
    required DateTime? urgentFrom,
    required DateTime? urgentTo,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 🔹 العنوان
        Row(
          children: [
            Icon(icon, size: 18, color: Colors.blue),
            const SizedBox(width: 6),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),

        const SizedBox(height: 8),

        /// 🟢 عادي
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Text(
                "الاستلام".tr(),
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              InfoRowWidget(label: "المكان".tr(), value: normalLocation),
              InfoRowWidget(label: "من".tr(), value: _formatDate(normalFrom)),
              InfoRowWidget(label: "إلى".tr(), value: _formatDate(normalTo)),
            ],
          ),
        ),

        const SizedBox(height: 8),

        /// 🔴 مستعجل
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              Text(
                "مستعجل".tr(),
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              InfoRowWidget(label: "المكان".tr(), value: urgentLocation),
              InfoRowWidget(label: "من".tr(), value: _formatDate(urgentFrom)),
              InfoRowWidget(label: "إلى".tr(), value: _formatDate(urgentTo)),
            ],
          ),
        ),

        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required String location,
    required DateTime? from,
    required DateTime? to,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: Colors.blueGrey),
              const SizedBox(width: 6),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),

          const SizedBox(height: 6),

          /// 📍 Location
          Text(location, style: const TextStyle(color: Colors.black87)),

          const SizedBox(height: 6),

          /// ⏱️ Time Range
          Text(
            "${_formatDate(from)} → ${_formatDate(to)}",
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildFlowSection({
    required String title,
    required IconData icon,
    required String location,
    required DateTime? from,
    required DateTime? to,
    bool isUrgent = false,
    LocationModel? locationObj,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isUrgent ? Colors.red.shade50 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: isUrgent ? Colors.red : Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18),
              const SizedBox(width: 6),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              if (isUrgent) ...[
                const Spacer(),
                Text(
                  "مستغجل".tr(),
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),

          const SizedBox(height: 8),

          /// 📍 Location row - tappable to open in Google Maps
          GestureDetector(
            onTap: () => _openLocationInMaps(context, locationObj),
            child: Row(
              children: [
                Expanded(
                  child: InfoRowWidget(label: "المكان".tr(), value: location),
                ),
                if (locationObj != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: Icon(
                      Icons.location_on,
                      size: 18,
                      color:
                          locationObj.hasValidCoordinates
                              ? Colors.blue
                              : Colors.grey,
                    ),
                  ),
              ],
            ),
          ),
          _buildDateRange(from: from, to: to),
        ],
      ),
    );
  }

  /// ================= RECEIPT =================
  String _receiptMethod(int? value) {
    switch (value) {
      case 1:
        return "توصيل من خلال مندوب".tr();
      case 2:
        return "تسليم للمغسلة".tr();
      case 3:
        return "استلام من المغسلة".tr();
      case 4:
        return "تسليم واستلام من المغسلة".tr();
      default:
        return "--";
    }
  }

  List<Widget> _buildFlowDetails(OrderModel order) {
    final pickupLocation = _safeLocation(
      order.pickupLocation,
      order.deliveryLocation,
    );

    final deliveryLocation = _safeLocation(
      order.deliveryLocation,
      order.pickupLocation,
    );

    /// Location objects for map tap
    final pickupLocObj = order.pickupLocationObj;
    final deliveryLocObj = order.deliveryLocationObj;
    final urgentPickupLocObj = order.urgentPickupLocationObj;
    final branchLocObj = _getBranchLocation();

    /// ================= CASE 1 =================
    /// مندوب + نفس المكان
    if (order.receiptAndDeliveryMethods == 1 && order.pickupLocationType == 1) {
      return [
        _buildFlowSection(
          title: "الاستلام".tr(),
          icon: Icons.download,
          location: pickupLocation,
          from: order.pickupTimeFrom,
          to: order.pickupTimeTo,
          locationObj: pickupLocObj,
        ),

        /// 📦 DELIVERY ثابت
        const SizedBox(height: 10),

        /// ================= DELIVERY =================
        if (_hasUrgent)
          /// 🔥 split: normal + urgent
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🟢 NORMAL DELIVERY
              _buildFlowSection(
                title: "التسليم (عادي)".tr(),
                icon: Icons.local_shipping_outlined,
                location: deliveryLocation,
                from: order.deliveryTimeFrom,
                to: order.deliveryTimeTo,
                isUrgent: false,
                locationObj: deliveryLocObj,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "التسليم (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.urgentPickupLocation ?? deliveryLocation,
                from: order.urgentPickupTimeFrom,
                to: order.urgentpickupTimeTo,
                isUrgent: true,
                locationObj: urgentPickupLocObj ?? deliveryLocObj,
              ),
            ],
          )
        else
          /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title: "التسليم".tr(), // "الاستلام".tr(),
            icon: Icons.upload,
            location: deliveryLocation,
            from: order.deliveryTimeFrom,
            to: order.deliveryTimeTo,
            isUrgent: false,
            locationObj: deliveryLocObj,
          ),

        /*const SizedBox(height: 10),
        _buildFlowSection(
          title: "التسليم".tr(),
          icon: Icons.upload,
          location: deliveryLocation,
          from: order.pickupTimeFrom,
          to: order.pickupTimeTo,
          isUrgent: false,
        ),*/
      ];
    }

    /// ================= CASE 2 =================
    /// مندوب + أماكن مختلفة
    if (order.receiptAndDeliveryMethods == 1 && order.pickupLocationType == 2) {
      return [
        _buildFlowSection(
          title: "الاستلام".tr(),
          icon: Icons.download,
          location: pickupLocation,
          from: order.pickupTimeFrom,
          to: order.pickupTimeTo,
          locationObj: pickupLocObj,
        ),

        /// 📦 DELIVERY ثابت
        const SizedBox(height: 10),

        /// ================= DELIVERY =================
        if (_hasUrgent)
          /// 🔥 split: normal + urgent
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🟢 NORMAL DELIVERY
              _buildFlowSection(
                title: "التسليم (عادي)".tr(),
                icon: Icons.local_shipping_outlined,
                location: deliveryLocation,
                from: order.deliveryTimeFrom,
                to: order.deliveryTimeTo,
                isUrgent: false,
                locationObj: deliveryLocObj,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "التسليم (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.urgentPickupLocation ?? deliveryLocation,
                from: order.urgentPickupTimeFrom,
                to: order.urgentpickupTimeTo,
                isUrgent: true,
                locationObj: urgentPickupLocObj ?? deliveryLocObj,
              ),
            ],
          )
        else
          /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title: "التسليم".tr(),
            icon: Icons.upload,
            location: deliveryLocation,
            from: order.deliveryTimeFrom,
            to: order.deliveryTimeTo,
            isUrgent: false,
            locationObj: deliveryLocObj,
          ),
      ];
    }

    /// ================= CASE 3 =================
    /// استلام من المغسلة + split (urgent / normal)
    if (order.receiptAndDeliveryMethods == 1 && order.pickupLocationType == 3) {
      return [
        /// 🟢 NORMAL PICKUP
        _buildFlowSection(
          title: "الاستلام".tr(),
          icon: Icons.store,
          location: order.pickupLocation ?? pickupLocation,
          from: order.pickupTimeFrom,
          to: order.pickupTimeTo,
          locationObj: pickupLocObj,
        ),
        /* const SizedBox(height: 10),

        /// 🔴 URGENT PICKUP
        _buildFlowSection(
          title: "استلام (مستعجل)".tr(),
          icon: Icons.priority_high,
          location:
          order.urgentPickupLocation ?? pickupLocation,
          from: order.urgentPickupTimeFrom,
          to: order.urgentpickupTimeTo,
          isUrgent: true,
        ),*/
        /// 📦 DELIVERY ثابت
        const SizedBox(height: 10),

        /// ================= DELIVERY =================
        if (_hasUrgent)
          /// 🔥 split: normal + urgent
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🟢 NORMAL DELIVERY
              _buildFlowSection(
                title: "التسليم (عادي)".tr(),
                icon: Icons.local_shipping_outlined,
                location: deliveryLocation,
                from: order.deliveryTimeFrom,
                to: order.deliveryTimeTo,
                isUrgent: false,
                locationObj: deliveryLocObj,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "التسليم (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.urgentPickupLocation ?? deliveryLocation,
                from: order.urgentPickupTimeFrom,
                to: order.urgentpickupTimeTo,
                isUrgent: true,
                locationObj: urgentPickupLocObj ?? deliveryLocObj,
              ),
            ],
          )
        else
          /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title: "التسليم".tr(),
            icon: Icons.upload,
            location: deliveryLocation,
            from: order.deliveryTimeFrom,
            to: order.deliveryTimeTo,
            isUrgent: false,
            locationObj: deliveryLocObj,
          ),
      ];
    }

    /// تسليم للمغسلة
    if (order.receiptAndDeliveryMethods == 2) {
      final branchNames = _getBranchNames().join(" - ");

      return [
        /// 🏪 المغسلة
        _buildFlowSection(
          title: "استلام من المغسله".tr(),
          icon: Icons.store,
          location: branchNames.isNotEmpty ? branchNames : "--",
          from: order.pickupTimeFrom,
          to: order.pickupTimeTo,
          locationObj: branchLocObj,
        ),

        const SizedBox(height: 10),

        /// ================= DELIVERY =================
        if (_hasUrgent)
          /// 🔥 split: normal + urgent
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🟢 NORMAL DELIVERY
              _buildFlowSection(
                title: "التسليم (عادي)".tr(),
                icon: Icons.local_shipping_outlined,
                location: pickupLocation,
                from: order.deliveryTimeFrom,
                to: order.deliveryTimeTo,
                isUrgent: false,
                locationObj: pickupLocObj,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "التسليم (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.urgentPickupLocation ?? deliveryLocation,
                from: order.urgentPickupTimeFrom,
                to: order.urgentpickupTimeTo,
                isUrgent: true,
                locationObj: urgentPickupLocObj ?? deliveryLocObj,
              ),
            ],
          )
        else
          /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title: "التسليم".tr(),
            icon: Icons.upload,
            location: deliveryLocation,
            from: order.deliveryTimeFrom,
            to: order.deliveryTimeTo,
            isUrgent: false,
            locationObj: deliveryLocObj,
          ),
        /*/// 🚚 التسليم
          _buildFlowSection(
            title: "مكان التسليم".tr(),
            icon: Icons.local_shipping,
            location: _safeLocation(order.deliveryLocation, "--"),
            from: order.pickupTimeFrom,
            to: order.pickupTimeTo,
          ),*/
      ];
    }
    if (order.receiptAndDeliveryMethods == 3) {
      final branchNames = _getBranchNames().join(" - ");

      return [
        /// ================= DELIVERY =================
        /// 🔥 split: normal + urgent
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🟢 NORMAL DELIVERY
            _buildFlowSection(
              title: "استلام".tr(),
              icon: Icons.store,
              location: order.pickupLocation ?? pickupLocation,
              from: order.pickupTimeFrom,
              to: order.pickupTimeTo,
              locationObj: pickupLocObj,
            ),

            /*_buildFlowSection(
              title: "استلام ".tr(),
              icon: Icons.local_shipping_outlined,
              location: deliveryLocation,
              from: order.deliveryTimeFrom,
              to: order.deliveryTimeTo,
              isUrgent: false,
            ),*/
            const SizedBox(height: 10),

            /// 🏪 المغسلة
            _buildFlowSection(
              title: "المغسله (تسليم عادى)".tr(),
              icon: Icons.store,
              location: branchNames.isNotEmpty ? branchNames : "--",
              from: order.deliveryTimeFrom,
              to: order.deliveryTimeTo,
              locationObj: branchLocObj,
            ),
            const SizedBox(height: 10),

            /// 🏪 المغسلة
            /// 🔴 URGENT DELIVERY
            _buildFlowSection(
              title: "المغسله (تسليم مستعجل)".tr(),
              icon: Icons.priority_high,
              location: branchNames.isNotEmpty ? branchNames : "--",
              //  location: order.urgentPickupLocation ?? deliveryLocation,
              from: order.urgentPickupTimeFrom,
              to: order.urgentpickupTimeTo,
              isUrgent: true,
              locationObj: branchLocObj,
            ),
          ],
        ),
        /*/// 🚚 التسليم
          _buildFlowSection(
            title: "مكان التسليم".tr(),
            icon: Icons.local_shipping,
            location: _safeLocation(order.deliveryLocation, "--"),
            from: order.pickupTimeFrom,
            to: order.pickupTimeTo,
          ),*/
      ];
    }
    if (order.receiptAndDeliveryMethods == 4) {
      final branchNames = _getBranchNames().join(" - ");

      return [
        /// ================= DELIVERY =================
        /// 🔥 split: normal + urgent
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*/// 🟢 NORMAL DELIVERY
            _buildFlowSection(
              title: "استلام ".tr(),
              icon: Icons.local_shipping_outlined,
              location: pickupLocation,
              from: order.pickupTimeFrom,
              to: order.pickupTimeTo,
              isUrgent: false,
            ),

            const SizedBox(height: 10),*/

            /// 🏪 المغسلة
            _buildFlowSection(
              title: "المغسلة".tr(),
              icon: Icons.store,
              location: branchNames.isNotEmpty ? branchNames : "--",
              from: order.deliveryTimeFrom,
              to: order.deliveryTimeTo,
              locationObj: branchLocObj,
            ),
          ],
        ),
        /*/// 🚚 التسليم
          _buildFlowSection(
            title: "مكان التسليم".tr(),
            icon: Icons.local_shipping,
            location: _safeLocation(order.deliveryLocation, "--"),
            from: order.pickupTimeFrom,
            to: order.pickupTimeTo,
          ),*/
      ];
    }

    /// ================= DEFAULT =================
    /// fallback للحالات التانية
    return [
      _buildFlowSection(
        title: "الاستلام".tr(),
        icon: Icons.download,
        location: pickupLocation,
        from: order.pickupTimeFrom,
        to: order.pickupTimeTo,
        isUrgent: false,
        locationObj: pickupLocObj,
      ),

      const SizedBox(height: 10),

      /// ================= DELIVERY =================
      if (_hasUrgent)
        /// 🔥 split: normal + urgent
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🟢 NORMAL DELIVERY
            _buildFlowSection(
              // "الاستلام".tr(),
              title: "التسليم (عادي)".tr(),
              icon: Icons.local_shipping_outlined,
              location: deliveryLocation,
              from: order.deliveryTimeFrom,
              to: order.deliveryTimeTo,
              isUrgent: false,
              locationObj: deliveryLocObj,
            ),

            const SizedBox(height: 10),

            /// 🔴 URGENT DELIVERY
            _buildFlowSection(
              title: "التسليم (مستعجل)".tr(),
              icon: Icons.priority_high,
              location: order.urgentPickupLocation ?? deliveryLocation,
              from: order.urgentPickupTimeFrom,
              to: order.urgentpickupTimeTo,
              isUrgent: true,
              locationObj: urgentPickupLocObj ?? deliveryLocObj,
            ),
          ],
        )
      else
        /// 🟢 NORMAL ONLY
        _buildFlowSection(
          title: "التسليم".tr(),
          icon: Icons.upload,
          location: deliveryLocation,
          from: order.deliveryTimeFrom,
          to: order.deliveryTimeTo,
          isUrgent: false,
          locationObj: deliveryLocObj,
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final storedDistance = formatStoredDistance(
      widget.order.distanceKm,
      isArabic: context.locale.languageCode == 'ar',
    );
    return Column(
      children: [
        /// ================= CUSTOMER =================
        CustomSectionCard(
          title: "معلومات العميل".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                label: "الاسم".tr(),
                value: widget.order.user ?? '',
              ),
              InfoRowWidget(
                label: "الهاتف".tr(),
                value: widget.order.userPhoneNumber ?? '',
              ),
              _buildLocationInfoRow(
                label: "العنوان".tr(),
                value: widget.order.deliveryLocation ?? '',
                location: widget.order.deliveryLocationObj,
              ),

              /*InfoRowWidget(
                label: "العنوان".tr(),
                value: widget.order.deliveryLocation ?? '',
              ),*/
            ],
          ),
        ),
        /* CustomSectionCard(
          title: "حالة التتبع".tr(),
          child: _buildTrackingStatus(widget.order.trackingStatus),
        ),*/

        /// ================= FLOW =================
        CustomSectionCard(
          title: "تفاصيل الاستلام والتوصيل".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                label: "نوع الطلب".tr(),
                value: _receiptMethod(widget.order.receiptAndDeliveryMethods),
              ),

              widget.order.receiptAndDeliveryMethods == 1
                  ? InfoRowWidget(
                    label: "نوع موقع الاستلام".tr(),
                    value: _pickupLocationTypeLabel(
                      widget.order.pickupLocationType,
                    ),
                  )
                  : SizedBox(),
              const SizedBox(height: 8),

              ..._buildFlowDetails(widget.order),
            ],
          ),
        ),

        /// ================= ORDER INFO =================
        CustomSectionCard(
          title: "بيانات الطلب".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                label: "رقم الطلب".tr(),
                value: widget.order.orderNo?.toString() ?? '',
              ),
              InfoRowWidget(
                label: "الوصف".tr(),
                value: widget.order.description ?? '',
              ),
              InfoRowWidget(
                label: "تاريخ الطلب".tr(),
                value: _formatDate(widget.order.orderDate),
              ),
              InfoRowWidget(
                label: "نوع الاستلام".tr(),
                value: _receiptMethod(widget.order.receiptAndDeliveryMethods),
              ),
              if (storedDistance != null)
                InfoRowWidget(label: "المسافة".tr(), value: storedDistance),
              InfoRowWidget(
                label: "طريقة الدفع".tr(),
                value: resolvePaymentMethodLabel(
                  widget.order.paymentMethod,
                  isArabic: context.locale.languageCode == 'ar',
                ),
              ),
            ],
          ),
        ),
        CustomSectionCard(
          title: "حالة الطلب".tr(),
          child: _buildTrackingStatus(widget.order.trackingStatus),
        ),
        /*/// ================= TIMES =================*/
        /*  CustomSectionCard(
          title: "مواعيد الطلب".tr(),
          child: Column(
            children: [
              InfoRowWidget(label: "استلام من", value: _formatDate(order.pickupTimeFrom)),
              InfoRowWidget(label: "استلام إلى", value: _formatDate(order.pickupTimeTo)),
              InfoRowWidget(label: "تسليم من", value: _formatDate(order.deliveryTimeFrom)),
              InfoRowWidget(label: "تسليم إلى", value: _formatDate(order.deliveryTimeTo)),
            ],
          ),
        ),*/

        /*/// ================= PRICE =================
        CustomSectionCard(
          title: "التكلفة".tr(),
          child: Column(
            children: [
              InfoRowWidget(label: "سعر المنتجات", value: "${order.itemsTotalPrice ?? 0}"),
              InfoRowWidget(label: "رسوم الخدمة", value: "${order.serviceFees ?? 0}"),
              InfoRowWidget(label: "الضريبة", value: "${order.valueAddedTax ?? 0}"),
              InfoRowWidget(label: "رسوم التوصيل", value: "${order.deliveryFees ?? 0}"),
            ],
          ),
        ),*/

        /*/// ================= STATUS =================
        CustomSectionCard(
          title: "حالة الطلب".tr(),
          child: Column(
            children: [
              InfoRowWidget(label: "Tracking Status", value: "${order.trackingStatus ?? '--'}"),
              InfoRowWidget(label: "Order Status", value: "${order.orderStatus ?? '--'}"),
              InfoRowWidget(label: "ملغي", value: (order.isCancelled ?? false) ? "نعم" : "لا"),
              InfoRowWidget(label: "تم الاسترجاع", value: (order.refunded ?? false) ? "نعم" : "لا"),
            ],
          ),
        ),*/

        /*/// ================= COUPON =================
        if (order.coupon != null)
          CustomSectionCard(
            title: "الكوبون".tr(),
            child: Column(
              children: [
                InfoRowWidget(label: "الكود", value: order.coupon ?? ''),
                InfoRowWidget(
                  label: "عدد الكوبونات",
                  value: order.userCoupons?.length.toString() ?? "0",
                ),
              ],
            ),
          ),

        /// ================= IMAGES =================
        if ((order.deliveryImages?.isNotEmpty ?? false) ||
            (order.receiptImages?.isNotEmpty ?? false))
          CustomSectionCard(
            title: "الصور".tr(),
            child: Column(
              children: [
                InfoRowWidget(
                  label: "صور التسليم",
                  value: order.deliveryImages?.length.toString() ?? "0",
                ),
                InfoRowWidget(
                  label: "صور الاستلام",
                  value: order.receiptImages?.length.toString() ?? "0",
                ),
              ],
            ),
          ),

        /// ================= NOTES =================
        CustomSectionCard(
          title: "ملاحظات".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                label: "ملاحظات داخلية",
                value: order.internalNotes ?? "--",
              ),
              InfoRowWidget(
                label: "سبب الإلغاء",
                value: order.cancelledBy ?? "--",
              ),
            ],
          ),
        ),*/
      ],
    );
  }
}

/*class FullOrderDetailsCard extends StatelessWidget {
  final OrderModel order;

  const FullOrderDetailsCard({
    super.key,
    required this.order,
  });

  String _formatDate(DateTime? date) {
    if (date == null) return "--";
    return "${date.year}-${date.month}-${date.day} ${date.hour}:${date.minute}";
  }
  List<Widget> _buildFlowDetails(OrderModel order) {

    /// ✅ الحالة الخاصة: نفس الموقع + pickupLocationType = 1
    if (order.pickupLocationType == 1 &&
        order.pickupLocationId != null &&
        order.deliveryLocationId != null &&
        order.pickupLocationId == order.deliveryLocationId) {

      return [
        InfoRowWidget(
          label: "الموقع",
          value: _safeLocation(order.pickupLocation, order.deliveryLocation),
        ),

        const SizedBox(height: 10),

        /// ⏱️ عرض الوقت بشكل مختصر
        InfoRowWidget(
          label: "ميعاد التسليم",
          value:
          "${_formatDate(order.pickupTimeFrom)} → ${_formatDate(order.pickupTimeTo)}",
        ),
        InfoRowWidget(
          label: "ميعاد الاستلام",
          value:
          "${_formatDate(order.deliveryTimeFrom)} → ${_formatDate(order.deliveryTimeTo)}",
        ),
      ];
    }

    /// ✅ الحالة العادية: نفس الموقع لكن مش type = 1
    if (order.pickupLocationId != null &&
        order.deliveryLocationId != null &&
        order.pickupLocationId == order.deliveryLocationId) {

      return [
        InfoRowWidget(
          label: "الموقع (استلام + تسليم)",
          value: _safeLocation(order.pickupLocation, order.deliveryLocation),
        ),

        const SizedBox(height: 10),

        /// 📦 التسليم
        const Divider(),
        InfoRowWidget(
          label: "📦 التسليم من",
          value: _formatDate(order.pickupTimeFrom),
        ),
        InfoRowWidget(
          label: "📦 التسليم إلى",
          value: _formatDate(order.pickupTimeTo),
        ),

        const SizedBox(height: 8),

        /// 📥 الاستلام
        const Divider(),
        InfoRowWidget(
          label: "📥 الاستلام من",
          value: _formatDate(order.deliveryTimeFrom),
        ),
        InfoRowWidget(
          label: "📥 الاستلام إلى",
          value: _formatDate(order.deliveryTimeTo),
        ),
      ];
    }

    /// 👇 باقي الحالات زي ما هي
    switch (order.receiptAndDeliveryMethods) {
      case 1:
        return [
          InfoRowWidget(
            label: "مكان الاستلام",
            value: order.deliveryLocation ?? "--",
          ),
          InfoRowWidget(
            label: "ميعاد الاستلام",
            value: _formatDate(order.pickupTimeFrom),
          ),

          const SizedBox(height: 8),

          InfoRowWidget(
            label: "مكان التسليم",
            value: order.deliveryLocation ?? "--",
          ),
          InfoRowWidget(
            label: "ميعاد التسليم",
            value: _formatDate(order.deliveryTimeFrom),
          ),
        ];

      case 2:
        return [
          InfoRowWidget(
            label: "مكان التسليم",
            value: order.pickupLocation ?? "--",
          ),
          InfoRowWidget(
            label: "ميعاد التسليم",
            value: _formatDate(order.pickupTimeFrom),
          ),
        ];

      case 3:
        return [
          InfoRowWidget(
            label: "مكان الاستلام",
            value: order.pickupLocation ?? "--",
          ),
          InfoRowWidget(
            label: "ميعاد الاستلام",
            value: _formatDate(order.deliveryTimeFrom),
          ),
        ];

      case 4:
        return [
          InfoRowWidget(
            label: "مكان التسليم",
            value: order.pickupLocation ?? "--",
          ),
          InfoRowWidget(
            label: "ميعاد التسليم",
            value: _formatDate(order.pickupTimeFrom),
          ),

          const SizedBox(height: 8),

          InfoRowWidget(
            label: "مكان الاستلام",
            value: order.deliveryLocation ?? "--",
          ),
          InfoRowWidget(
            label: "ميعاد الاستلام",
            value: _formatDate(order.deliveryTimeFrom),
          ),
        ];

      default:
        return [
          InfoRowWidget(label: "البيانات", value: "--"),
        ];
    }
  }
  /*List<Widget> _buildFlowDetails(OrderModel order) {

    /// 👇 باقي الحالات زي ما هي
    switch (order.receiptAndDeliveryMethods) {

      case 1:
        return [
          InfoRowWidget(
            label: "مكان التسليم",
            value: order.deliveryLocation ?? "--",
          ),
          InfoRowWidget(label: "تسليم من", value: _formatDate(order.deliveryTimeFrom)),
          InfoRowWidget(label: "تسليم إلى", value: _formatDate(order.deliveryTimeTo)),

          const SizedBox(height: 8),
          InfoRowWidget(
            label: "مكان الاستلام",
            value: order.pickupLocation ?? "--",
          ),
          InfoRowWidget(label: " استلام من", value: _formatDate(order.pickupTimeFrom)),
          InfoRowWidget(label: " استلام إلى", value: _formatDate(order.pickupTimeTo)),


          /* InfoRowWidget(
            label: "ميعاد التسليم",
            value: _formatDate(order.deliveryTimeFrom),
          ),*/
        ];

      case 2:
        return [
          InfoRowWidget(
            label: "مكان التسليم",
            value: order.deliveryLocation ?? "--",
          ),
          InfoRowWidget(label: "تسليم من", value: _formatDate(order.deliveryTimeFrom)),
          InfoRowWidget(label: "تسليم إلى", value: _formatDate(order.deliveryTimeTo)),
          /* InfoRowWidget(
            label: "ميعاد التسليم",
            value: _formatDate(order.pickupTimeFrom),
          ),*/
        ];

      case 3:
        return [
          InfoRowWidget(
            label: "مكان الاستلام",
            value: order.pickupLocation ?? "--",
          ),
          InfoRowWidget(label: "استلام من", value: _formatDate(order.pickupTimeFrom)),
          InfoRowWidget(label: "استلام إلى", value: _formatDate(order.pickupTimeTo)),
          /*InfoRowWidget(
            label: "ميعاد الاستلام",
            value: _formatDate(order.pickupTimeFrom),
          ),*/
        ];

      case 4:
        return [
          InfoRowWidget(
            label: "مكان التسليم",
            value: order.pickupLocation ?? "--",
          ),
          InfoRowWidget(
            label: "ميعاد التسليم",
            value: _formatDate(order.pickupTimeFrom),
          ),

          const SizedBox(height: 8),

          InfoRowWidget(
            label: "مكان الاستلام",
            value: order.deliveryLocation ?? "--",
          ),
          InfoRowWidget(
            label: "ميعاد الاستلام",
            value: _formatDate(order.deliveryTimeFrom),
          ),
        ];

      default:
        return [
          InfoRowWidget(label: "البيانات", value: "--"),
        ];
    }
  }*/
  /*List<Widget> _buildTimes(OrderModel order) {
    switch (order.receiptAndDeliveryMethods) {
      case 1:
        return [
          InfoRowWidget(
            label: "وقت الاستلام",
            value: _formatDate(order.pickupTimeFrom),
          ),
        ];

      case 2:
        return [
          InfoRowWidget(
            label: "وقت التسليم للمغسلة",
            value: _formatDate(order.pickupTimeFrom),
          ),
        ];

      case 3:
        return [
          InfoRowWidget(
            label: "وقت الاستلام من المغسلة",
            value: _formatDate(order.deliveryTimeFrom),
          ),
        ];

      case 4:
        return [
          InfoRowWidget(
            label: "وقت التسليم",
            value: _formatDate(order.pickupTimeFrom),
          ),
          InfoRowWidget(
            label: "وقت الاستلام",
            value: _formatDate(order.deliveryTimeFrom),
          ),
        ];

      default:
        return [
          InfoRowWidget(label: "الوقت", value: "--"),
        ];
    }
  }*/
  String _paymentMethod(int? value) {
    switch (value) {
      case 1:
        return "كاش".tr();
      case 2:
        return "أونلاين".tr();
      default:
        return "--";
    }
  }

  String _receiptMethod(int? value) {
    switch (value) {
      case 1:
        return "توصيل من خلال مندوب".tr();
      case 2:
        return "تسليم للمغسلة".tr();
      case 3:
        return "استلام من المغسلة".tr();
      case 4:
        return "تسليم واستلام من المغسلة".tr();
      default:
        return "--";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        /// ================= CUSTOMER =================
        CustomSectionCard(
          title: "معلومات العميل".tr(),
          child: Column(
            children: [
              InfoRowWidget(label: "الاسم".tr(), value: order.user ?? ''),
              InfoRowWidget(label: "الهاتف".tr(), value: order.userPhoneNumber ?? ''),
              InfoRowWidget(label: "العنوان".tr(), value: order.deliveryLocation ?? ''),
            ],
          ),
        ),
        CustomSectionCard(
          title: "تفاصيل الاستلام والتوصيل".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                label: "نوع الطلب",
                value: _receiptMethod(order.receiptAndDeliveryMethods),
              ),

              const SizedBox(height: 8),

              /// 📍 LOCATIONS (dynamic)
              ..._buildFlowDetails(order),
            ],
          ),
        ),
        /// ================= ORDER INFO =================
        CustomSectionCard(
          title: "بيانات الطلب".tr(),
          child: Column(
            children: [
              InfoRowWidget(label: "رقم الطلب", value: order.orderNo?.toString() ?? ''),
              InfoRowWidget(label: "الوصف", value: order.description ?? ''),
              InfoRowWidget(label: "تاريخ الطلب", value: _formatDate(order.orderDate)),
              InfoRowWidget(label: "نوع الاستلام", value: _receiptMethod(order.receiptAndDeliveryMethods)),
              InfoRowWidget(label: "طريقة الدفع", value: _paymentMethod(order.paymentMethod)),
            ],
          ),
        ),

        /// ================= TIMES =================
        CustomSectionCard(
          title: "مواعيد الطلب".tr(),
          child: Column(
            children: [
              InfoRowWidget(label: " استلام من", value: _formatDate(order.pickupTimeFrom)),
              InfoRowWidget(label: " استلام إلى", value: _formatDate(order.pickupTimeTo)),
              InfoRowWidget(label: "تسليم من", value: _formatDate(order.deliveryTimeFrom)),
              InfoRowWidget(label: "تسليم إلى", value: _formatDate(order.deliveryTimeTo)),
            ],
          ),
        ),

        /// ================= PRICE =================
        CustomSectionCard(
          title: "التكلفة".tr(),
          child: Column(
            children: [
              InfoRowWidget(label: "سعر المنتجات", value: "${order.itemsTotalPrice ?? 0}"),
              InfoRowWidget(label: "رسوم الخدمة", value: "${order.serviceFees ?? 0}"),
              InfoRowWidget(label: "الضريبة", value: "${order.valueAddedTax ?? 0}"),
              InfoRowWidget(label: "رسوم التوصيل", value: "${order.deliveryFees ?? 0}"),
            ],
          ),
        ),

        /// ================= STATUS =================
        CustomSectionCard(
          title: "حالة الطلب".tr(),
          child: Column(
            children: [
              InfoRowWidget(label: "Tracking Status", value: "${order.trackingStatus ?? '--'}"),
              InfoRowWidget(label: "Order Status", value: "${order.orderStatus ?? '--'}"),
              InfoRowWidget(label: "ملغي", value: (order.isCancelled ?? false) ? "نعم" : "لا"),
              InfoRowWidget(label: "تم الاسترجاع", value: (order.refunded ?? false) ? "نعم" : "لا"),
            ],
          ),
        ),

        /// ================= COUPON =================
        if (order.coupon != null)
          CustomSectionCard(
            title: "الكوبون".tr(),
            child: Column(
              children: [
                InfoRowWidget(label: "الكود", value: order.coupon ?? ''),
                InfoRowWidget(
                  label: "عدد الكوبونات",
                  value: order.userCoupons?.length.toString() ?? "0",
                ),
              ],
            ),
          ),

        /// ================= IMAGES =================
        if ((order.deliveryImages?.isNotEmpty ?? false) ||
            (order.receiptImages?.isNotEmpty ?? false))
          CustomSectionCard(
            title: "الصور".tr(),
            child: Column(
              children: [
                InfoRowWidget(
                  label: "صور التسليم",
                  value: order.deliveryImages?.length.toString() ?? "0",
                ),
                InfoRowWidget(
                  label: "صور الاستلام",
                  value: order.receiptImages?.length.toString() ?? "0",
                ),
              ],
            ),
          ),

        /// ================= NOTES =================
        CustomSectionCard(
          title: "ملاحظات".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                label: "ملاحظات داخلية",
                value: order.internalNotes ?? "--",
              ),
              InfoRowWidget(
                label: "سبب الإلغاء",
                value: order.cancelledBy ?? "--",
              ),
            ],
          ),
        ),
      ],
    );
  }
}*/
