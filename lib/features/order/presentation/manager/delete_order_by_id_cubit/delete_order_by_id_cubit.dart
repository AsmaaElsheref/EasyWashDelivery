import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/order_repo.dart';
import 'delete_order_by_id_state.dart';
class DeleteOrderByIdCubit extends Cubit<DeleteOrderByIdState>{
  final OrderRepo orderRepo;
  DeleteOrderByIdCubit(this.orderRepo):super(DeleteOrderByIdInitial());
  Future<void>deleteOrderById({required int id})async{
    emit(DeleteOrderByIdLoading());
    var result = await orderRepo.deleteOrder(orderId: id);
    result.fold((failure) => emit(DeleteOrderByIdFailure(errMessage: failure.errorMessage)), (_) => emit(DeleteOrderByIdSuccess()));
  }

}