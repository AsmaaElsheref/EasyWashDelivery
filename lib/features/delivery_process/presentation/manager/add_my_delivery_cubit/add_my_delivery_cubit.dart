import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'add_my_delivery_state.dart';

class InsertDeliveryProcessForCurrentUserCubit
    extends Cubit<InsertDeliveryProcessForCurrentUserState> {
  DeliveryProcessRepo deliveryProcessRepo;
  InsertDeliveryProcessForCurrentUserCubit(this.deliveryProcessRepo)
    : super(InsertDeliveryProcessForCurrentUserInitial());
  Future<void> insertDeliveryProcessForCurrentUser({
    required DeliveryProcessModel deliveryProcessModel,
  }) async {
    emit(InsertDeliveryProcessForCurrentUserLoading());
    var result = await deliveryProcessRepo.insertDeliveryProcessForCurrentUser(
      deliveryProcessModel: deliveryProcessModel,
    );
    result.fold(
      (failure) => emit(
        InsertDeliveryProcessForCurrentUserFailure(
          errMessage: failure.errorMessage,
        ),
      ),
      (_) => emit(InsertDeliveryProcessForCurrentUserSuccess()),
    );
  }
}
