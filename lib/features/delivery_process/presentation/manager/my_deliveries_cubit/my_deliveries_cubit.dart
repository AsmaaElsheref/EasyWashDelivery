import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'my_deliveries_state.dart';

class GetAllDeliveryProcessByCurrentUserCubit extends Cubit< GetAllDeliveryProcessByCurrentUserState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  GetAllDeliveryProcessByCurrentUserCubit(this.deliveryProcessRepo):super(GetAllDeliveryProcessByCurrentUserInitial());
  Future<void>getAllDeliveryProcessByCurrentUser()async{
    emit(GetAllDeliveryProcessByCurrentUserLoading());
    var result = await  deliveryProcessRepo.getAllDeliveryProcess();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllDeliveryProcessByCurrentUserFailure(errMessage: failure.errorMessage)), (getAllDeliveryProcessByCurrentUser) => emit(GetAllDeliveryProcessByCurrentUserSuccess(deliveryProcessList: getAllDeliveryProcessByCurrentUser)));
  }
}