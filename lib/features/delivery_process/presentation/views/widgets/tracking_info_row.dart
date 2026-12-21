import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'info_box.dart';

String formatRemainingRouteTime(int? seconds, {required bool isArabic}) {
  if (seconds == null || seconds <= 0) return '--';

  final totalMinutes = (seconds / 60).ceil();
  final totalHours = totalMinutes ~/ 60;
  final days = totalHours ~/ 24;
  final hours = totalHours % 24;
  final minutes = totalMinutes % 60;
  final dayUnit = isArabic ? 'ي' : 'd';
  final hourUnit = isArabic ? 'س' : 'h';
  final minuteUnit = isArabic ? 'د' : 'm';
  final parts = <String>[
    if (days > 0) '$days$dayUnit',
    if (hours > 0) '$hours$hourUnit',
    if (minutes > 0 || (days == 0 && hours == 0)) '$minutes$minuteUnit',
  ];

  return parts.join(' ');
}

String formatRouteArrivalTime(DateTime? value, String locale) {
  if (value == null) return '--';
  return DateFormat.jm(locale).format(value);
}

double selectDisplayedRouteDistanceKm({
  required double routeDistanceKm,
  double? apiDistanceKm,
}) {
  if (routeDistanceKm > 0) return routeDistanceKm;
  if (apiDistanceKm != null && apiDistanceKm > 0) return apiDistanceKm;
  return 0;
}

/// ================= INFO ROW =================
class TrackingInfoRow extends StatelessWidget {
  final String remainingTime;
  final String distance;
  final String arrivalTime;
  final bool isLoading;

  const TrackingInfoRow({
    super.key,
    required this.remainingTime,
    required this.distance,
    required this.arrivalTime,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        InfoBox(
          title: "الوقت المتبقي".tr(),
          value:
              isLoading
                  ? '...'
                  : (remainingTime.isEmpty ? '--' : remainingTime),
          icon: Icons.timer,
        ),
        InfoBox(
          title: "المسافة".tr(),
          value:
              isLoading && (distance.isEmpty || distance == '--')
                  ? '...'
                  : (distance.isEmpty ? '--' : distance),
          icon: Icons.directions_car,
        ),
        InfoBox(
          title: "الوصول".tr(),
          value: isLoading ? '...' : (arrivalTime.isEmpty ? '--' : arrivalTime),
          icon: Icons.schedule,
        ),
      ],
    );
  }
}

/*class TrackingInfoRow extends StatelessWidget {
  final String remainingTime;
  final String distance;
  final String arrivalTime;

  const TrackingInfoRow({
    super.key,
    required this.remainingTime,
    required this.distance,
    required this.arrivalTime,
  });

  @override
  Widget build(BuildContext context) {
   return BlocBuilder<TrackingCubit, TrackingState>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            InfoBox(
              title: "الوقت المتبقي".tr(),
              value: state.remainingTimeText,
              icon: Icons.timer,
            ),
            InfoBox(
              title: "المسافة".tr(),
              value: "${state.distanceKm.toStringAsFixed(1)} كم",
              icon: Icons.directions_car,
            ),
            InfoBox(
              title: "الوصول".tr(),
              value: state.etaText,
              icon: Icons.schedule,
            ),
          ],
        );
      },
    );
    /*return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        InfoBox(
          title: "الوقت المتبقي".tr(),
          value: remainingTime.isEmpty ? "--" : remainingTime,
          icon: Icons.timer,
        ),
        InfoBox(
          title: "المسافة".tr(),
          value: distance.isEmpty ? "--" : distance,
          icon: Icons.directions_car,
        ),
        InfoBox(
          title: "الوصول".tr(),
          value: arrivalTime.isEmpty ? "--" : arrivalTime,
          icon: Icons.schedule,
        ),
      ],
    );*/
  }
}*/
/*class TrackingInfoRow extends StatelessWidget {
  const TrackingInfoRow();

  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        InfoBox(
          title: "الوقت المتبقي".tr(),
          value: '15 دقيقة',
          icon: Icons.timer,
        ),
        InfoBox(
          title: "المسافة".tr(),
          value: '2.5 كم',
          icon: Icons.directions_car,
        ),
        InfoBox(
          title: "الوصول".tr(),
          value: '10:45 ص',
          icon: Icons.schedule,
        ),
      ],
    );
  }
}*/
