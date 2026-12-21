import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'completed_deliveries_state.dart';
class GetAllDeliveredForDeliveryProcessCubit extends Cubit<GetAllDeliveredForDeliveryProcessState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  GetAllDeliveredForDeliveryProcessCubit(this.deliveryProcessRepo):super(GetAllDeliveredForDeliveryProcessInitial());
  Future<void>getAllDeliveredForDeliveryProcess()async{
    emit(GetAllDeliveredForDeliveryProcessLoading());
    var result = await  deliveryProcessRepo.getAllDeliveredForDeliveryProcess();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllDeliveredForDeliveryProcessFailure(errMessage: failure.errorMessage)), (deliveredForDeliveryProcessList) => emit(GetAllDeliveredForDeliveryProcessSuccess(deliveredForDeliveryProcessList: deliveredForDeliveryProcessList)));
  }
}