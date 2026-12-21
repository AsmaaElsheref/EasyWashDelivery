import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../features/delivery_process/data/models/order_with_details_model.dart';
import '../../../features/delivery_process/presentation/policies/order_display_policy.dart';
import '../../../features/delivery_process/presentation/views/widgets/info_row.dart';
import '../../../features/delivery_process/presentation/views/widgets/reusable_card.dart';
import '../../../features/profile/domain/representative_display_policy.dart';
import '../../../features/profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../../../features/profile/persentation/manager/get_current_user_cubit/get_current_user_state.dart';

class HistoryOrderDetailsInfo extends StatefulWidget {
  final DeliveryProcessWithOrderDetailsMODEL order;
  const HistoryOrderDetailsInfo({super.key, required this.order});

  @override
  State<HistoryOrderDetailsInfo> createState() =>
      _HistoryOrderDetailsInfoState();
}

class _HistoryOrderDetailsInfoState extends State<HistoryOrderDetailsInfo> {
  /// ================= BRANCH =================
  List<String> _getBranchNames() {
    return widget.order.order?.items
            ?.map((e) => e.branch)
            .where(hasValidText)
            .map((name) => name!.trim())
            .toSet()
            .toList() ??
        [];
  }

  String _pickupLocationTypeLabel(int? type) {
    switch (type) {
      case 1:
        return "نفس موقع الاستلام والتسليم".tr();
      case 2:
        return "موقع استلام مختلف".tr();
      case 3:
        return "موقع منفصل (عادي / مستعجل)".tr();
      default:
        return "--";
    }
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

  Widget _buildDateRange({required DateTime? from, required DateTime? to}) {
    if (from == null && to == null) return const Text("--");

    final sameDay =
        from != null &&
        to != null &&
        from.year == to.year &&
        from.month == to.month &&
        from.day == to.day;

    if (sameDay) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_formatOnlyDate(from)),
          Text("${_formatOnlyTime(from)} : ${_formatOnlyTime(to)}"),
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
  }

  /// ✅ helper لتفادي null
  String _safeLocation(String? primary, String? fallback) {
    if (hasValidText(primary)) return primary!.trim();
    if (hasValidText(fallback)) return fallback!.trim();
    return "--";
  }

  String _displayText(String? value) =>
      hasValidText(value) ? value!.trim() : "--";

  bool get _hasUrgent =>
      widget.order.order?.items?.any((e) => e.isUrgent == true) ?? false;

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

          InfoRowWidget(label: "المكان".tr(), value: location),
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

