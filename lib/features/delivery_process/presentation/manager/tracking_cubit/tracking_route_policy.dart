enum TrackingDestinationType { pickup, branch, delivery, none }

TrackingDestinationType resolveTrackingDestinationType(int trackingStatus) {
  switch (trackingStatus) {
    case 0:
      return TrackingDestinationType.pickup;
    case 1:
    case 3:
      return TrackingDestinationType.branch;
    case 4:
    case 5:
      return TrackingDestinationType.delivery;
    case 2:
    case 6:
    default:
      return TrackingDestinationType.none;
  }
}
