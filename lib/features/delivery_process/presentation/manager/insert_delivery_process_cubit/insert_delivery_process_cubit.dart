
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'insert_delivery_process_states.dart';

class InsertDeliveryProcessCubit extends Cubit<InsertDeliveryProcessState>{
  DeliveryProcessRepo deliveryProcessRepo;
  InsertDeliveryProcessCubit(this.deliveryProcessRepo):super(InsertDeliveryProcessInitial());
  Future<void> insertAddress({required DeliveryProcessModel deliveryProcessModel}) async {
    emit(InsertDeliveryProcessLoading());
    var result = await deliveryProcessRepo.insertDeliveryProcess(deliveryProcessModel: deliveryProcessModel);
    result.fold(
          (failure) => emit(InsertDeliveryProcessFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertDeliveryProcessSuccess()),
    );
  }
}