  List<Widget> _buildFlowDetails(DeliveryProcessWithOrderDetailsMODEL order) {
    final pickupLocation = _safeLocation(order.order!.pickupLocation, null);

    final deliveryLocation = _safeLocation(order.order!.deliveryLocation, null);

    /// ================= CASE 1 =================
    /// مندوب + نفس المكان
    if (order.order!.receiptAndDeliveryMethods == 1 &&
        order.order!.pickupLocationType == 1) {
      return [
        _buildFlowSection(
          title: "الاستلام".tr(),
          icon: Icons.download,
          location: pickupLocation,
          from: order.order!.pickupTimeFrom,
          to: order.order!.pickupTimeTo,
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
                from: order.order!.deliveryTimeFrom,
                to: order.order!.deliveryTimeTo,
                isUrgent: false,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "التسليم (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.order!.urgentPickupLocation ?? deliveryLocation,
                from: order.order!.urgentPickupTimeFrom,
                to: order.order!.urgentpickupTimeTo,
                isUrgent: true,
              ),
            ],
          )
        else
          /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title: "التسليم".tr(), // "الاستلام".tr(),
            icon: Icons.upload,
            location: deliveryLocation,
            from: order.order!.deliveryTimeFrom,
            to: order.order!.deliveryTimeTo,
            isUrgent: false,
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
    if (order.order!.receiptAndDeliveryMethods == 1 &&
        order.order!.pickupLocationType == 2) {
      return [
        _buildFlowSection(
          title: "الاستلام".tr(),
          icon: Icons.download,
          location: pickupLocation,
          from: order.order!.pickupTimeFrom,
          to: order.order!.pickupTimeTo,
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
                from: order.order!.deliveryTimeFrom,
                to: order.order!.deliveryTimeTo,
                isUrgent: false,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "التسليم (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.order!.urgentPickupLocation ?? deliveryLocation,
                from: order.order!.urgentPickupTimeFrom,
                to: order.order!.urgentpickupTimeTo,
                isUrgent: true,
              ),
            ],
          )
        else
          /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title: "التسليم".tr(),
            icon: Icons.upload,
            location: deliveryLocation,
            from: order.order!.deliveryTimeFrom,
            to: order.order!.deliveryTimeTo,
            isUrgent: false,
          ),
      ];
    }

    /// ================= CASE 3 =================
    /// استلام من المغسلة + split (urgent / normal)
    if (order.order!.receiptAndDeliveryMethods == 1 &&
        order.order!.pickupLocationType == 3) {
      return [
        /// 🟢 NORMAL PICKUP
        _buildFlowSection(
          title: "الاستلام".tr(),
          icon: Icons.store,
          location: order.order!.pickupLocation ?? pickupLocation,
          from: order.order!.pickupTimeFrom,
          to: order.order!.pickupTimeTo,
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
                from: order.order!.deliveryTimeFrom,
                to: order.order!.deliveryTimeTo,
                isUrgent: false,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "التسليم (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.order!.urgentPickupLocation ?? deliveryLocation,
                from: order.order!.urgentPickupTimeFrom,
                to: order.order!.urgentpickupTimeTo,
                isUrgent: true,
              ),
            ],
          )
        else
          /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title: "التسليم".tr(),
            icon: Icons.upload,
            location: deliveryLocation,
            from: order.order!.deliveryTimeFrom,
            to: order.order!.deliveryTimeTo,
            isUrgent: false,
          ),
      ];
    }

    /// تسليم للمغسلة
    if (order.order!.receiptAndDeliveryMethods == 2) {
      final branchNames = _getBranchNames().join(" - ");

      return [
        /// 🏪 المغسلة
        _buildFlowSection(
          title: "استلام من المغسله".tr(),
          icon: Icons.store,
          location: branchNames.isNotEmpty ? branchNames : "--",
          from: order.order!.pickupTimeFrom,
          to: order.order!.pickupTimeTo,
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
                from: order.order!.deliveryTimeFrom,
                to: order.order!.deliveryTimeTo,
                isUrgent: false,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "التسليم (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.order!.urgentPickupLocation ?? deliveryLocation,
                from: order.order!.urgentPickupTimeFrom,
                to: order.order!.urgentpickupTimeTo,
                isUrgent: true,
              ),
            ],
          )
        else
          /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title: "التسليم".tr(),
            icon: Icons.upload,
            location: deliveryLocation,
            from: order.order!.deliveryTimeFrom,
            to: order.order!.deliveryTimeTo,
            isUrgent: false,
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
    if (order.order!.receiptAndDeliveryMethods == 3) {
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
              location: order.order!.pickupLocation ?? pickupLocation,
              from: order.order!.pickupTimeFrom,
              to: order.order!.pickupTimeTo,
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
              from: order.order!.deliveryTimeFrom,
              to: order.order!.deliveryTimeTo,
            ),
            const SizedBox(height: 10),

            /// 🏪 المغسلة
            /// 🔴 URGENT DELIVERY
            _buildFlowSection(
              title: "المغسله (تسليم مستعجل)".tr(),
              icon: Icons.priority_high,
              location: branchNames.isNotEmpty ? branchNames : "--",
              //  location: order.urgentPickupLocation ?? deliveryLocation,
              from: order.order!.urgentPickupTimeFrom,
              to: order.order!.urgentpickupTimeTo,
              isUrgent: true,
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
    if (order.order!.receiptAndDeliveryMethods == 4) {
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
              from: order.order!.deliveryTimeFrom,
              to: order.order!.deliveryTimeTo,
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
        from: order.order!.pickupTimeFrom,
        to: order.order!.pickupTimeTo,
        isUrgent: false,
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
              from: order.order!.deliveryTimeFrom,
              to: order.order!.deliveryTimeTo,
              isUrgent: false,
            ),

            const SizedBox(height: 10),

            /// 🔴 URGENT DELIVERY
            _buildFlowSection(
              title: "التسليم (مستعجل)".tr(),
              icon: Icons.priority_high,
              location: order.order!.urgentPickupLocation ?? deliveryLocation,
              from: order.order!.urgentPickupTimeFrom,
              to: order.order!.urgentpickupTimeTo,
              isUrgent: true,
            ),
          ],
        )
      else
        /// 🟢 NORMAL ONLY
        _buildFlowSection(
          title: "التسليم".tr(),
          icon: Icons.upload,
          location: deliveryLocation,
          from: order.order!.deliveryTimeFrom,
          to: order.order!.deliveryTimeTo,
          isUrgent: false,
        ),
    ];
  }

  /*List<Widget> _buildFlowDetails(DeliveryProcessWithOrderDetailsMODEL order) {
    final pickupLocation = _safeLocation(
      order.order?.pickupLocation,
      order.order?.pickupLocation,
    );

    final deliveryLocation = _safeLocation(
      order.order?.deliveryLocation,
      order.order?.deliveryLocation,
    );

    /// ================= CASE 1 =================
    /// مندوب + نفس المكان

    if (order.order?.receiptAndDeliveryMethods == 1 && order.order?.pickupLocationType == 1) {
      return [
        _buildFlowSection(
          title:"التسليم".tr(),
          icon: Icons.download,
          location: deliveryLocation,
          from: order.order?.deliveryTimeFrom,
          to: order.order?.deliveryTimeTo,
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
                title: "الاستلام (عادي)".tr(),
                icon: Icons.local_shipping_outlined,
                location: pickupLocation,
                from: order.order?.pickupTimeFrom,
                to: order.order?.pickupTimeTo,
                isUrgent: false,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "الاستلام (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.order?.urgentPickupLocation ?? pickupLocation,
                from: order.order?.urgentPickupTimeFrom,
                to: order.order?.urgentpickupTimeTo,
                isUrgent: true,
              ),
            ],
          )
        else
        /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title:"الاستلام".tr(), // "الاستلام".tr(),
            icon: Icons.upload,
            location: pickupLocation,
            from: order.order?.pickupTimeFrom,
            to: order.order?.pickupTimeTo,
            isUrgent: false,
          ),
      ];
    }

    /// ================= CASE 2 =================
    /// مندوب + أماكن مختلفة
    if (order.order?.receiptAndDeliveryMethods == 1 && order.order?.pickupLocationType == 2) {
      return [
        _buildFlowSection(
          title:  "التسليم".tr(),
          icon: Icons.download,
          location: deliveryLocation,
          from: order.order?.deliveryTimeFrom,
          to: order.order?.deliveryTimeTo,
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
                title: "الاستلام (عادي)".tr(),
                icon: Icons.local_shipping_outlined,
                location: pickupLocation,
                from: order.order?.pickupTimeFrom,
                to: order.order?.pickupTimeTo,
                isUrgent: false,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "الاستلام (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.order?.urgentPickupLocation ?? pickupLocation,
                from: order.order?.urgentPickupTimeFrom,
                to: order.order?.urgentpickupTimeTo,
                isUrgent: true,
              ),
            ],
          )
        else
        /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title:"الاستلام".tr(),
            icon: Icons.upload,
            location: pickupLocation,
            from: order.order?.pickupTimeFrom,
            to: order.order?.pickupTimeTo,
            isUrgent: false,
          ),
      ];
    }

    /// ================= CASE 3 =================
    /// استلام من المغسلة + split (urgent / normal)
    if (order.order?.receiptAndDeliveryMethods == 1 && order.order?.pickupLocationType == 3) {
      return [
        /// 🟢 NORMAL PICKUP
        _buildFlowSection(
          title:"التسليم".tr(),
          icon: Icons.store,
          location: order.order?.deliveryLocation ?? deliveryLocation,
          from: order.order?.deliveryTimeFrom,
          to: order.order?.deliveryTimeTo,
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
                title: "استلام (عادي)".tr(),
                icon: Icons.local_shipping_outlined,
                location: pickupLocation,
                from: order.order?.pickupTimeFrom,
                to: order.order?.pickupTimeTo,
                isUrgent: false,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "استلام (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.order?.urgentPickupLocation ?? pickupLocation,
                from: order.order?.urgentPickupTimeFrom,
                to: order.order?.urgentpickupTimeTo,
                isUrgent: true,
              ),
            ],
          )
        else
        /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title: "استلام".tr(),
            icon: Icons.upload,
            location: pickupLocation,
            from: order.order?.pickupTimeFrom,
            to: order.order?.pickupTimeTo,
            isUrgent: false,
          ),
      ];
    }

    /// تسليم للمغسلة
    if (order.order?.receiptAndDeliveryMethods == 2) {
      final branchNames = _getBranchNames().join(" - ");

      return [
        /// 🏪 المغسلة
        _buildFlowSection(
          title: "المغسلة".tr(),
          icon: Icons.store,
          location: branchNames.isNotEmpty ? branchNames : "--",
          from: order.order?.deliveryTimeFrom,
          to: order.order?.deliveryTimeTo,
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
                title: "استلام (عادي)".tr(),
                icon: Icons.local_shipping_outlined,
                location: pickupLocation,
                from: order.order?.pickupTimeFrom,
                to: order.order?.pickupTimeTo,
                isUrgent: false,
              ),

              const SizedBox(height: 10),

              /// 🔴 URGENT DELIVERY
              _buildFlowSection(
                title: "استلام (مستعجل)".tr(),
                icon: Icons.priority_high,
                location: order.order?.urgentPickupLocation ?? pickupLocation,
                from: order.order?.urgentPickupTimeFrom,
                to: order.order?.urgentpickupTimeTo,
                isUrgent: true,
              ),
            ],
          )
        else
        /// 🟢 NORMAL ONLY
          _buildFlowSection(
            title: "استلام".tr(),
            icon: Icons.upload,
            location: pickupLocation,
            from: order.order?.pickupTimeFrom,
            to: order.order?.pickupTimeTo,
            isUrgent: false,
          ),
      ];
    }
    if (order.order?.receiptAndDeliveryMethods == 3) {
      final branchNames = _getBranchNames().join(" - ");

      return [
        /// ================= DELIVERY =================
        /// 🔥 split: normal + urgent
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🟢 NORMAL DELIVERY
            _buildFlowSection(
              title: "استلام ".tr(),
              icon: Icons.local_shipping_outlined,
              location: pickupLocation,
              from: order.order?.pickupTimeFrom,
              to: order.order?.pickupTimeTo,
              isUrgent: false,
            ),

            const SizedBox(height: 10),

            /// 🏪 المغسلة
            _buildFlowSection(
              title: "المغسلة".tr(),
              icon: Icons.store,
              location: branchNames.isNotEmpty ? branchNames : "--",
              from: order.order?.deliveryTimeFrom,
              to: order.order?.deliveryTimeTo,
            ),
          ],
        ),
      ];
    }
    if (order.order?.receiptAndDeliveryMethods == 4) {
      final branchNames = _getBranchNames().join(" - ");

      return [
        /// ================= DELIVERY =================
        /// 🔥 split: normal + urgent
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🏪 المغسلة
            _buildFlowSection(
              title: "المغسلة".tr(),
              icon: Icons.store,
              location: branchNames.isNotEmpty ? branchNames : "--",
              from: order.order?.pickupTimeFrom,
              to: order.order?.pickupTimeTo,
            ),
          ],
        ),
      ];
    }
    /// ================= DEFAULT =================
    /// fallback للحالات التانية
    return [
      _buildFlowSection(
        title: "التسليم".tr(),
        icon: Icons.download,
        location: deliveryLocation,
        from: order.order?.deliveryTimeFrom,
        to: order.order?.deliveryTimeTo,
        isUrgent: false,
      ),

      const SizedBox(height: 10),

      /// ================= DELIVERY =================
      if (_hasUrgent)
      /// 🔥 split: normal + urgent
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🟢 NORMAL DELIVERY
            _buildFlowSection( // "الاستلام".tr(),
              title: "الاستلام (عادي)".tr(),
              icon: Icons.local_shipping_outlined,
              location: pickupLocation,
              from: order.order?.pickupTimeFrom,
              to: order.order?.pickupTimeTo,
              isUrgent: false,
            ),

            const SizedBox(height: 10),

            /// 🔴 URGENT DELIVERY
            _buildFlowSection(
              title: "الاستلام (مستعجل)".tr(),
              icon: Icons.priority_high,
              location: order.order?.urgentPickupLocation ?? pickupLocation,
              from: order.order?.urgentPickupTimeFrom,
              to: order.order?.urgentpickupTimeTo,
              isUrgent: true,
            ),
          ],
        )
      else
      /// 🟢 NORMAL ONLY
        _buildFlowSection(
          title: "الاستلام".tr(),
          icon: Icons.upload,
          location: pickupLocation,
          from: order.order?.pickupTimeFrom,
          to: order.order?.pickupTimeTo,
          isUrgent: false,
        ),
    ];
  }*/
  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final o = order.order;
    final isArabic = context.locale.languageCode == 'ar';
    final representativeNames = representativeDisplayNames(
      nameAr: order.representativeNameAr,
      nameEn: order.representativeNameEn,
    );
    final fallbackText = isArabic ? 'غير محدد' : 'Not specified';
    final storedDistance = formatStoredDistance(
      order.distanceKm,
      isArabic: isArabic,
    );
    final displayStatus = resolveOrderDisplayStatus(
      orderCancelled: o?.isCancelled == true,
      deliveryProcessCancelled: order.isCancelled == true,
      trackingStatus: o?.trackingStatus,
      deliveryConfirmed:
          o?.shipmentDeliveredToClient != null ||
          order.deliveredToClientAt != null,
    );
    final currentUserState = context.watch<GetCurrentUserCubit>().state;
    final currentRepresentative =
        currentUserState is GetCurrentUserSuccess
            ? currentUserState.representative
            : null;
    final canSeeDeliveryFee =
        currentRepresentative != null &&
        RepresentativePricingPolicy.canSeeDeliveryFee(currentRepresentative);
    final representativeDeliveryFee = order.deliveryFees;
    final receiptImageUrls =
        order.receiptImages
            ?.map((image) => image.imageUrl)
            .where(hasValidText)
            .map((url) => url!.trim())
            .toList() ??
        const <String>[];
    final deliveryImageUrls =
        order.deliveryImages
            ?.map((image) => image.imageUrl)
            .where(hasValidText)
            .map((url) => url!.trim())
            .toList() ??
        const <String>[];

    return Column(
      children: [
        // ======== REPRESENTATIVE ========
        CustomSectionCard(
          title: "معلومات المندوب".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                label: "الاسم".tr(),
                value:
                    representativeNames.isNotEmpty
                        ? representativeNames.first
                        : fallbackText,
              ),
              if (representativeNames.length > 1)
                InfoRowWidget(
                  label: "الاسم (إنجليزي)".tr(),
                  value: representativeNames[1],
                ),
              InfoRowWidget(
                label: "تاريخ التعيين".tr(),
                value: _formatDate(order.assignedAt),
              ),
              if (storedDistance != null)
                InfoRowWidget(label: "المسافة".tr(), value: storedDistance),
            ],
          ),
        ),

        // ======== CUSTOMER ========
        CustomSectionCard(
          title: "معلومات العميل".tr(),
          child: Column(
            children: [
              InfoRowWidget(label: "الاسم".tr(), value: _displayText(o?.user)),
              InfoRowWidget(
                label: "الهاتف".tr(),
                value: _displayText(o?.userPhoneNumber),
              ),
              InfoRowWidget(
                label: "عنوان التوصيل".tr(),
                value: _safeLocation(o?.deliveryLocation, null),
              ),
            ],
          ),
        ),

        /*// ======== TRACKING STATUS ========
        CustomSectionCard(
          title: "حالة التتبع".tr(),
          child: _buildTrackingStatus(o?.trackingStatus),
        ),*/

        // ======== TIMELINE ========
        CustomSectionCard(
          title: "مراحل التوصيل".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                label: "تاريخ التعيين".tr(),
                value: _formatDate(order.assignedAt),
              ),
              InfoRowWidget(
                label: "الاستلام من العميل".tr(),
                value: _formatDate(order.pickedFromClientAt),
              ),
              InfoRowWidget(
                label: "التسليم للمغسلة".tr(),
                value: _formatDate(order.deliveredToLaundryAt),
              ),
              InfoRowWidget(
                label: "الاستلام من المغسلة".tr(),
                value: _formatDate(order.pickedFromLaundryAt),
              ),
              InfoRowWidget(
                label: "التسليم للعميل".tr(),
                value: _formatDate(order.deliveredToClientAt),
              ),
              if (order.isCancelled == true) ...[
                InfoRowWidget(
                  label: "تاريخ الإلغاء".tr(),
                  value: _formatDate(order.cancelledAt),
                ),
                InfoRowWidget(
                  label: "سبب الإلغاء".tr(),
                  value: _displayText(order.cancelReason),
                ),
              ],
            ],
          ),
        ),

        // ======== FLOW (pickup/delivery details) ========
        if (o != null)
          CustomSectionCard(
            title: "تفاصيل الاستلام والتوصيل".tr(),
            child: Column(
              children: [
                InfoRowWidget(
                  label: "نوع الطلب".tr(),
                  value: _receiptMethod(o.receiptAndDeliveryMethods),
                ),
                InfoRowWidget(
                  label: "نوع موقع الاستلام".tr(),
                  value: _pickupLocationTypeLabel(o.pickupLocationType),
                ),
                const SizedBox(height: 8),
                ..._buildFlowDetails(order),
              ],
            ),
          ),

        // ======== ORDER INFO ========
        CustomSectionCard(
          title: "بيانات الطلب".tr(),
          child: Column(
            children: [
              InfoRowWidget(
                label: "رقم الطلب".tr(),
                value: o?.orderNo?.toString() ?? '--',
              ),
              InfoRowWidget(
                label: "الوصف".tr(),
                value: _displayText(o?.description),
              ),
              InfoRowWidget(
                label: "تاريخ الطلب".tr(),
                value: _formatDate(o?.orderDate),
              ),
              InfoRowWidget(
                label: "حالة الطلب".tr(),
                value: orderDisplayStatusLabel(
                  displayStatus,
                  isArabic: isArabic,
                ),
              ),
              InfoRowWidget(
                label: "طريقة الدفع".tr(),
                value: resolvePaymentMethodLabel(
                  o?.paymentMethod,
                  isArabic: isArabic,
                ),
              ),
            ],
          ),
        ),

        // ======== ITEMS ========
        if ((o?.items?.isNotEmpty ?? false) ||
            (canSeeDeliveryFee &&
                representativeDeliveryFee != null &&
                representativeDeliveryFee > 0))
          CustomSectionCard(
            title:
                isArabic
                    ? "الخدمات (${o?.items?.length ?? 0})"
                    : "Services (${o?.items?.length ?? 0})",
            child: Column(
              children: [
                ...?o?.items?.map((item) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color:
                          item.isUrgent == true
                              ? Colors.red.shade50
                              : Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color:
                            item.isUrgent == true
                                ? Colors.red.shade200
                                : Colors.grey.shade300,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                _displayText(item.service),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            if (item.isUrgent == true)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  "مستعجل".tr(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        InfoRowWidget(
                          label: "الفئة".tr(),
                          value: _displayText(item.categoryName),
                        ),
                        InfoRowWidget(
                          label: "القسم الرئيسي".tr(),
                          value: _displayText(item.mainSection),
                        ),
                        InfoRowWidget(
                          label: "نوع القطعة".tr(),
                          value: _displayText(item.pieceType),
                        ),
                        InfoRowWidget(
                          label: "الفرع".tr(),
                          value: _displayText(item.branch),
                        ),
                        InfoRowWidget(
                          label: "عدد القطع".tr(),
                          value: item.numberOfPieces?.toString() ?? '--',
                        ),
                      ],
                    ),
                  );
                }),
                if (canSeeDeliveryFee &&
                    representativeDeliveryFee != null &&
                    representativeDeliveryFee > 0) ...[
                  if (o?.items?.isNotEmpty ?? false) const Divider(),
                  InfoRowWidget(
                    label:
                        isArabic
                            ? "قيمة التوصيل الخاصة بك"
                            : "Your delivery fee",
                    value:
                        isArabic
                            ? "${representativeDeliveryFee.toStringAsFixed(2)} ر.س"
                            : "SAR ${representativeDeliveryFee.toStringAsFixed(2)}",
                  ),
                ],
              ],
            ),
          ),

        // ======== IMAGES ========
        if (receiptImageUrls.isNotEmpty)
          CustomSectionCard(
            title: "صور الاستلام".tr(),
            child: _buildImageRow(context, receiptImageUrls),
          ),

        if (deliveryImageUrls.isNotEmpty)
          CustomSectionCard(
            title: "صور التسليم".tr(),
            child: _buildImageRow(context, deliveryImageUrls),
          ),

        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildImageRow(BuildContext context, List<String> images) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: images.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          return GestureDetector(
            onTap: () => _showFullImage(context, images[i]),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                images[i],
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder:
                    (_, __, ___) => const Icon(
                      Icons.broken_image,
                      size: 40,
                      color: Colors.grey,
                    ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showFullImage(BuildContext context, String url) {
    showDialog(
      context: context,
      builder:
          (_) => Dialog(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppBar(
                  automaticallyImplyLeading: false,
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                Image.network(
                  url,
                  fit: BoxFit.contain,
                  errorBuilder:
                      (_, __, ___) => const Padding(
                        padding: EdgeInsets.all(16),
                        child: Icon(Icons.broken_image, size: 64),
                      ),
                ),
              ],
            ),
          ),
    );
  }
}
