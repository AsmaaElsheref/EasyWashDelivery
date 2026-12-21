import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/order_repo.dart';
import 'get_all_order_item_by_order_id_state.dart';
class GetAllOrderItemByOrderIdCubit extends Cubit<GetAllOrderItemByOrderIdState>{
  final OrderRepo orderRepo;
  GetAllOrderItemByOrderIdCubit(this.orderRepo):super(GetAllOrderItemByOrderIdInitial());
  Future<void>getAllOrderItemByOrderId({required int orderId})async{
    emit(GetAllOrderItemByOrderIdLoading());
    var result = await  orderRepo.getAllOrderItemByOrderId(orderId: orderId);
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllOrderItemByOrderIdFailure(errMessage: failure.errorMessage)), (getAllOrderItemByOrderId) => emit(GetAllOrderItemByOrderIdSuccess(orderList: getAllOrderItemByOrderId)));
  }
}