import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'delivery_count_state.dart';

class GetDeliveryProcessCountCubit extends Cubit<GetDeliveryProcessCountState>{
  DeliveryProcessRepo deliveryProcessRepo;
  GetDeliveryProcessCountCubit(this.deliveryProcessRepo):super(GetDeliveryProcessCountInitial());
  Future<int> getPendingCustomPackageCount({required String filter}) async {
    emit(GetDeliveryProcessCountLoading());
    final result = await deliveryProcessRepo.getDeliveryProcessCount(filter: filter
      // insertSessionWithOrdersModel: insertSessionWithOrdersModel,
    );
    return result.fold(
          (failure) {
        emit(GetDeliveryProcessCountFailure( errMessage: failure.errorMessage));
        throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
      },
          (deliveryProcessCount) {
        emit(GetDeliveryProcessCountSuccess(deliveryProcessCount:deliveryProcessCount));
        return deliveryProcessCount;
      },
    );
  }

}