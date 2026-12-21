import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/order_repo.dart';
import 'get_all_paginated_order_state.dart';
/*class GetAllPaginatedOrderCubit extends Cubit<GetAllPaginatedOrderState>{
  final OrderRepo orderRepo;
  GetAllPaginatedOrderCubit(this.orderRepo):super(GetAllPaginatedOrderInitial());
  Future<void> getAllPaginatedOrder({
    required int pageSize,
    required int pageNumber,
    required String filter
  }) async {
    /*// Comment this out if you want to keep the old data displayed
     emit(GetFilteredCertificatesLoading());*/
    final result = await orderRepo.getAllPaginatedBranch(
      pageSize: pageSize,
      pageNumber: pageNumber, filter:filter,
    );

    result.fold(
          (failure) => emit(GetAllPaginatedBranchFailure(errMessage: failure.errorMessage)),
          (list) => emit(GetAllPaginatedBranchSuccess(getAllPaginatedBranchList: list)),
    );
  }
}*/
