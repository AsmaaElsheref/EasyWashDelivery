import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/order_repo.dart';
import 'get_all_order_state.dart';
class GetAllOrderCubit extends Cubit<GetAllOrderState>{
  final OrderRepo orderRepo;
  GetAllOrderCubit(this.orderRepo):super(GetAllOrderInitial());
  Future<void>getAllOrder()async{
    emit(GetAllOrderLoading());
    var result = await  orderRepo.getAllOrder();
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllOrderFailure(errMessage: failure.errorMessage)), (getAllOrder) => emit(GetAllOrderSuccess(orderList: getAllOrder)));
  }
}