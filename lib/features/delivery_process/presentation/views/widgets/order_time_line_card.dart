import 'package:app/features/delivery_process/presentation/views/widgets/reusable_card.dart';
import 'package:app/features/delivery_process/presentation/views/widgets/time_line_step.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../order/data/models/order_model.dart';
import '../../../data/models/order_for_representive_model.dart';
import '../../../data/models/order_model.dart';

///////////////////////////////////////////////////////////////
/// TIMELINE CARD
///////////////////////////////////////////////////////////////
/// Original Ui for Order TimelineCard
/*class OrderTimelineCard extends StatelessWidget {
  const OrderTimelineCard({super.key});
  @override
  Widget build(BuildContext context) {

    return CustomSectionCard(
      title: "حالة الطلب",
      child: Column(
        children: const [
          TimelineStepWidget(
            title: "تم استلام الطلب",
            isCompleted: true,
            icon: Icons.check_circle,
          ),
          TimelineStepWidget(
            title: "في الطريق للعميل",
            isCompleted: true,
            icon: Icons.directions_car,
          ),
          TimelineStepWidget(
            title: "تم استلام الملابس",
            isCompleted: false,
            icon: Icons.local_laundry_service,
          ),
          TimelineStepWidget(
            title: "في المغسلة",
            isCompleted: false,
            icon: Icons.cleaning_services,
          ),
          TimelineStepWidget(
            title: "جاهز للتسليم",
            isCompleted: false,
            icon: Icons.done_all,
          ),
        ],
      ),
    );
  }
}*/
