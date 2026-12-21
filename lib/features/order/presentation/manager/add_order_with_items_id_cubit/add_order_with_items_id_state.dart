

import '../../../data/models/order_model.dart';

abstract class InsertOrderWithItemsAndReturnIdForCurrentUserState{}
class InsertOrderWithItemsAndReturnIdForCurrentUserInitial extends InsertOrderWithItemsAndReturnIdForCurrentUserState{}
class InsertOrderWithItemsAndReturnIdForCurrentUserLoading extends InsertOrderWithItemsAndReturnIdForCurrentUserState{}
class InsertOrderWithItemsAndReturnIdForCurrentUserSuccess extends InsertOrderWithItemsAndReturnIdForCurrentUserState{
  final OrderModel orderModel;

  InsertOrderWithItemsAndReturnIdForCurrentUserSuccess({required this.orderModel});
}
class InsertOrderWithItemsAndReturnIdForCurrentUserFailure extends InsertOrderWithItemsAndReturnIdForCurrentUserState{
  final String errMessage;
  InsertOrderWithItemsAndReturnIdForCurrentUserFailure({required this.errMessage});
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