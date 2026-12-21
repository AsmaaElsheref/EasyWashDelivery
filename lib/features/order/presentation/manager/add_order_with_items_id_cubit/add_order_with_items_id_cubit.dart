
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repos/order_repo.dart';
import 'add_order_with_items_id_state.dart';
class InsertOrderWithItemsAndReturnIdForCurrentUserCubit extends Cubit<InsertOrderWithItemsAndReturnIdForCurrentUserState>{

  OrderRepo orderRepo;
  InsertOrderWithItemsAndReturnIdForCurrentUserCubit(this.orderRepo):super(InsertOrderWithItemsAndReturnIdForCurrentUserInitial());
  Future<OrderModel> insertOrderWithItemsAndReturnIdForCurrentUser({required OrderModel orderModel}) async {

    emit(InsertOrderWithItemsAndReturnIdForCurrentUserLoading());
    final result = await orderRepo.insertOrderWithItemsForCurrentUserAndReturnId(
      orderModel: orderModel,
    );

    return result.fold(
            (failure) {
          emit(InsertOrderWithItemsAndReturnIdForCurrentUserFailure( errMessage: failure.errorMessage));
          throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
        },
            (orderModel) {
          emit(InsertOrderWithItemsAndReturnIdForCurrentUserSuccess(orderModel: orderModel,),);
          return orderModel;
        }


    );
  }
}

/*class InsertAddressAndReturnIdCubit extends Cubit<InsertAddressAndReturnIdState>{

  AddressRepo addressRepo;
  InsertAddressAndReturnIdCubit(this.addressRepo):super(InsertAddressAndReturnIdInitial());
  Future<int> insertAddressAndReturnId({required AddressModel insertAddressModel}) async {

    emit(InsertAddressAndReturnIdLoading());
    final result = await addressRepo.insertAddressAndReturnId(
      insertAddressModel: insertAddressModel,
    );
    return result.fold(
          (failure) {
            emit(InsertAddressAndReturnIdFailure( errMessage: failure.errorMessage));
        throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
      },
          (addressId) {
        emit(InsertAddressAndReturnIdSuccess(addressModel:addressId));
        return addressId;
      },
    );
  }
  }*/

