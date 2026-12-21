import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/theme.dart';
import '../features/delivery_process/data/models/delivery_process_model.dart';
import '../features/delivery_process/data/models/representive_statics_model.dart';
import '../features/delivery_process/presentation/manager/get_representive_statics_cubit/get_representive_statics_cubit.dart';
import '../features/delivery_process/presentation/manager/get_representive_statics_cubit/get_representive_statics_state.dart';

class EarningsPage extends StatefulWidget {
  const EarningsPage({super.key});

  @override
  State<EarningsPage> createState() => _EarningsPageState();
}

class _EarningsPageState extends State<EarningsPage> {
  @override
  void initState() {
    super.initState();
    context
        .read<GetRepresentativeStaticsStaticsCubit>()
        .getRepresentativeStatics();
  }

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';
    return Scaffold(
      body: BlocBuilder<
        GetRepresentativeStaticsStaticsCubit,
        GetRepresentativeStaticsStaticsState
      >(
        builder: (context, state) {
          if (state is GetRepresentativeStaticsStaticsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is GetRepresentativeStaticsStaticsFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 12),
                  Text(state.errMessage, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed:
                        () =>
                            context
                                .read<GetRepresentativeStaticsStaticsCubit>()
                                .getRepresentativeStatics(),
                    child: Text('إعادة المحاولة'.tr()),
                  ),
                ],
              ),
            );
          }

          RepresentativeStaticsModel? stats;
          if (state is GetRepresentativeStaticsStaticsSuccess) {
            stats = state.representativeStaticsModel;
          }

          return RefreshIndicator(
            onRefresh:
                () =>
                    context
                        .read<GetRepresentativeStaticsStaticsCubit>()
                        .getRepresentativeStatics(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ── Earnings Summary Card ──────────────────────────────
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                            "أرباح هذا الأسبوع".tr(),
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF666666),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            isArabic
                                ? 'ر.س ${_fmt(stats?.earningThisMonth)}'
                                : "SAR ${_fmt(stats?.earningThisMonth)}",
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: primaryColor,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildEarningStat(
                                'اليوم'.tr(),
                                isArabic
                                    ? 'ر.س ${_fmt(stats?.earningToday)}'
                                    : "SAR ${_fmt(stats?.earningToday)}",
                                // 'ر.س ${_fmt(stats?.earningToday)}',
                              ),
                              _Divider(),
                              _buildEarningStat(
                                'الأمس'.tr(),
                                isArabic
                                    ? 'ر.س ${_fmt(stats?.earningYesterday)}'
                                    : "SAR ${_fmt(stats?.earningYesterday)}",
                                // 'ر.س ${_fmt(stats?.earningYesterday)}',
                              ),
                              _Divider(),
                              _buildEarningStat(
                                'هذا الشهر'.tr(),
                                isArabic
                                    ? 'ر.س ${_fmt(stats?.earningThisMonth)}'
                                    : "SAR ${_fmt(stats?.earningThisMonth)}",
                                // 'ر.س ${_fmt(stats?.earningThisMonth)}',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ── Orders Statistics Cards ────────────────────────────
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatCard(
                          'طلبات اليوم'.tr(),
                          '${stats?.todayDeliveredOrders ?? 0}',
                          Icons.today,
                          Colors.blue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildStatCard(
                          'طلبات الأسبوع'.tr(),
                          '${stats?.weekDeliveredOrders ?? 0}',
                          Icons.date_range,
                          Colors.teal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildStatCard(
                    'إجمالي الطلبات المنجزة'.tr(),
                    '${stats?.totalDeliveredOrders ?? 0}',
                    Icons.check_circle_outline,
                    Colors.green,
                  ),
                  const SizedBox(height: 24),

                  // ── Latest Transactions ───────────────────────────────
                  if ((stats?.lastestTransactions ?? []).isNotEmpty) ...[
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'آخر المعاملات'.tr(),
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...stats!.lastestTransactions!
                                .map((t) => _TransactionTile(transaction: t))
                                .toList(),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  String _fmt(double? v) {
    if (v == null) return '0';
    return v % 1 == 0 ? v.toInt().toString() : v.toStringAsFixed(2);
  }

  Widget _buildEarningStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    title,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Private Widgets ──────────────────────────────────────────────────────────

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(height: 36, width: 1, color: Colors.grey.shade300);
  }
}

class _TransactionTile extends StatelessWidget {
  final DeliveryProcessModel transaction;

  const _TransactionTile({required this.transaction});

  @override
  Widget build(BuildContext context) {
    final bool isArabic = context.locale.languageCode == 'ar';
    final deliveredAt = transaction.deliveredToClientAt;
    final dateStr =
        deliveredAt != null
            ? DateFormat('dd/MM/yyyy – hh:mm a').format(deliveredAt)
            : '—';

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.local_shipping_outlined,
                  color: primaryColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              // Order info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${'رقم الطلب'.tr()}: #${transaction.orderNo ?? '—'}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      dateStr,
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isArabic
                          ? '${(transaction.distanceKm ?? 0).toStringAsFixed(2)} كم '
                          : '${(transaction.distanceKm ?? 0).toStringAsFixed(2)} km',
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              // Fees
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    isArabic
                        ? 'ر.س ${(transaction.deliveryFees ?? 0).toStringAsFixed(2)}'
                        : ' SAR ${(transaction.deliveryFees ?? 0).toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.workspace_premium_outlined,
                        size: 16,
                        color: Colors.amber,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isArabic
                            ? 'المكافأة: ر.س ${transaction.clientReward ?? 0}'
                            : 'Reward: SAR ${transaction.clientReward ?? 0}',
                        style: const TextStyle(
                          color: Color(0xFFB7791F),
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'تم'.tr(),
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
