import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../../core/utils/refresh_signals.dart';
import '../../../../core/errors/api_message.dart';
import '../../data/models/delivery_product_order_model.dart';
import '../../data/product_orders_service.dart';
import 'product_order_tracking_page.dart';

/// صفحة تفاصيل طلب منتجات للمندوب: كل بيانات الطلب + زر «قبول الطلب» أو
/// «تم التسليم» أو «عرض المسار».
class ProductOrderDetailsPage extends StatefulWidget {
  const ProductOrderDetailsPage({super.key, required this.order});

  final DeliveryProductOrderModel order;

  @override
  State<ProductOrderDetailsPage> createState() => _ProductOrderDetailsPageState();
}

class _ProductOrderDetailsPageState extends State<ProductOrderDetailsPage> {
  static const ProductOrdersService _service = ProductOrdersService();

  late DeliveryProductOrderModel _order = widget.order;
  bool _busy = false;

  bool get _canAccept =>
      _order.status == 2 && _order.deliveryRepresentativeId == null;
  bool get _canDeliver =>
      _order.status == 2 && _order.deliveryRepresentativeId != null;

  void _toast(String message, {bool error = false}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor:
          error ? const Color(0xCCD32F2F) : const Color(0xCC1E293B),
      textColor: Colors.white,
      fontSize: 14,
    );
  }

  Future<void> _accept() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await _service.accept(_order.id);
      final assigned = await _service.getAssigned();
      final current = assigned.where((o) => o.id == _order.id).toList();
      if (!mounted) return;
      DeliveryRefreshSignals.bumpProductOrders();
      setState(() => _order = current.isNotEmpty ? current.first : _order);
      _toast('تم قبول الطلب، يمكنك الآن تتبع المسار للعميل.'.tr());
      await _openTracking();
    } catch (e) {
      if (!mounted) return;
      _toast(_extractMessage(e), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _deliver() async {
    if (_busy) return;
    setState(() => _busy = true);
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
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openTracking() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProductOrderTrackingPage(order: _order)),
    );
    if (!mounted) return;
    // تحديث الحالة بعد الرجوع (ربما تم التسليم من شاشة التتبع).
    try {
      final assigned = await _service.getAssigned();
      final current = assigned.where((o) => o.id == _order.id).toList();
      if (!mounted) return;
      if (current.isNotEmpty) setState(() => _order = current.first);
    } catch (_) {}
  }

  String _extractMessage(Object e) =>
      apiErrorMessage(e) ?? 'تعذر تنفيذ العملية. حاول مرة أخرى.'.tr();

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final createdAt = _order.createDateTime?.toLocal();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('تفاصيل طلب المنتجات'.tr()),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildHeader(),
          const SizedBox(height: 12),
          _buildCard(
            title: 'بيانات العميل'.tr(),
            children: [
              _infoRow(Icons.person_outline, _order.userName, 'الاسم'.tr()),
              if (_order.phoneNumber.trim().isNotEmpty)
                _infoRow(Icons.phone_outlined, _order.phoneNumber, 'الهاتف'.tr()),
              if (_order.address.trim().isNotEmpty)
                _infoRow(Icons.location_on_outlined, _order.address, 'العنوان'.tr()),
              if (createdAt != null)
                _infoRow(
                  Icons.schedule,
                  DateFormat.yMd(locale).add_jm().format(createdAt),
                  'وقت الطلب'.tr(),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (_order.items.isNotEmpty) _buildItemsCard(),
          if (_order.notes.trim().isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildNotesCard(),
          ],
        ],
      ),
      bottomNavigationBar: _buildActionBar(),
    );
  }

  Widget _buildHeader() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF7C3AED).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.inventory_2_outlined,
                          size: 14, color: Color(0xFF7C3AED)),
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
                    _order.orderNo,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _buildStatusChip(),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _summaryTile(
                    'الإجمالي'.tr(),
                    'priceSar'.tr(namedArgs: {'price': _order.totalAmount.toStringAsFixed(2)}),
                    const Color(0xFF16A34A),
                  ),
                ),
                Expanded(
                  child: _summaryTile(
                    'تكلفة التوصيل'.tr(),
                    'priceSar'.tr(namedArgs: {'price': _order.deliveryFee.toStringAsFixed(2)}),
                    const Color(0xFF0274C6),
                  ),
                ),
                Expanded(
                  child: _summaryTile(
                    'المسافة'.tr(),
                    _order.distanceKm > 0
                        ? 'distanceKm'.tr(namedArgs: {'distance': _order.distanceKm.toStringAsFixed(1)})
                        : '-',
                    const Color(0xFF7C3AED),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip() {
    late String label;
    late Color color;
    switch (_order.status) {
      case 1:
        label = 'قيد المراجعة'.tr();
        color = const Color(0xFFF59E0B);
        break;
      case 2:
        label = _order.deliveryRepresentativeId == null
            ? 'متاح للقبول'.tr()
            : 'قيد التوصيل'.tr();
        color = const Color(0xFF0274C6);
        break;
      case 3:
        label = 'تم التسليم'.tr();
        color = const Color(0xFF16A34A);
        break;
      default:
        label = 'ملغي'.tr();
        color = const Color(0xFFEF4444);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _summaryTile(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildCard({required String title, required List<Widget> children}) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const Divider(height: 18),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String value, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade600),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemsCard() {
    return _buildCard(
      title: 'productsCount'.tr(namedArgs: {'count': _order.items.length.toString()}),
      children: [
        for (final item in _order.items)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${item.quantity} × ${item.displayNameFor(Localizations.localeOf(context).languageCode)}',
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
                Text(
                  'priceSar'.tr(namedArgs: {'price': (item.unitPrice * item.quantity).toStringAsFixed(2)}),
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildNotesCard() {
    return _buildCard(
      title: 'ملاحظات العميل'.tr(),
      children: [
        Text(
          _order.notes,
          style: const TextStyle(fontSize: 13, height: 1.6),
        ),
      ],
    );
  }

  Widget _buildActionBar() {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
        ),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: _busy ? null : _openTracking,
                icon: const Icon(Icons.map_outlined),
                label: Text('عرض المسار'.tr()),
              ),
            ),
            const SizedBox(width: 10),
            if (_canAccept)
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _busy ? null : _accept,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0274C6),
                    foregroundColor: Colors.white,
                  ),
                  icon: _busy
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.check_circle_outline),
                  label: Text('قبول الطلب'.tr()),
                ),
              ),
            if (_canDeliver)
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _busy ? null : _deliver,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF16A34A),
                    foregroundColor: Colors.white,
                  ),
                  icon: _busy
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.done_all),
                  label: Text('تم التسليم'.tr()),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
