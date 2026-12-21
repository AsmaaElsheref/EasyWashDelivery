class TrackingProgressInfo {
  const TrackingProgressInfo({
    required this.activeStep,
    required this.allCompleted,
  });

  final int activeStep;
  final bool allCompleted;
}

TrackingProgressInfo resolveTrackingProgress(int trackingStatus) {
  switch (trackingStatus) {
    case 0:
      return const TrackingProgressInfo(activeStep: 0, allCompleted: false);
    case 1:
      return const TrackingProgressInfo(activeStep: 1, allCompleted: false);
    case 2:
      return const TrackingProgressInfo(activeStep: 2, allCompleted: false);
    case 3:
      return const TrackingProgressInfo(activeStep: 3, allCompleted: false);
    case 4:
    case 5:
      return const TrackingProgressInfo(activeStep: 4, allCompleted: false);
    case 6:
      return const TrackingProgressInfo(activeStep: 4, allCompleted: true);
    default:
      return const TrackingProgressInfo(activeStep: 0, allCompleted: false);
  }
}

DateTime calculateEstimatedArrival({
  required DateTime currentTime,
  required int routeDurationSeconds,
}) => currentTime.add(Duration(seconds: routeDurationSeconds));
