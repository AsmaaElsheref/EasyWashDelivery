
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_service_repos/branch_service_repos.dart';
import 'get_branch_service_count_state.dart';
class GetBranchServiceCountCubit extends Cubit<GetBranchServiceCountState>{
  BranchServiceRepo branchServiceRepo;
  GetBranchServiceCountCubit(this.branchServiceRepo):super(GetBranchServiceCountInitial());
  Future<int> getBranchServiceCount() async {
    emit(GetBranchServiceCountLoading());
    final result = await branchServiceRepo.getBranchServiceCount(
        // insertSessionWithOrdersModel: insertSessionWithOrdersModel,
    );

    return result.fold(
          (failure) {
        emit(GetBranchServiceCountFailure( errMessage: failure.errorMessage));
        throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
      },
          (branchServiceCount) {
        emit(GetBranchServiceCountSuccess(branchServiceCount:branchServiceCount));
        return branchServiceCount;
      },
    );
  }
}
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