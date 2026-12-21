
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'add_delivery_with_id_state.dart';
class InsertDeliveryProcessAndReturnIdCubit extends Cubit<InsertDeliveryProcessAndReturnIdState>{

  DeliveryProcessRepo deliveryProcessRepo;
  InsertDeliveryProcessAndReturnIdCubit(this.deliveryProcessRepo):super(InsertDeliveryProcessAndReturnIdInitial());
  Future<DeliveryProcessModel> insertDeliveryProcessAndReturnId({required DeliveryProcessModel deliveryProcess}) async {

    emit(InsertDeliveryProcessAndReturnIdLoading());
    final result = await deliveryProcessRepo.insertDeliveryProcessAndReturnId(
      insertDeliveryProcessModel: deliveryProcess,
    );

    return result.fold(
            (failure) {
          emit(InsertDeliveryProcessAndReturnIdFailure( errMessage: failure.errorMessage));
          throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
        },
            (deliveryProcess) {
          emit(InsertDeliveryProcessAndReturnIdSuccess(deliveryProcessModel: deliveryProcess,),);
          return deliveryProcess;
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

