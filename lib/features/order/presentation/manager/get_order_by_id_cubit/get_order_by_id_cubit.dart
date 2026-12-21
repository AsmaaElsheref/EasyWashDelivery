import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/order_repo.dart';
import 'get_order_by_id_state.dart';

class GetOrderByIdCubit extends Cubit<GetOrderByIdState> {
  final OrderRepo orderRepo;
  GetOrderByIdCubit(this.orderRepo) : super(GetOrderByIdInitial());
  Future<void> getOrderById({required int id}) async {
    emit(GetOrderByIdLoading());
    var result = await orderRepo.getOrderById(id: id);
    result.fold(
      (failure) => emit(GetOrderByIdFailure(errMessage: failure.errorMessage)),
      (getOrderByIdModel) =>
          emit(GetOrderByIdSuccess(orderByIDModel: getOrderByIdModel)),
    );
  }
}
