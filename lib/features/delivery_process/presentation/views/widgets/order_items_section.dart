import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../order/data/models/order_model.dart';
import '../../../../profile/domain/representative_display_policy.dart';
import '../../../../profile/persentation/manager/get_current_user_cubit/get_current_user_cubit.dart';
import '../../../../profile/persentation/manager/get_current_user_cubit/get_current_user_state.dart';

class OrderItemsSection extends StatelessWidget {
  final List<OrderItems> items;

  const OrderItemsSection({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final currentUserState = context.watch<GetCurrentUserCubit>().state;
    final canSeeItemPrices =
        currentUserState is GetCurrentUserSuccess &&
        RepresentativePricingPolicy.canSeeItemPrices(
          currentUserState.representative,
        );

    return OrderItemsContent(items: items, canSeeItemPrices: canSeeItemPrices);
  }
}

@visibleForTesting
class OrderItemsContent extends StatelessWidget {
  final List<OrderItems> items;
  final bool canSeeItemPrices;

  const OrderItemsContent({
    super.key,
    required this.items,
    required this.canSeeItemPrices,
  });

  bool _isArabic(BuildContext context) =>
      Localizations.localeOf(context).languageCode == 'ar';

  String _localized(BuildContext context, String english, String arabic) =>
      _isArabic(context) ? arabic : english;

  String _firstNonEmpty(
    BuildContext context,
    List<String?> values, {
    required String englishFallback,
    required String arabicFallback,
  }) {
    for (final value in values) {
      final text = value?.trim();
      if (text != null && text.isNotEmpty) return text;
    }
    return _localized(context, englishFallback, arabicFallback);
  }

  double? _resolvedPrice(OrderItems item) {
    final candidates = <double?>[
      item.price,
      if (item.isUrgent == true) item.serviceUrgentPrice,
      item.servicePrice,
    ];
    for (final price in candidates) {
      if (price != null && price.isFinite && price >= 0) return price;
    }
    return null;
  }

  String _formatPrice(BuildContext context, double price) {
    final value =
        price == price.roundToDouble()
            ? price.toStringAsFixed(0)
            : price.toStringAsFixed(2);
    return _isArabic(context) ? 'ر.س $value' : 'SAR $value';
  }

  Map<String, List<OrderItems>> _groupItems() {
    final groups = <String, List<OrderItems>>{};
    for (final item in items) {
      final branchName = item.branch?.trim();
      final key =
          item.branchId != null
              ? 'id_${item.branchId}'
              : branchName != null && branchName.isNotEmpty
              ? 'name_$branchName'
              : 'other';
      groups.putIfAbsent(key, () => <OrderItems>[]).add(item);
    }
    return groups;
  }

  String _branchName(BuildContext context, List<OrderItems> branchItems) {
    for (final item in branchItems) {
      final name = item.branch?.trim();
      if (name != null && name.isNotEmpty) return name;
    }
    return _localized(context, 'Other branch', 'فرع آخر');
  }

  @override
  Widget build(BuildContext context) {
    final title = _localized(context, 'Order items', 'قطع الطلب');

    if (items.isEmpty) {
      return Container(
        key: const Key('empty-order-items'),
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
                context,
                'No order items are available.',
                'لا توجد قطع متاحة لهذا الطلب.',
              ),
              style: const TextStyle(color: Colors.blueGrey),
            ),
          ],
        ),
      );
    }

    final groupedItems = _groupItems();
    return Column(
      key: const Key('order-items-section'),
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
        ...groupedItems.entries.map((group) {
          final branchName = _branchName(context, group.value);
          return Padding(
            key: ValueKey('branch-${group.key}'),
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  branchName,
                  style: const TextStyle(
                    color: Color(0xff2563EB),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(height: 16),
                ...group.value.indexed.map(
                  (entry) => _buildItemCard(
                    context,
                    entry.$2,
                    branchName,
                    '${group.key}-${entry.$1}',
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildItemCard(
    BuildContext context,
    OrderItems item,
    String branchName,
    String itemKey,
  ) {
    final quantity =
        item.numberOfPieces != null && item.numberOfPieces! > 0
            ? item.numberOfPieces!
            : 1;
    final pieceName = _firstNonEmpty(
      context,
      [item.pieceType, item.categoryName, item.mainSection, item.service],
      englishFallback: 'Unnamed item',
      arabicFallback: 'قطعة بدون اسم',
    );
    final serviceName = _firstNonEmpty(
      context,
      [item.service, item.mainSection],
      englishFallback: 'Service not specified',
      arabicFallback: 'الخدمة غير محددة',
    );
    final imageUrl = item.serviceImage?.trim();
    final price = canSeeItemPrices ? _resolvedPrice(item) : null;

    return Container(
      key: ValueKey('order-item-card-$itemKey'),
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
                      errorBuilder: (_, __, ___) => _imagePlaceholder(),
                    )
                    : _imagePlaceholder(),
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
                if (item.categoryName?.trim().isNotEmpty == true)
                  _info(
                    '${_localized(context, 'Category', 'التصنيف')}: ${item.categoryName!.trim()}',
                  ),
                if (item.mainSection?.trim().isNotEmpty == true)
                  _info(
                    '${_localized(context, 'Section', 'القسم')}: ${item.mainSection!.trim()}',
                  ),
                _info(
                  '${_localized(context, 'Urgent', 'مستعجل')}: '
                  '${item.isUrgent == true ? _localized(context, 'Yes', 'نعم') : _localized(context, 'No', 'لا')}',
                ),
                _info('${_localized(context, 'Branch', 'الفرع')}: $branchName'),
                if (price != null)
                  Padding(
                    key: ValueKey('item-price-$itemKey'),
                    padding: const EdgeInsets.only(top: 3),
                    child: Text(
                      '${_localized(context, 'Price', 'السعر')}: ${_formatPrice(context, price)}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff2563EB),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _info(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 3),
    child: Text(
      text,
      style: const TextStyle(fontSize: 12, color: Colors.black87),
    ),
  );

  Widget _imagePlaceholder() => Container(
    key: const Key('order-item-image-placeholder'),
    width: 72,
    height: 72,
    color: Colors.blueGrey.shade50,
    alignment: Alignment.center,
    child: const Icon(
      Icons.local_laundry_service_outlined,
      color: Colors.blueGrey,
    ),
  );
}
