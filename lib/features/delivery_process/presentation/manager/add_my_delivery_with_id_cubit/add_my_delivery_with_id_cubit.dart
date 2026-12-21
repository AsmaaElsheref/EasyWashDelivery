
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/delivery_process_model.dart';
import 'add_my_delivery_with_id_state.dart';
class InsertDeliveryProcessAndReturnIdForCurrentUserCubit extends Cubit<InsertDeliveryProcessAndReturnIdForCurrentUserState>{

  DeliveryProcessRepo deliveryProcessRepo;
  InsertDeliveryProcessAndReturnIdForCurrentUserCubit(this.deliveryProcessRepo):super(InsertDeliveryProcessAndReturnIdForCurrentUserInitial());
  Future<DeliveryProcessModel> insertDeliveryProcessAndReturnIdForCurrentUser({required DeliveryProcessModel deliveryProcessModel}) async {

    emit(InsertDeliveryProcessAndReturnIdForCurrentUserLoading());
    final result = await deliveryProcessRepo.insertDeliveryProcessAndReturnIdForCurrentUser(
      insertDeliveryProcessModel: deliveryProcessModel,
    );

    return result.fold(
            (failure) {
          emit(InsertDeliveryProcessAndReturnIdForCurrentUserFailure( errMessage: failure.errorMessage));
          throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
        },
            (deliveryProcessModel) {
          emit(InsertDeliveryProcessAndReturnIdForCurrentUserSuccess(deliveryProcessModel: deliveryProcessModel,),);
          return deliveryProcessModel;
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

