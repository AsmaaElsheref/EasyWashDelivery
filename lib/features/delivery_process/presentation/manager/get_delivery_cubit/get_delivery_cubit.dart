import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'get_delivery_state.dart';
class GetDeliveryProcessByIdCubit extends Cubit<GetDeliveryProcessByIdState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  GetDeliveryProcessByIdCubit(this.deliveryProcessRepo):super(GetDeliveryProcessByIdInitial());
  Future<void>getDeliveryProcessById({required int ID})async{
    emit(GetDeliveryProcessByIdLoading());
    var result = await deliveryProcessRepo.getDeliveryProcessById(deliveryProcessId: ID);
    result.fold((failure) => emit(GetDeliveryProcessByIdFailure(errMessage: failure.errorMessage)), (getDeliveryProcessByIdModel) => emit(GetDeliveryProcessByIdSuccess(deliveryProcessByIDModel: getDeliveryProcessByIdModel)));
  }
}