

import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';

abstract class InsertDeliveryProcessAndReturnIdForCurrentUserState{}
class InsertDeliveryProcessAndReturnIdForCurrentUserInitial extends InsertDeliveryProcessAndReturnIdForCurrentUserState{}
class InsertDeliveryProcessAndReturnIdForCurrentUserLoading extends InsertDeliveryProcessAndReturnIdForCurrentUserState{}
class InsertDeliveryProcessAndReturnIdForCurrentUserSuccess extends InsertDeliveryProcessAndReturnIdForCurrentUserState{
  final DeliveryProcessModel deliveryProcessModel;

  InsertDeliveryProcessAndReturnIdForCurrentUserSuccess({required this.deliveryProcessModel});
}
class InsertDeliveryProcessAndReturnIdForCurrentUserFailure extends InsertDeliveryProcessAndReturnIdForCurrentUserState{
  final String errMessage;
  InsertDeliveryProcessAndReturnIdForCurrentUserFailure({required this.errMessage});
}
/*abstract class InsertAddressAndReturnIdState{}
class InsertAddressAndReturnIdInitial extends InsertAddressAndReturnIdState{}
class InsertAddressAndReturnIdLoading extends InsertAddressAndReturnIdState{}
class InsertAddressAndReturnIdSuccess extends InsertAddressAndReturnIdState {
  final int addressId;

  InsertAddressAndReturnIdSuccess({required this.addressId});
}
class InsertAddressAndReturnIdFailure extends InsertAddressAndReturnIdState{
  final String errMessage;
  InsertAddressAndReturnIdFailure({required this.errMessage});
}*/