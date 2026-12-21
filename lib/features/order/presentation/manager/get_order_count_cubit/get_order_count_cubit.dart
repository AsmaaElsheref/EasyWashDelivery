
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/order_repo.dart';
import 'get_order_count_state.dart';
/*class GetOrderCountCubit extends Cubit<GetOrderCountState>{
  OrderRepo orderRepo;
  GetOrderCountCubit(this.orderRepo):super(GetOrderCountInitial());
  Future<int> getOrderCount() async {
    emit(GetOrderCountLoading());
    final result = await orderRepo.getBranchCount(
        // insertSessionWithOrdersModel: insertSessionWithOrdersModel,
    );

    return result.fold(
          (failure) {
        emit(GetBranchCountFailure( errMessage: failure.errorMessage));
        throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
      },
          (branchCount) {
        emit(GetBranchCountSuccess(branchCount:branchCount));
        return branchCount;
      },
    );
  }
}*/
/*class InsertAndReturnItemIdForInvoiceCubit extends Cubit<InsertAndReturnItemIdForInvoiceState>{
  InvoiceRepo invoiceRepo;
  InsertAndReturnItemIdForInvoiceCubit(this.invoiceRepo):super(InsertAndReturnItemIdForInvoiceInitial());
  Future<void> insertAndReturnItemIdForInvoiceInvoice({required InsertAndReturnIdModel insertAndReturnIdModel}) async {
    emit(InsertAndReturnItemIdForInvoiceLoading());
    var result = await invoiceRepo.insertAndReturnItemId(insertAndReturnIdModel: insertAndReturnIdModel);
    result.fold(
          (failure) => emit(InsertAndReturnItemIdForInvoiceFailure(errMessage: failure.errorMessage)),
          (itemId) => emit(InsertAndReturnItemIdForInvoiceSuccess(itemId: itemId)),
    );
  }
}*/