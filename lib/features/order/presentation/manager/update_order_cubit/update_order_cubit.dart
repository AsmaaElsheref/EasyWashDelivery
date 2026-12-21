import 'package:app/features/order/presentation/manager/update_order_cubit/update_order_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../branch_service/data/repos/branch_service_repos/branch_service_repos.dart';
import '../../../data/models/order_model.dart';
import '../../../data/repos/order_repo.dart';

class UpdateOrderCubit extends Cubit<UpdateOrderState>{
  OrderRepo orderRepo;
  UpdateOrderCubit(this.orderRepo):super(UpdateOrderInitial());

  Future<void> updateOrder({required OrderModel orderUpdateInputModel}) async {
    emit(UpdateOrderLoading());
    var result = await orderRepo.updateOrder(orderUpdateInputModel:orderUpdateInputModel);
    result.fold(
          (failure) => emit(UpdateOrderFailure(errMessage: failure.errorMessage)),
          (_) => emit(UpdateOrderSuccess()),
    );
  }
/*void acceptUser(AcceptedRequests acceptedRequest) {
    final updatedPending = List<AcceptedRequests>.from(state.campingGroupByIDModel.pendingRequests!)
      ..removeWhere((element) => element.id == acceptedRequest.id);

    final updatedAccepted = List<AcceptedRequests>.from(state.campingGroupByIDModel.acceptedRequests ?? [])
      ..add(acceptedRequest);

    final updatedModel = state.campingGroupByIDModel.copyWith(
      pendingRequests: updatedPending,
      acceptedRequests: updatedAccepted,
    );

    emit(CampingGroupByIDSuccess(updatedModel));
  }*/
}