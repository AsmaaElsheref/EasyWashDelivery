import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'delivery_details_state.dart';
class GetDeliveryProcessWithOrderDetailsByIdCubit extends Cubit<GetDeliveryProcessWithOrderDetailsByIdState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  GetDeliveryProcessWithOrderDetailsByIdCubit(this.deliveryProcessRepo):super(GetDeliveryProcessWithOrderDetailsByIdInitial());
  Future<void>getDeliveryProcessWithOrderDetailsById({required int ID})async{
    emit(GetDeliveryProcessWithOrderDetailsByIdLoading());
    var result = await deliveryProcessRepo.getDeliveryProcessWithOrderDetails(deliveryProcessId: ID);
    result.fold((failure) => emit(GetDeliveryProcessWithOrderDetailsByIdFailure(errMessage: failure.errorMessage)), (orderDetailsByDeliveryProcessIdModel) => emit(GetDeliveryProcessWithOrderDetailsByIdSuccess(orderDetailsByDeliveryProcessIdModel: orderDetailsByDeliveryProcessIdModel)));
  }
}