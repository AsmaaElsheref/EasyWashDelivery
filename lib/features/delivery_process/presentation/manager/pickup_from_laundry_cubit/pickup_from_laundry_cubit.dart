
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'pickup_from_laundry_state.dart';
class PickupDeliveryProcessFromLaundryByIdCubit extends Cubit<PickupDeliveryProcessFromLaundryByIdState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  PickupDeliveryProcessFromLaundryByIdCubit(this.deliveryProcessRepo):super(PickupDeliveryProcessFromLaundryByIdInitial());
  Future<void>pickupDeliveryProcessFromLaundryById({required int id})async{
    emit(PickupDeliveryProcessFromLaundryByIdLoading());
    var result = await deliveryProcessRepo.pickedDeliveryProcessFromLaundry(deliveryProcessId: id);
    result.fold((failure) => emit(PickupDeliveryProcessFromLaundryByIdFailure(errMessage: failure.errorMessage)), (_) => emit(PickupDeliveryProcessFromLaundryByIdSuccess()));
  }

}