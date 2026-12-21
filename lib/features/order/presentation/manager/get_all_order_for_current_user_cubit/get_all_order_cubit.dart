import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/order_repo.dart';
import 'get_all_order_state.dart';
class GetAllOrderForCurrentUserCubit extends Cubit<GetAllOrderForCurrentUserState>{
  final OrderRepo orderRepo;
  GetAllOrderForCurrentUserCubit(this.orderRepo):super(GetAllOrderForCurrentUserInitial());
  Future<void>getAllOrderForCurrentUser()async{
    emit(GetAllOrderForCurrentUserLoading());
    var result = await  orderRepo.getAllOrderForCurrentUser();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllOrderForCurrentUserFailure(errMessage: failure.errorMessage)), (getAllOrderForCurrentUser) => emit(GetAllOrderForCurrentUserSuccess(orderList: getAllOrderForCurrentUser)));
  }
}