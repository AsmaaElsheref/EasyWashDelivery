
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_repos/branch_repos.dart';
import 'get_branch_count_state.dart';
class GetBranchCountCubit extends Cubit<GetBranchCountState>{
  BranchRepo branchRepo;
  GetBranchCountCubit(this.branchRepo):super(GetBranchCountInitial());
  Future<int> getBranchCount({required String query}) async {
    emit(GetBranchCountLoading());
    final result = await branchRepo.getBranchCount(filter: query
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