import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../features/branch/presentation/widgets/branch_location_bottom_sheet.dart';
import '../../features/chat/chat_launcher.dart';
import '../../features/branch/presentation/manager/get_branch_by_id_cubit/get_branch_by_id_cubit.dart';
import '../../features/branch/presentation/manager/get_branch_by_id_cubit/get_branch_by_id_state.dart';
import '../../features/delivery_process/data/models/delivery_process_model.dart';
import '../../features/delivery_process/data/models/location_model.dart';
import '../../features/delivery_process/presentation/manager/delivery_details_cubit/delivery_details_cubit.dart';
import '../../features/delivery_process/presentation/manager/delivery_details_cubit/delivery_details_state.dart';
import '../../features/delivery_process/presentation/views/widgets/order_items_section.dart';
import '../../features/order/data/models/order_model.dart';
import '../../features/profile/domain/representative_display_policy.dart';
import '../../features/profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../../features/profile/persentation/manager/get_current_user_cubit/get_current_user_state.dart';
import 'dart:ui' as ui;

import '../theme.dart';

class OrderDetailsDialog extends StatefulWidget {
  const OrderDetailsDialog({super.key});

  @override
  State<OrderDetailsDialog> createState() => _OrderDetailsDialogState();
}

class _OrderDetailsDialogState extends State<OrderDetailsDialog> {
  final Map<String, LatLng> _resolvedBranchLocations = {};
  final Set<String> _loadingBranchLocations = {};

  String _orderTypeText(OrderModel order) {
    final items = order.items ?? const [];
    final hasUrgent = items.any((item) => item.isUrgent == true);
    final hasRegular = items.any((item) => item.isUrgent != true);

    if (hasUrgent && hasRegular) {
      return _localized('Regular and Urgent', 'عادي ومستعجل');
    }
    if (hasUrgent) return _localized('Urgent', 'مستعجل');
    return _localized('Regular', 'عادي');
  }

  bool isUrgentOrder(OrderModel order) {
    return order.items?.any((item) => item.isUrgent == true) ?? false;
  }

  String _formatRange(DateTime? from, DateTime? to) {
    if (from == null && to == null) {
      return "لم يتم تحديده".tr();
    }

    String format(DateTime d) =>
        "${d.day}/${d.month} ${d.hour}:${d.minute.toString().padLeft(2, '0')}";

    if (from != null && to != null) {
      /// لو وقت النهاية أقل من البداية
      /// يبقى المقصود اليوم التالي
      if (to.isBefore(from)) {
        to = to.add(const Duration(days: 1));
      }

      return "${format(from)} - ${format(to)}";
    } else if (from != null) {
      return format(from);
    } else {
      return format(to!);
    }
  }

  /*String _formatRange(DateTime? from, DateTime? to) {
    if (from == null && to == null) return "لم يتم تحديده".tr();

    String format(DateTime d) =>
        "${d.day}/${d.month} ${d.hour}:${d.minute.toString().padLeft(2, '0')}";

    if (from != null && to != null) {
      return "${format(from)} - ${format(to)}";
    } else if (from != null) {
      return format(from);
    } else {
      return format(to!);
    }
  }*/
  Widget _buildTimeRow({
    required IconData icon,
    required String title,
    required String time,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey),
          const SizedBox(width: 8),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),

