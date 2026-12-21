import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'running_deliveries_state.dart';

class GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit extends Cubit<GetAllRunningDeliveryForDeliveryProcessForCurrentUserState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  GetAllRunningDeliveryForDeliveryProcessForCurrentUserCubit(this.deliveryProcessRepo):super(GetAllRunningDeliveryForDeliveryProcessForCurrentUserInitial());
  Future<void>getAllRunningDeliveryForDeliveryProcessForCurrentUser()async{
    emit(GetAllRunningDeliveryForDeliveryProcessForCurrentUserLoading());
    var result = await  deliveryProcessRepo.getAllRunningDeliveryForDeliveryProcessForCurrentUser();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllRunningDeliveryForDeliveryProcessForCurrentUserFailure(errMessage: failure.errorMessage)), (runningDeliveryForDeliveryProcessList) => emit(GetAllRunningDeliveryForDeliveryProcessForCurrentUserSuccess(runningDeliveryForDeliveryProcessList: runningDeliveryForDeliveryProcessList)));
  }
}