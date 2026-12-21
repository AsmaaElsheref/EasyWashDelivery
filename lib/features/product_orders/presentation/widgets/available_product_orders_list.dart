import 'dart:async';

import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../core/utils/refresh_signals.dart';
import '../../../../core/errors/api_message.dart';
import '../../data/models/delivery_product_order_model.dart';
import '../../data/product_orders_service.dart';
import '../views/product_order_tracking_page.dart';

/// قائمة طلبات المنتجات المتاحة للمندوب (لم يقبلها أي مندوب بعد).
/// تُعرض داخل «الطلبات النشطة» وفي الصفحة الرئيسية بجوار طلبات الغسيل،
/// مع label «منتجات» لتمييزها. بعد القبول تنتقل إلى «طلباتي».
class AvailableProductOrdersList extends StatefulWidget {
  const AvailableProductOrdersList({super.key, this.onCountChanged});

  /// يُبلَّغ بعدد الطلبات المتاحة بعد كل تحميل، حتى تعرف «الطلبات النشطة»
  /// أن تعرض رسالة «لا توجد طلبات» فقط عند عدم وجود طلبات غسيل ولا منتجات.
  final ValueChanged<int>? onCountChanged;

  @override
  State<AvailableProductOrdersList> createState() =>
      _AvailableProductOrdersListState();
}

class _AvailableProductOrdersListState
    extends State<AvailableProductOrdersList> {
  static const ProductOrdersService _service = ProductOrdersService();

  List<DeliveryProductOrderModel> _orders = const [];
  bool _loading = true;
  int? _busyId;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _load();
    // تحديث تلقائي حتى يظهر أي طلب معتمد من الأدمن بدون الخروج من الشاشة.
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 25),
      (_) => _load(silent: true),
    );
    DeliveryRefreshSignals.productOrders.addListener(_onRefreshSignal);
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    DeliveryRefreshSignals.productOrders.removeListener(_onRefreshSignal);
    super.dispose();
  }

  void _onRefreshSignal() {
    if (!mounted) return;
    _load(silent: true);
  }

  Future<void> _load({bool silent = false}) async {
    if (mounted && !silent) setState(() => _loading = true);
    try {
      final orders = await _service.getAvailable();
      if (!mounted) return;
      setState(() {
        _orders = orders;
        _loading = false;
      });
      widget.onCountChanged?.call(orders.length);
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
      widget.onCountChanged?.call(0);
    }
  }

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

  Future<void> _accept(DeliveryProductOrderModel order) async {
    setState(() => _busyId = order.id);
    try {
      await _service.accept(order.id);
      if (!mounted) return;
      _toast('productAccepted'.tr(namedArgs: {'number': order.orderNo.toString()}));
      await _load();
      if (!mounted) return;
      // بعد القبول ينتقل الطلب إلى «طلباتي»، ونفتح له صفحة التتبع مباشرة.
      final assigned = await _service.getAssigned();
      final current = assigned.where((o) => o.id == order.id).toList();
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ProductOrderTrackingPage(
            order: current.isNotEmpty ? current.first : order,
          ),
        ),
      );
      if (mounted) _load(silent: true);
    } catch (e) {
      if (!mounted) return;
      _toast(_extractMessage(e), error: true);
    } finally {
      if (mounted) setState(() => _busyId = null);
    }
  }

  String _extractMessage(Object e) =>
      apiErrorMessage(e) ?? 'تعذر تنفيذ العملية. حاول مرة أخرى.'.tr();

  void _openTracking(DeliveryProductOrderModel order) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProductOrderTrackingPage(order: order)),
    );
    // بعد الرجوع (قبول/تسليم) نحدّث القائمة فوراً.
    if (mounted) _load(silent: true);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }
    if (_orders.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(
              Icons.inventory_2_outlined,
              size: 18,
              color: Color(0xFF7C3AED),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                'طلبات منتجات متاحة للتوصيل'.tr(),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ),
            IconButton(
              onPressed: _load,
              tooltip: 'تحديث'.tr(),
              icon: const Icon(Icons.refresh, size: 20),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ..._orders.map(
          (order) => _AvailableProductOrderCard(
            order: order,
            busy: _busyId == order.id,
            onAccept: () => _accept(order),
            onOpen: () => _openTracking(order),
          ),
        ),
      ],
    );
  }
}

class _AvailableProductOrderCard extends StatelessWidget {
  const _AvailableProductOrderCard({
    required this.order,
    required this.busy,
    required this.onAccept,
    required this.onOpen,
  });

  final DeliveryProductOrderModel order;
  final bool busy;
  final VoidCallback onAccept;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final itemsSummary = order.itemsSummaryFor(Localizations.localeOf(context).languageCode);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onOpen,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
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
                      'orderNumber'.tr(namedArgs: {'number': order.orderNo.toString()}),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),
                  if (order.distanceKm > 0)
                    Text(
                      'distanceKm'.tr(namedArgs: {'distance': order.distanceKm.toStringAsFixed(1)}),
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              _row(
                Icons.location_on_outlined,
                order.address.isEmpty ? '—' : order.address,
              ),
              if (order.userName.isNotEmpty)
                _row(Icons.person_outline, order.userName),
              if (itemsSummary.isNotEmpty)
                _row(Icons.shopping_bag_outlined, itemsSummary),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'totalSar'.tr(namedArgs: {'price': order.totalAmount.toStringAsFixed(2)}),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0274C6),
                        ),
                      ),
                      if (order.deliveryFee > 0)
                        Text(
                          'deliveryCostSar'.tr(namedArgs: {'price': order.deliveryFee.toStringAsFixed(2)}),
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                  ElevatedButton.icon(
                    onPressed: busy ? null : onAccept,
                    icon: busy
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check, size: 18),
                    label: Text('قبول الطلب'.tr()),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(IconData icon, String text) {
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
}