          Directionality(
            textDirection: ui.TextDirection.ltr,
            child: Text(time, style: const TextStyle(color: Colors.blueGrey)),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderLocationRow({
    required String title,
    required String value,
    required LocationModel? location,
  }) {
    final position = validBranchPosition(
      latitude: location?.latitude,
      longitude: location?.longitude,
    );
    final canOpen = position != null;

    return InkWell(
      onTap:
          canOpen
              ? () => showBranchLocationBottomSheet(
                context: context,
                branchName: value,
                location: position,
                locationDescription: title,
              )
              : null,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 18,
              color: canOpen ? const Color(0xff2563EB) : Colors.grey,
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 105,
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            Expanded(
              child: Text(
                value,
                textAlign: TextAlign.end,
                style: TextStyle(
                  color: canOpen ? const Color(0xff2563EB) : Colors.blueGrey,
                  fontWeight: canOpen ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _localized(String english, String arabic) =>
      context.locale.languageCode == 'ar' ? arabic : english;

  String _branchKey(BranchFee branch, int index) {
    if (branch.branchId != null) return 'branch_${branch.branchId}';
    if (branch.id != null) return 'fee_${branch.id}';
    return 'item_${branch.branch}_${index + 1}';
  }

  String _branchName(BranchFee branch, int index) {
    final name = branch.branch?.trim();
    final fallback = _localized('Branch ${index + 1}', 'الفرع ${index + 1}');
    if (name == null || name.isEmpty) return fallback;
    if (context.locale.languageCode == 'ar' &&
        RegExp(r'[A-Za-z]').hasMatch(name)) {
      return fallback;
    }
    return name;
  }

  Future<void> _openBranchLocation(BranchFee branch, int index) async {
    final key = _branchKey(branch, index);
    if (_loadingBranchLocations.contains(key)) return;

    var location =
        validBranchPosition(
          latitude: branch.latitude,
          longitude: branch.longitude,
        ) ??
        _resolvedBranchLocations[key];

    final branchId = branch.branchId;
    if (location == null && branchId != null) {
      setState(() => _loadingBranchLocations.add(key));
      final cubit = context.read<GetBranchByIdCubit>();
      await cubit.getBranchById(ID: branchId);
      if (!mounted) return;

      final branchState = cubit.state;
      if (branchState is GetBranchByIdSuccess &&
          branchState.branchByIDModel.id == branchId) {
        location = validBranchPosition(
          latitude: branchState.branchByIDModel.latitude,
          longitude: branchState.branchByIDModel.longitude,
        );
        if (location != null) _resolvedBranchLocations[key] = location;
      }

      setState(() => _loadingBranchLocations.remove(key));
    }

    if (!mounted || location == null) return;
    await showBranchLocationBottomSheet(
      context: context,
      branchName: _branchName(branch, index),
      location: location,
    );
  }

  Widget _buildLaundryLocationRow({
    required BranchFee? branch,
    required LatLng? location,
  }) {
    if (branch != null && location != null) {
      _resolvedBranchLocations[_branchKey(branch, 0)] = location;
    }
    final isLoading =
        branch != null &&
        _loadingBranchLocations.contains(_branchKey(branch, 0));
    final canOpen =
        branch != null && (location != null || branch.branchId != null);

    return InkWell(
      onTap:
          canOpen && !isLoading ? () => _openBranchLocation(branch, 0) : null,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            const Icon(Icons.map_outlined, size: 18, color: Colors.grey),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'موقع المغسلة'.tr(),
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
            ),
            if (isLoading)
              const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else ...[
              Text(
                canOpen
                    ? _localized('View branch location', 'عرض موقع الفرع')
                    : _localized('Unavailable', 'غير متاح'),
                style: TextStyle(
                  color: canOpen ? const Color(0xff2563EB) : Colors.grey,
                  fontWeight: canOpen ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
              const SizedBox(width: 5),
              Icon(
                Icons.location_on_outlined,
                size: 20,
                color: canOpen ? const Color(0xff2563EB) : Colors.grey,
              ),
            ],
          ],
        ),
      ),
    );
  }

  // Kept temporarily for compatibility with older dialog layouts.
  // ignore: unused_element
  Widget _buildOrderItemsSection(OrderModel order) {
    final items = order.items ?? const <OrderItems>[];
    final title = _localized('Order items', 'قطع الطلب');

    if (items.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(
              _localized(
                'No order items are available.',
                'لا توجد قطع متاحة لهذا الطلب.',
              ),
              style: const TextStyle(color: Colors.blueGrey),
            ),
          ],
        ),
      );
    }

    final groupedItems = <String, List<OrderItems>>{};
    final branchNames = <String, String>{};
    for (final item in items) {
      final branchName = item.branch?.trim();
      final hasBranch = branchName != null && branchName.isNotEmpty;
      final key =
          item.branchId != null
              ? 'id_${item.branchId}'
              : hasBranch
              ? 'name_$branchName'
              : 'other';
      groupedItems.putIfAbsent(key, () => <OrderItems>[]).add(item);
      branchNames[key] =
          hasBranch ? branchName : _localized('Other branch', 'فرع آخر');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.checkroom_outlined, color: Color(0xff2563EB)),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...groupedItems.entries.map(
          (group) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  branchNames[group.key]!,
                  style: const TextStyle(
                    color: Color(0xff2563EB),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(height: 16),
                ...group.value.map(_buildOrderItemCard),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOrderItemCard(OrderItems item) {
    final quantity = item.numberOfPieces ?? 1;
    final pieceName = _firstNonEmpty([
      item.pieceType,
      item.categoryName,
      item.mainSection,
      item.service,
    ]);
    final serviceName = _firstNonEmpty([item.service, item.mainSection]);
    final category = _firstNonEmpty([item.categoryName, item.mainSection]);
    final imageUrl = item.serviceImage?.trim();
    final price = item.price ?? item.servicePrice;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child:
                imageUrl != null && imageUrl.isNotEmpty
                    ? Image.network(
                      imageUrl,
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => _itemImagePlaceholder(),
                    )
                    : _itemImagePlaceholder(),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$pieceName × $quantity',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 3),
                Text(
                  serviceName,
                  style: const TextStyle(color: Colors.blueGrey),
                ),
                const SizedBox(height: 8),
                _buildItemInfo(_localized('Category', 'التصنيف'), category),
                if (item.isUrgent == true) ...[
                  const SizedBox(height: 3),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        size: 17,
                        color: Colors.red,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _localized('Urgent', 'مستعجل'),
                        style: const TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                ],
                _buildItemInfo(
                  _localized('Price', 'السعر'),
                  price == null
                      ? _localized('Unavailable', 'غير متاح')
                      : context.locale.languageCode == 'ar'
                      ? 'ر.س ${price.toStringAsFixed(2)}'
                      : 'SAR ${price.toStringAsFixed(2)}',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _firstNonEmpty(List<String?> values) {
    for (final value in values) {
      final text = value?.trim();
      if (text != null && text.isNotEmpty) return text;
    }
    return _localized('Unnamed item', 'قطعة بدون اسم');
  }

  Widget _buildItemInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 3),
      child: Text(
        '$label: $value',
        style: const TextStyle(fontSize: 12, color: Colors.black87),
      ),
    );
  }

  Widget _itemImagePlaceholder() {
    return Container(
      width: 72,
      height: 72,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: const Icon(Icons.checkroom_outlined, color: Colors.grey),
    );
  }

  /// أزرار بدء المحادثة مع العميل أو المغسلة من داخل تفاصيل الطلب.
  Widget _buildChatButtons(OrderModel order) {
    final orderId = order.id ?? 0;
    if (orderId <= 0) return const SizedBox.shrink();
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => ChatLauncher.openCustomerChat(context, orderId),
            icon: const Icon(Icons.chat_bubble_outline, size: 18),
            label: Text('محادثة العميل'.tr(), style: TextStyle(fontSize: 12)),
            style: OutlinedButton.styleFrom(
              foregroundColor: primaryColor,
              side: const BorderSide(color: primaryColor),
              padding: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => ChatLauncher.openLaundryChat(context, orderId),
            icon: const Icon(Icons.local_laundry_service_outlined, size: 18),
            label: Text('محادثة المغسلة'.tr(), style: TextStyle(fontSize: 12)),
            style: OutlinedButton.styleFrom(
              foregroundColor: primaryColor,
              side: const BorderSide(color: primaryColor),
              padding: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),

      child: SizedBox(
        width: double.infinity,

        /// ✅ ثابت
        height: MediaQuery.of(context).size.height * .80,

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: BlocBuilder<
            GetDeliveryProcessWithOrderDetailsByIdCubit,
            GetDeliveryProcessWithOrderDetailsByIdState
          >(
            builder: (context, state) {
              /// ================= LOADING =================
              if (state is! GetDeliveryProcessWithOrderDetailsByIdSuccess) {
                return const Center(child: CircularProgressIndicator());
              }

              final model = state.orderDetailsByDeliveryProcessIdModel;

              final order = model.order;
              final primaryBranch =
                  model.branchFee?.isNotEmpty == true
                      ? model.branchFee!.first
                      : null;

              /// ================= EMPTY =================
              if (order == null) {
                return Center(
                  child: Text(
                    "لا توجد بيانات".tr(),
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                );
              }

              final isUrgent = isUrgentOrder(order);
              final deliveryFees =
                  model.deliveryFees ?? order.deliveryFees ?? 0;

              // مندوب الراتب (AccountType = 0) لا تُعرض له تكلفة التوصيل.
              final representative =
                  context.watch<GetCurrentUserCubit>().state
                          is GetCurrentUserSuccess
                      ? (context.watch<GetCurrentUserCubit>().state
                              as GetCurrentUserSuccess)
                          .representative
                      : null;
              final canSeeDeliveryFee =
                  RepresentativePricingPolicy.canSeeDeliveryFeeFor(
                    representative,
                  );

              return Column(
                children: [
                  /// ================= أزرار الشات =================
                  _buildChatButtons(order),
                  const SizedBox(height: 8),

                  /// ================= SCROLLABLE CONTENT =================
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// ================= HEADER =================
                          Row(
                            children: [
                              const Icon(
                                Icons.receipt_long,
                                size: 28,
                                color: Colors.blue,
                              ),

                              const SizedBox(width: 10),

                              Expanded(
                                child: Text(
                                  "تفاصيل الطلب".tr(),
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: const Icon(Icons.close),
                              ),
                            ],
                          ),

                          const Divider(height: 25),

                          /// ================= ORDER TYPE =================
                          _buildTimeRow(
                            icon: Icons.local_shipping_outlined,
                            title: "نوع الطلب".tr(),
                            time: _orderTypeText(order),
                          ),

                          if (canSeeDeliveryFee)
                            _buildTimeRow(
                              icon: Icons.payments_outlined,
                              title: _localized('Delivery cost', 'تكلفة التوصيل'),
                              time:
                                  context.locale.languageCode == 'ar'
                                      ? 'ر.س ${deliveryFees.toStringAsFixed(2)}'
                                      : 'SAR ${deliveryFees.toStringAsFixed(2)}',
                            ),

                          const SizedBox(height: 14),

                          /// ================= ملاحظة العميل =================
                          /// الملاحظة السريعة التي اختارها العميل من القائمة أو كتبها بنفسه.
                          if ((order.customerNote ?? '').trim().isNotEmpty)
                            Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.orange.withOpacity(0.12),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.sticky_note_2_outlined,
                                    size: 18,
                                    color: Colors.orange,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      order.customerNote!.trim(),
                                      style: const TextStyle(
                                        color: Colors.deepOrange,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          /// ================= PICKUP =================
                          if (order.receiptAndDeliveryMethods == 3 &&
                              order.receiptAndDeliveryMethods != 2)
                            BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                              builder: (context, branchState) {
                                String branchName =
                                    primaryBranch?.branch ?? _localized('Loading...', 'جاري التحميل...');
                                var branchPosition = validBranchPosition(
                                  latitude: primaryBranch?.latitude,
                                  longitude: primaryBranch?.longitude,
                                );

                                if (branchState is GetBranchByIdSuccess &&
                                    (primaryBranch?.branchId == null ||
                                        branchState.branchByIDModel.id ==
                                            primaryBranch?.branchId)) {
                                  final branch = branchState.branchByIDModel;

                                  branchName = branch.name ?? _localized('Not specified', 'غير محدد');

                                  branchPosition = validBranchPosition(
                                    latitude: branch.latitude,
                                    longitude: branch.longitude,
                                  );
                                }

                                return Column(
                                  children: [
                                    _buildTimeRow(
                                      icon: Icons.store,
                                      title: "المغسلة".tr(),
                                      time: branchName,
                                    ),

                                    const SizedBox(height: 10),

                                    _buildLaundryLocationRow(
                                      branch: primaryBranch,
                                      location: branchPosition,
                                    ),
                                  ],
                                );
                              },
                            )
                          else
                            _buildOrderLocationRow(
                              title: "مكان الاستلام".tr(),
                              value: order.pickupLocation ?? _localized('Not specified', 'غير محدد'),
                              location: order.pickupLocationObj,
                            ),

                          const SizedBox(height: 14),

                          /// ================= DELIVERY =================
                          if (order.receiptAndDeliveryMethods == 2)
                            BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                              builder: (context, branchState) {
                                String branchName =
                                    primaryBranch?.branch ?? _localized('Loading...', 'جاري التحميل...');
                                var branchPosition = validBranchPosition(
                                  latitude: primaryBranch?.latitude,
                                  longitude: primaryBranch?.longitude,
                                );

                                if (branchState is GetBranchByIdSuccess &&
                                    (primaryBranch?.branchId == null ||
                                        branchState.branchByIDModel.id ==
                                            primaryBranch?.branchId)) {
                                  final branch = branchState.branchByIDModel;

                                  branchName = branch.name ?? _localized('Not specified', 'غير محدد');

                                  branchPosition = validBranchPosition(
                                    latitude: branch.latitude,
                                    longitude: branch.longitude,
                                  );
                                }

                                return Column(
                                  children: [
                                    _buildTimeRow(
                                      icon: Icons.store,
                                      title: "المغسلة".tr(),
                                      time: branchName,
                                    ),

                                    const SizedBox(height: 10),

                                    _buildLaundryLocationRow(
                                      branch: primaryBranch,
                                      location: branchPosition,
                                    ),
                                  ],
                                );
                              },
                            )
                          else
                            _buildOrderLocationRow(
                              title: "مكان التسليم".tr(),
                              value: order.deliveryLocation ?? _localized('Not specified', 'غير محدد'),
                              location: order.deliveryLocationObj,
                            ),

                          const SizedBox(height: 14),

                          /// ================= LAUNDRY =================
                          if (order.receiptAndDeliveryMethods != 2 &&
                              order.receiptAndDeliveryMethods != 3)
                            BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                              builder: (context, branchState) {
                                String branchName =
                                    primaryBranch?.branch ?? _localized('Loading...', 'جاري التحميل...');
                                var branchPosition = validBranchPosition(
                                  latitude: primaryBranch?.latitude,
                                  longitude: primaryBranch?.longitude,
                                );

                                if (branchState is GetBranchByIdSuccess &&
                                    (primaryBranch?.branchId == null ||
                                        branchState.branchByIDModel.id ==
                                            primaryBranch?.branchId)) {
                                  final branch = branchState.branchByIDModel;

                                  branchName = branch.name ?? _localized('Not specified', 'غير محدد');

                                  branchPosition = validBranchPosition(
                                    latitude: branch.latitude,
                                    longitude: branch.longitude,
                                  );
                                }

                                return Column(
                                  children: [
                                    _buildTimeRow(
                                      icon: Icons.store_mall_directory,
                                      title: "المغسلة".tr(),
                                      time: branchName,
                                    ),

                                    const SizedBox(height: 10),

                                    _buildLaundryLocationRow(
                                      branch: primaryBranch,
                                      location: branchPosition,
                                    ),
                                  ],
                                );
                              },
                            ),

                          const SizedBox(height: 20),

                          OrderItemsSection(
                            items: order.items ?? const <OrderItems>[],
                          ),

                          const SizedBox(height: 20),

                          /// ================= TIMES =================
                          Container(
                            padding: const EdgeInsets.all(14),

                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(16),
                            ),

                            child: Column(
                              children: [
                                _buildTimeRow(
                                  icon: Icons.access_time,
                                  title: "موعد الاستلام من العميل".tr(),
                                  time: _formatRange(
                                    order.pickupTimeFrom,
                                    order.pickupTimeTo,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                _buildTimeRow(
                                  icon: Icons.flash_on,
                                  title: "موعد التسليم المستعجل".tr(),
                                  time: _formatRange(
                                    isUrgent
                                        ? order.urgentPickupTimeFrom
                                        : order.pickupTimeFrom,

                                    isUrgent
                                        ? order.urgentpickupTimeTo
                                        : order.pickupTimeTo,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                _buildTimeRow(
                                  icon: Icons.local_shipping,
                                  title: "موعد التسليم".tr(),
                                  time: _formatRange(
                                    order.deliveryTimeFrom,
                                    order.deliveryTimeTo,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),

                  /// ================= CLOSE BUTTON =================
                  SizedBox(
                    width: double.infinity,

                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      icon: const Icon(Icons.close),

                      label: Text("إغلاق".tr()),

                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  /*return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      contentPadding: const EdgeInsets.all(16),
      content: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: SingleChildScrollView(
          child: BlocBuilder<
              GetDeliveryProcessWithOrderDetailsByIdCubit,
              GetDeliveryProcessWithOrderDetailsByIdState>(
            builder: (context, state) {
              if (state
              is! GetDeliveryProcessWithOrderDetailsByIdSuccess) {
                return const SizedBox(
                  height: 250,
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              final model = state.orderDetailsByDeliveryProcessIdModel;
              final order = model.order;

              if (order == null) {
                return const SizedBox(
                  height: 200,
                  child: Center(
                    child: Text("لا توجد بيانات"),
                  ),
                );
              }

              final isUrgent = isUrgentOrder(order);

              LatLng? branchLatLng;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// ================= HEADER =================
                  Row(
                    children: [
                      const Icon(
                        Icons.receipt_long,
                        size: 28,
                        color: Colors.blue,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          "تفاصيل الطلب".tr(),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),

                  const Divider(height: 25),

                  /// ================= ORDER TYPE =================
                  _buildTimeRow(
                    icon: Icons.local_shipping_outlined,
                    title: "نوع الطلب".tr(),
                    time: receiptMethodText(
                      order.receiptAndDeliveryMethods,
                    ),
                  ),

                  const SizedBox(height: 10),

                  /// ================= PICKUP =================
                  if (order.receiptAndDeliveryMethods == 3 &&
                      order.receiptAndDeliveryMethods != 2)
                    BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                      builder: (context, branchState) {
                        String branchName = "جاري التحميل...";
                        String branchLocation = "غير متاح";

                        if (branchState is GetBranchByIdSuccess) {
                          final branch = branchState.branchByIDModel;

                          branchName = branch.name ?? "غير محدد";

                          final lat = branch.latitude;
                          final lng = branch.longitude;

                          if (lat != null && lng != null) {
                            branchLatLng = LatLng(lat, lng);

                            branchLocation =
                            "${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}";
                          }
                        } else if (branchState
                        is GetBranchByIdFailure) {
                          branchName = "خطأ";
                        }

                        return Column(
                          children: [
                            _buildTimeRow(
                              icon: Icons.store,
                              title: "مكان الاستلام".tr(),
                              time: branchName,
                            ),

                            _buildTimeRow(
                              icon: Icons.my_location,
                              title: "موقع المغسلة".tr(),
                              time: branchLocation,
                            ),
                          ],
                        );
                      },
                    )
                  else
                    _buildTimeRow(
                      icon: Icons.location_on,
                      title: "مكان الاستلام".tr(),
                      time: order.pickupLocation ?? "غير محدد",
                    ),

                  const SizedBox(height: 10),

                  /// ================= DELIVERY =================
                  if (order.receiptAndDeliveryMethods == 2)
                    BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                      builder: (context, branchState) {
                        String branchName = "جاري التحميل...";
                        String branchLocation = "غير متاح";

                        if (branchState is GetBranchByIdSuccess) {
                          final branch = branchState.branchByIDModel;

                          branchName = branch.name ?? "غير محدد";

                          final lat = branch.latitude;
                          final lng = branch.longitude;

                          if (lat != null && lng != null) {
                            branchLatLng = LatLng(lat, lng);

                            branchLocation =
                            "${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}";
                          }
                        } else if (branchState
                        is GetBranchByIdFailure) {
                          branchName = "خطأ";
                        }

                        return Column(
                          children: [
                            _buildTimeRow(
                              icon: Icons.store,
                              title: "مكان التسليم".tr(),
                              time: branchName,
                            ),

                            _buildTimeRow(
                              icon: Icons.my_location,
                              title: "موقع المغسلة".tr(),
                              time: branchLocation,
                            ),
                          ],
                        );
                      },
                    )
                  else
                    _buildTimeRow(
                      icon: Icons.location_on_outlined,
                      title: "مكان التسليم".tr(),
                      time: order.deliveryLocation ?? "غير محدد",
                    ),

                  const SizedBox(height: 10),

                  /// ================= LAUNDRY =================
                  if (order.receiptAndDeliveryMethods != 2 &&
                      order.receiptAndDeliveryMethods != 3)
                    BlocBuilder<GetBranchByIdCubit, GetBranchByIdState>(
                      builder: (context, branchState) {
                        String branchName = "جاري التحميل...";
                        String branchLocation = "غير متاح";

                        if (branchState is GetBranchByIdSuccess) {
                          final branch = branchState.branchByIDModel;

                          branchName = branch.name ?? "غير محدد";

                          final lat = branch.latitude;
                          final lng = branch.longitude;

                          if (lat != null && lng != null) {
                            branchLatLng = LatLng(lat, lng);

                            branchLocation =
                            "${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}";
                          }
                        } else if (branchState
                        is GetBranchByIdFailure) {
                          branchName = "خطأ";
                        }

                        return Column(
                          children: [
                            _buildTimeRow(
                              icon: Icons.store_mall_directory,
                              title: "المغسلة".tr(),
                              time: branchName,
                            ),

                            _buildTimeRow(
                              icon: Icons.map,
                              title: "موقع المغسلة".tr(),
                              time: branchLocation,
                            ),
                          ],
                        );
                      },
                    ),

                  const SizedBox(height: 16),

                  /// ================= TIMES =================
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _buildTimeRow(
                          icon: Icons.access_time,
                          title: "موعد الاستلام من العميل".tr(),
                          time: _formatRange(
                            order.pickupTimeFrom,
                            order.pickupTimeTo,
                          ),
                        ),

                        const SizedBox(height: 10),

                        _buildTimeRow(
                          icon: Icons.flash_on,
                          title: "موعد التسليم المستعجل".tr(),
                          time: _formatRange(
                            isUrgent
                                ? order.urgentPickupTimeFrom
                                : order.pickupTimeFrom,
                            isUrgent
                                ? order.urgentpickupTimeTo
                                : order.pickupTimeTo,
                          ),
                        ),

                        const SizedBox(height: 10),

                        _buildTimeRow(
                          icon: Icons.local_shipping,
                          title: "موعد التسليم".tr(),
                          time: _formatRange(
                            order.deliveryTimeFrom,
                            order.deliveryTimeTo,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// ================= CLOSE BUTTON =================
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.close),
                      label: Text("إغلاق".tr()),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );*/
}
