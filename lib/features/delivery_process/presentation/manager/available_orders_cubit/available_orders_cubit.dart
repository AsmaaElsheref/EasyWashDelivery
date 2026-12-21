import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'available_orders_state.dart';
class GetAllOrderForRepresentiveForCurrentUserCubit extends Cubit<GetAllOrderForRepresentiveForCurrentUserState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  GetAllOrderForRepresentiveForCurrentUserCubit(this.deliveryProcessRepo):super(GetAllOrderForRepresentiveForCurrentUserInitial());
  Future<void>getAllOrderForRepresentiveForCurrentUser()async{
    emit(GetAllOrderForRepresentiveForCurrentUserLoading());
    var result = await  deliveryProcessRepo.getAllOrderForRepresentative();

    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllOrderForRepresentiveForCurrentUserFailure(errMessage: failure.errorMessage)), (getAllOrderForCurrentUser) => emit(GetAllOrderForRepresentiveForCurrentUserSuccess(orderList: getAllOrderForCurrentUser)));
  }
}