
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../delivery_process/data/models/order_model.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repos/order_repo.dart';
import 'add_my_order_state.dart';

class InsertOrderForCurrentUserCubit extends Cubit<InsertOrderForCurrentUserState>{
  OrderRepo orderRepo;
  InsertOrderForCurrentUserCubit(this.orderRepo):super(InsertOrderForCurrentUserInitial());
  Future<void> insertOrderForCurrentUser({required OrderModel orderModel}) async {
    emit(InsertOrderForCurrentUserLoading());
    var result = await orderRepo.insertOrderForCurrentUser(orderModel: orderModel);
    result.fold(
          (failure) => emit(InsertOrderForCurrentUserFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertOrderForCurrentUserSuccess()),
    );
  }
}