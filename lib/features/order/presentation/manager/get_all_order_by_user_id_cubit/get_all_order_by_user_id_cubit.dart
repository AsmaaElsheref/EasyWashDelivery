import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/order_repo.dart';
import 'get_all_order_by_user_id_state.dart';
class GetAllOrderByUserIdCubit extends Cubit<GetAllOrderByUserIdState>{
  final OrderRepo orderRepo;
  GetAllOrderByUserIdCubit(this.orderRepo):super(GetAllOrderByUserIdInitial());
  Future<void>getAllOrderByUserId({required int userId})async{
    emit(GetAllOrderByUserIdLoading());
    var result = await  orderRepo.getAllOrder();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllOrderByUserIdFailure(errMessage: failure.errorMessage)), (getAllOrder) => emit(GetAllOrderByUserIdSuccess(orderList: getAllOrder)));
  }
}