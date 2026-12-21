import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/theme.dart';
import '../../../domain/representative_order_flow_policy.dart';
import '../../../domain/representative_order_action.dart';
import '../../manager/tracking_cubit/tracking_progress_info.dart';
import '../../manager/delivery_details_cubit/delivery_details_cubit.dart';
import '../../manager/delivery_details_cubit/delivery_details_state.dart';
import 'progress_dot.dart';

class TrackingProgressSection extends StatelessWidget {
  const TrackingProgressSection({super.key});

  static const _englishTitles = <String>[
    'Pickup from customer',
    'Deliver to laundry',
    'Laundry processing',
    'Pickup from laundry',
    'Deliver to customer',
  ];

  static const _arabicTitles = <String>[
    'استلام من العميل',
    'التوصيل إلى المغسلة',
    'تنفيذ الطلب في المغسلة',
    'الاستلام من المغسلة',
    'التسليم إلى العميل',
  ];

  @override
  Widget build(BuildContext context) {
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final allTitles = isArabic ? _arabicTitles : _englishTitles;

    return BlocBuilder<
      GetDeliveryProcessWithOrderDetailsByIdCubit,
      GetDeliveryProcessWithOrderDetailsByIdState
    >(
      builder: (context, state) {
        if (state is! GetDeliveryProcessWithOrderDetailsByIdSuccess) {
          return const SizedBox.shrink();
        }
        final order = state.orderDetailsByDeliveryProcessIdModel.order;
        final stages = RepresentativeOrderFlowPolicy.stages(
          order?.receiptAndDeliveryMethods,
        );
        if (stages.isEmpty || order?.trackingStatus == null) {
          return const SizedBox.shrink();
        }
        final titles =
            stages
                .map(
                  (stage) =>
                      allTitles[switch (stage) {
                        RepresentativeOrderAction.pickupFromCustomer => 0,
                        RepresentativeOrderAction.deliverToLaundry => 1,
                        RepresentativeOrderAction.waitingForLaundry => 2,
                        RepresentativeOrderAction.pickupFromLaundry => 3,
                        RepresentativeOrderAction.deliverToCustomer => 4,
                        _ =>
                          throw StateError(
                            'Not a representative progress stage',
                          ),
                      }],
                )
                .toList();
        final allCompleted =
            RepresentativeOrderFlowPolicy.isRepresentativeTaskCompleted(
              method: order!.receiptAndDeliveryMethods,
              trackingStatus: order.trackingStatus,
            );
        final currentStep = resolveTrackingProgress(
          order.trackingStatus!,
        ).activeStep.clamp(0, titles.length - 1);
        final completedThrough = allCompleted ? titles.length : currentStep;
        final progress = allCompleted ? 1.0 : currentStep / (titles.length - 1);

        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(
                titles.length,
                (index) => Expanded(
                  child: Text(
                    titles[index],
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    style: const TextStyle(fontSize: 10),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            LayoutBuilder(
              builder:
                  (context, constraints) => Stack(
                    children: [
                      Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: 6,
                        width: constraints.maxWidth * progress,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [primaryColor, secondaryColor],
                          ),
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ],
                  ),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                titles.length,
                (index) => ProgressDot(
                  active:
                      index < completedThrough ||
                      (!allCompleted && index == currentStep),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
