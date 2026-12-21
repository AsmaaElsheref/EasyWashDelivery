import 'dart:async';

import 'package:easy_localization/easy_localization.dart' show StringTranslateExtension;
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../core/utils/refresh_signals.dart';
import '../../../../core/errors/api_message.dart';
import '../../data/models/delivery_product_order_model.dart';
import '../../data/product_orders_service.dart';
import 'product_order_tracking_page.dart';

/// تبويب «طلبات المنتجات» الخاص بالمندوب:
/// يعرض الطلبات المتاحة للقبول وقائمة الطلبات التي قبلها المندوب (لتسليمها).
class ProductOrdersPage extends StatefulWidget {
  const ProductOrdersPage({super.key});

  @override
  State<ProductOrdersPage> createState() => _ProductOrdersPageState();
}

class _ProductOrdersPageState extends State<ProductOrdersPage> {
  static const ProductOrdersService _service = ProductOrdersService();

  List<DeliveryProductOrderModel> _available = const [];
  List<DeliveryProductOrderModel> _assigned = const [];
  bool _loading = true;
  String? _error;
  int? _busyId;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _load();
    // تحديث دوري + عند وصول إشعار طلب منتجات، بدون مغادرة الصفحة.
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
    if (mounted && !silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final results = await Future.wait([
        _service.getAvailable(),
        _service.getAssigned(),
      ]);
      if (!mounted) return;
      setState(() {
        _available = results[0];
        _assigned = results[1];
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        if (!silent) _error = _extractMessage(e);
        _loading = false;
      });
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

  /// فتح صفحة تتبع طلب المنتجات (خريطة + اتجاهات للعميل).
  Future<void> _openTracking(DeliveryProductOrderModel order) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProductOrderTrackingPage(order: order)),
    );
    if (mounted) await _load();
  }

  Future<void> _accept(DeliveryProductOrderModel order) async {
    setState(() => _busyId = order.id);
    try {
      await _service.accept(order.id);
      if (!mounted) return;
      _toast('productAccepted'.tr(namedArgs: {'number': order.orderNo.toString()}));
      await _load();
    } catch (e) {
      if (!mounted) return;
      _toast(_extractMessage(e), error: true);
    } finally {
      if (mounted) setState(() => _busyId = null);
    }
  }

  Future<void> _deliver(DeliveryProductOrderModel order) async {
    setState(() => _busyId = order.id);
    try {
      await _service.deliver(order.id);
      if (!mounted) return;
      _toast('productDelivered'.tr(namedArgs: {'number': order.orderNo.toString()}));
      await _load();
    } catch (e) {
      if (!mounted) return;
      _toast(_extractMessage(e), error: true);
    } finally {
      if (mounted) setState(() => _busyId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return _buildError();
    }
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionHeader('طلبات متاحة للقبول'.tr(), Icons.inventory_2_outlined),
          if (_available.isEmpty)
            _buildEmpty('لا توجد طلبات منتجات متاحة حالياً.'.tr())
          else
            ..._available.map(
              (o) => _OrderCard(
                order: o,
                busy: _busyId == o.id,
                actionLabel: 'قبول'.tr(),
                actionIcon: Icons.check,
                onAction: () => _accept(o),
                onTap: () => _openTracking(o),
              ),
            ),
          const SizedBox(height: 24),
          _buildSectionHeader('طلباتي (قيد التوصيل)'.tr(), Icons.delivery_dining_outlined),
          if (_assigned.isEmpty)
            _buildEmpty('لا توجد طلبات منتجات مسندة إليك.'.tr())
          else
            ..._assigned.map(
              (o) => _OrderCard(
                order: o,
                busy: _busyId == o.id,
                actionLabel: 'تم التسليم'.tr(),
                actionIcon: Icons.done_all,
                onAction: () => _deliver(o),
                onTap: () => _openTracking(o),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.grey),
            const SizedBox(height: 12),
            Text(_error!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: _load, child: Text('إعادة المحاولة'.tr())),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF0274C6)),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(String text) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(text, textAlign: TextAlign.center),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final DeliveryProductOrderModel order;
  final bool busy;
  final String actionLabel;
  final IconData actionIcon;
  final VoidCallback onAction;
  final VoidCallback? onTap;

  const _OrderCard({
    required this.order,
    required this.busy,
    required this.actionLabel,
    required this.actionIcon,
    required this.onAction,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final itemsSummary = order.itemsSummaryFor(Localizations.localeOf(context).languageCode);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.receipt_long, size: 20, color: Color(0xFF0274C6)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'orderNumber'.tr(namedArgs: {'number': order.orderNo.toString()}),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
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
            _row(Icons.location_on_outlined, order.address.isEmpty ? '—' : order.address),
            if (order.phoneNumber.isNotEmpty)
              _row(Icons.phone_outlined, order.phoneNumber),
            if (itemsSummary.isNotEmpty) _row(Icons.shopping_bag_outlined, itemsSummary),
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
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: busy ? null : onAction,
                  icon: busy
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(actionIcon, size: 18),
                  label: Text(actionLabel),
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
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }
}
