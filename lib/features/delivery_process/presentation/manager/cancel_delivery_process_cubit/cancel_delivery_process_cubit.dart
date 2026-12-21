import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cancel_delivery_process_state.dart';
class CancelDeliveryProcessByIdCubit extends Cubit<CancelDeliveryProcessByIdState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  CancelDeliveryProcessByIdCubit(this.deliveryProcessRepo):super(CancelDeliveryProcessByIdInitial());
  Future<void>cancelDeliveryProcessById({required int id})async{
    emit(CancelDeliveryProcessByIdLoading());
    var result = await deliveryProcessRepo.cancelDeliveryProcess(deliveryProcessId: id);
    result.fold((failure) => emit(CancelDeliveryProcessByIdFailure(errMessage: failure.errorMessage)), (_) => emit(CancelDeliveryProcessByIdSuccess()));
  }

}