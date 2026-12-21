
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'deliver_to_client_state.dart';
class DeliveredDeliveryProcessToClientByIdCubit extends Cubit<DeliveredDeliveryProcessToClientByIdState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  DeliveredDeliveryProcessToClientByIdCubit(this.deliveryProcessRepo):super(DeliveredDeliveryProcessToClientByIdInitial());
  Future<void>deliveredDeliveryProcessToClientById({required int id,required List<String>images})async{
    emit(DeliveredDeliveryProcessToClientByIdLoading());
    var result = await deliveryProcessRepo.deliveredDeliveryProcessToClient(deliveryProcessId: id,images: images);
    result.fold((failure) => emit(DeliveredDeliveryProcessToClientByIdFailure(errMessage: failure.errorMessage)), (_) => emit(DeliveredDeliveryProcessToClientByIdSuccess()));
  }

}