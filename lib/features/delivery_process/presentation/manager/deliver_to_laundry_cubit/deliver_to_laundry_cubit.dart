
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'deliver_to_laundry_state.dart';
class DeliveredDeliveryProcessToLaundryByIdCubit extends Cubit<DeliveredDeliveryProcessToLaundryByIdState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  DeliveredDeliveryProcessToLaundryByIdCubit(this.deliveryProcessRepo):super(DeliveredDeliveryProcessToLaundryByIdInitial());
  Future<void>deliveredDeliveryProcessToLaundryById({required int id})async{
    emit(DeliveredDeliveryProcessToLaundryByIdLoading());
    var result = await deliveryProcessRepo.deliveredDeliveryProcessToLaundry(deliveryProcessId: id);
    result.fold((failure) => emit(DeliveredDeliveryProcessToLaundryByIdFailure(errMessage: failure.errorMessage)), (_) => emit(DeliveredDeliveryProcessToLaundryByIdSuccess()));
  }

}