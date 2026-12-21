
import '../../../../delivery_process/data/models/order_model.dart';
import '../../../data/models/order_model.dart';

abstract class InsertOrderAndReturnIdForCurrentUserState{}
class InsertOrderAndReturnIdForCurrentUserInitial extends InsertOrderAndReturnIdForCurrentUserState{}
class InsertOrderAndReturnIdForCurrentUserLoading extends InsertOrderAndReturnIdForCurrentUserState{}
class InsertOrderAndReturnIdForCurrentUserSuccess extends InsertOrderAndReturnIdForCurrentUserState{
  final OrderModel orderModel;

  InsertOrderAndReturnIdForCurrentUserSuccess({required this.orderModel});
}
class InsertOrderAndReturnIdForCurrentUserFailure extends InsertOrderAndReturnIdForCurrentUserState{
  final String errMessage;
  InsertOrderAndReturnIdForCurrentUserFailure({required this.errMessage});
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