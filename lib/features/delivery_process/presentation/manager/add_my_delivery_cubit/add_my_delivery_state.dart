abstract class InsertDeliveryProcessForCurrentUserState {}

class InsertDeliveryProcessForCurrentUserInitial
    extends InsertDeliveryProcessForCurrentUserState {}

class InsertDeliveryProcessForCurrentUserLoading
    extends InsertDeliveryProcessForCurrentUserState {}

class InsertDeliveryProcessForCurrentUserSuccess
    extends InsertDeliveryProcessForCurrentUserState {}

class InsertDeliveryProcessForCurrentUserFailure
    extends InsertDeliveryProcessForCurrentUserState {
  final String errMessage;
  InsertDeliveryProcessForCurrentUserFailure({required this.errMessage});
}
