
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repos/order_repo.dart';
import 'add_order_with_items_state.dart';

class InsertOrderWithItemsForCurrentUserCubit extends Cubit<InsertOrderWithItemsForCurrentUserState>{
  OrderRepo orderRepo;
  InsertOrderWithItemsForCurrentUserCubit(this.orderRepo):super(InsertOrderWithItemsForCurrentUserInitial());
  Future<void> insertOrderWithItemsForCurrentUser({required OrderModel orderModel}) async {
    emit(InsertOrderWithItemsForCurrentUserLoading());
    var result = await orderRepo.insertOrderWithItemsForCurrentUser(orderModel: orderModel);
    result.fold(
          (failure) => emit(InsertOrderWithItemsForCurrentUserFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertOrderWithItemsForCurrentUserSuccess()),
    );
  }
}