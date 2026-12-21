
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../delivery_process/data/models/order_model.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repos/order_repo.dart';
import 'add_my_order_with_id_state.dart';
class InsertOrderAndReturnIdForCurrentUserCubit extends Cubit<InsertOrderAndReturnIdForCurrentUserState>{

  OrderRepo orderRepo;
  InsertOrderAndReturnIdForCurrentUserCubit(this.orderRepo):super(InsertOrderAndReturnIdForCurrentUserInitial());
  Future<OrderModel> insertOrderAndReturnIdForCurrentUser({required OrderModel orderModel}) async {

    emit(InsertOrderAndReturnIdForCurrentUserLoading());
    final result = await orderRepo.insertOrderAndReturnIdForCurrentUser(
      insertOrderModel: orderModel,
    );

    return result.fold(
            (failure) {
          emit(InsertOrderAndReturnIdForCurrentUserFailure( errMessage: failure.errorMessage));
          throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
        },
            (orderModel) {
          emit(InsertOrderAndReturnIdForCurrentUserSuccess(orderModel: orderModel,),);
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

