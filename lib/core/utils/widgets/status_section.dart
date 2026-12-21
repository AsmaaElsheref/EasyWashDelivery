import 'package:app/core/utils/widgets/status_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../features/delivery_process/presentation/manager/get_representive_statics_cubit/get_representive_statics_cubit.dart';
import '../../../features/delivery_process/presentation/manager/get_representive_statics_cubit/get_representive_statics_state.dart';

class StatsSection extends StatefulWidget {
  const StatsSection({super.key});

  @override
  State<StatsSection> createState() => _StatsSectionState();
}

class _StatsSectionState extends State<StatsSection> {
  @override
  void initState() {
    super.initState();
    context.read<GetRepresentativeStaticsStaticsCubit>().getRepresentativeStatics();
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale;

    return BlocBuilder<GetRepresentativeStaticsStaticsCubit,
        GetRepresentativeStaticsStaticsState>(
      builder: (context, state) {
        if (state is GetRepresentativeStaticsStaticsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is GetRepresentativeStaticsStaticsFailure) {
          return Text(state.errMessage);
        }

        final statistics = state is GetRepresentativeStaticsStaticsSuccess
            ? state.representativeStaticsModel
            : null;

        return Column(
          key: ValueKey('stats_${locale.languageCode}'),
          children: [
            // Stats Cards
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: "طلبات اليوم",
                    value: '${statistics?.todayDeliveredOrders ?? 0}',
                    icon: Icons.today,
                    color: const Color(0xFF0274C6),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    title: "طلبات الأسبوع",
                    value: '${statistics?.weekDeliveredOrders ?? 0}',
                    icon: Icons.date_range,
                    color: const Color(0xFF55D0DF),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: "إجمالي الطلبات",
                    value: '${statistics?.totalDeliveredOrders ?? 0}',
                    icon: Icons.bar_chart,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: StatCard(
                    title: "حالة الأداء",
                    value: context.tr("نشط"),
                    icon: Icons.verified,
                    color: Colors.amber,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
