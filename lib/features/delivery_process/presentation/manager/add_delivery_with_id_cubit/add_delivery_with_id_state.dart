

import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';

abstract class InsertDeliveryProcessAndReturnIdState{}
class InsertDeliveryProcessAndReturnIdInitial extends InsertDeliveryProcessAndReturnIdState{}
class InsertDeliveryProcessAndReturnIdLoading extends InsertDeliveryProcessAndReturnIdState{}
class InsertDeliveryProcessAndReturnIdSuccess extends InsertDeliveryProcessAndReturnIdState{
  final DeliveryProcessModel deliveryProcessModel;

  InsertDeliveryProcessAndReturnIdSuccess({required this.deliveryProcessModel});
}
class InsertDeliveryProcessAndReturnIdFailure extends InsertDeliveryProcessAndReturnIdState{
  final String errMessage;
  InsertDeliveryProcessAndReturnIdFailure({required this.errMessage});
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