
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'delete_delivery_state.dart';
class DeleteDeliveryProcessByIdCubit extends Cubit<DeleteDeliveryProcessByIdState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  DeleteDeliveryProcessByIdCubit(this.deliveryProcessRepo):super(DeleteDeliveryProcessByIdInitial());
  Future<void>deleteDeliveryProcessById({required int id})async{
    emit(DeleteDeliveryProcessByIdLoading());
    var result = await deliveryProcessRepo.deleteDeliveryProcess(deliveryProcessId: id);
    result.fold((failure) => emit(DeleteDeliveryProcessByIdFailure(errMessage: failure.errorMessage)), (_) => emit(DeleteDeliveryProcessByIdSuccess()));
  }

}