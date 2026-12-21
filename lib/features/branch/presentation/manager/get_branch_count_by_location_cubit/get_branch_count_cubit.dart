
import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_repos/branch_repos.dart';
import 'get_branch_count_by_location_state.dart';
class GetBranchCountByLocationCubit extends Cubit<GetBranchCountByLocationState>{
  BranchRepo branchRepo;
  GetBranchCountByLocationCubit(this.branchRepo):super(GetBranchCountByLocationInitial());
  Future<int> getBranchCountByLocation({required double longitude,required double latitude }) async {
    emit(GetBranchCountByLocationLoading());
    final result = await branchRepo.getBranchCountByLocation(longitude: longitude,latitude: latitude
        // insertSessionWithOrdersModel: insertSessionWithOrdersModel,
    );

    return result.fold(
          (failure) {
        emit(GetBranchCountByLocationFailure( errMessage: failure.errorMessage));
        throw Exception(failure.errorMessage); // or return -1 if you prefer a default error value
      },
          (branchCountByLocation) {
        emit(GetBranchCountByLocationSuccess(branchCountByLocation:branchCountByLocation));
        return branchCountByLocation;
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