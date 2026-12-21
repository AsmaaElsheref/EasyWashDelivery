
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'pickup_from_client_state.dart';
/*Future<void> pickedDeliveryProcessFromClientById({
  required int id,
  required List<String> images,
}) async {
  emit(PickedDeliveryProcessFromClientByIdLoading());

  final result = await deliveryProcessRepo.pickedDeliveryProcessFromClient(
    deliveryProcessId: id,
    images: images,
  );

  result.fold(
        (failure) => emit(
      PickedDeliveryProcessFromClientByIdFailure(
        errMessage: failure.errorMessage,
      ),
    ),
        (_) => emit(PickedDeliveryProcessFromClientByIdSuccess()),
  );
}*/
class PickedDeliveryProcessFromClientByIdCubit extends Cubit<PickedDeliveryProcessFromClientByIdState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  PickedDeliveryProcessFromClientByIdCubit(this.deliveryProcessRepo):super(PickedDeliveryProcessFromClientByIdInitial());
  Future<void>pickedDeliveryProcessFromClientById({required int id,required List<String> images})async{
    emit(PickedDeliveryProcessFromClientByIdLoading());
    var result = await deliveryProcessRepo.pickedDeliveryProcessFromClient(deliveryProcessId: id, images: images);
    result.fold((failure) => emit(PickedDeliveryProcessFromClientByIdFailure(errMessage: failure.errorMessage)), (_) => emit(PickedDeliveryProcessFromClientByIdSuccess()));
  }

}

