import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repos/order_repo.dart';
import 'insert_order_states.dart';

class InsertOrderCubit extends Cubit<InsertOrderState>{
  OrderRepo orderRepo;
  InsertOrderCubit(this.orderRepo):super(InsertOrderInitial());
  Future<void> insertOrder({required OrderModel orderModel}) async {
    emit(InsertOrderLoading());
    var result = await orderRepo.insertOrder(orderModel: orderModel);
    result.fold(
          (failure) => emit(InsertOrderFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertOrderSuccess()),
    );
  }
}