import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/errors/api_message.dart';
import '../../data/models/delivery_product_order_model.dart';
import '../../data/product_orders_service.dart';
import '../views/product_order_tracking_page.dart';

/// تاب «المنتجات» في شاشة السجل: الطلبات التي سلّمها المندوب للعميل.
class ProductOrdersHistoryList extends StatefulWidget {
  const ProductOrdersHistoryList({super.key});

  @override
  State<ProductOrdersHistoryList> createState() =>
      _ProductOrdersHistoryListState();
}

class _ProductOrdersHistoryListState extends State<ProductOrdersHistoryList> {
  static const ProductOrdersService _service = ProductOrdersService();

  List<DeliveryProductOrderModel> _orders = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (mounted) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final orders = await _service.getHistory();
      if (!mounted) return;
      setState(() {
        _orders = orders;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = _extractMessage(e);
        _loading = false;
      });
    }
  }

  String _extractMessage(Object e) =>
      apiErrorMessage(e) ?? 'تعذر تحميل سجل طلبات المنتجات.'.tr();

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cloud_off, size: 56, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(_error!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _load,
              icon: const Icon(Icons.refresh),
              label: Text('إعادة المحاولة'.tr()),
            ),
          ],
        ),
      );
    }
    if (_orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.inventory_2_outlined,
                size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 12),
            Text(
              'لا توجد طلبات منتجات في السجل بعد.'.tr(),
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _orders.length,
        itemBuilder: (context, index) => _HistoryCard(
          order: _orders[index],
          onTap: () async {
            await Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    ProductOrderTrackingPage(order: _orders[index]),
              ),
            );
            if (mounted) _load();
          },
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.order, required this.onTap});

  final DeliveryProductOrderModel order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final deliveredAt = order.deliveredAt?.toLocal();
    final locale = Localizations.localeOf(context).languageCode;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7C3AED).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.inventory_2_outlined,
                            size: 13, color: Color(0xFF7C3AED)),
                        SizedBox(width: 4),
                        Text(
                          'منتجات'.tr(),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF7C3AED),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      order.orderNo,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16A34A).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.done_all,
                            size: 13, color: Color(0xFF16A34A)),
                        SizedBox(width: 4),
                        Text(
                          'تم التسليم'.tr(),
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF16A34A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _row(context, Icons.person_outline, order.userName),
              if (order.address.trim().isNotEmpty)
                _row(context, Icons.location_on_outlined, order.address),
              if (deliveredAt != null)
                _row(
                  context,
                  Icons.schedule,
                  DateFormat.yMd(locale).add_jm().format(deliveredAt),
                ),
              const Divider(height: 18),
              Row(
                children: [
                  Text(
                    'priceSar'.tr(namedArgs: {'price': order.totalAmount.toStringAsFixed(2)}),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  if (order.deliveryFee > 0)
                    Text(
                      'deliveryCostSar'.tr(namedArgs: {'price': order.deliveryFee.toStringAsFixed(2)}),
                      style: TextStyle(
                          fontSize: 12, color: Colors.grey.shade700),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(BuildContext context, IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey.shade600),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade800),
            ),
          ),
        ],
      ),
    );
  }
}
