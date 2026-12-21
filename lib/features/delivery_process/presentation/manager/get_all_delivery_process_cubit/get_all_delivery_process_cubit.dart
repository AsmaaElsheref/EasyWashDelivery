import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'get_all_delivery_process_state.dart';
class GetAllDeliveryProcessCubit extends Cubit<GetAllDeliveryProcessState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  GetAllDeliveryProcessCubit(this.deliveryProcessRepo):super(GetAllDeliveryProcessInitial());
  Future<void>getAllDeliveryProcess()async{
    emit(GetAllDeliveryProcessLoading());
    var result = await  deliveryProcessRepo.getAllDeliveryProcess();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllDeliveryProcessFailure(errMessage: failure.errorMessage)), (getAllDeliveryProcess) => emit(GetAllDeliveryProcessSuccess(deliveryProcessList: getAllDeliveryProcess)));
  }
}