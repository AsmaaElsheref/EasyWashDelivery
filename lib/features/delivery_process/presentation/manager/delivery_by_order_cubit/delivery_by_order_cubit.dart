import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'delivery_by_order_state.dart';
class GetDeliveryProcessByOrderIdCubit extends Cubit<GetDeliveryProcessByOrderIdState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  GetDeliveryProcessByOrderIdCubit(this.deliveryProcessRepo):super(GetDeliveryProcessByOrderIdInitial());
  Future<void>getDeliveryProcessByOrderId({required int orderId})async{
    emit(GetDeliveryProcessByOrderIdLoading());
    var result = await deliveryProcessRepo.getDeliveryProcessByOrderId(orderId: orderId);
    result.fold((failure) => emit(GetDeliveryProcessByOrderIdFailure(errMessage: failure.errorMessage)), (getDeliveryProcessByOrderIdModel) => emit(GetDeliveryProcessByOrderIdSuccess(deliveryProcessByOrderIdModel: getDeliveryProcessByOrderIdModel)));
  }
}