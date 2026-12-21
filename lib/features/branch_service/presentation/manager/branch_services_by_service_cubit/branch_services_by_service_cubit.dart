import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repos/branch_service_repos/branch_service_repos.dart';
import 'branch_services_by_service_state.dart';
class GetAllBranchServiceByServiceIdCubit extends Cubit<GetAllBranchServiceByServiceIdState>{
  final BranchServiceRepo branchServiceRepo;
  GetAllBranchServiceByServiceIdCubit(this.branchServiceRepo):super(GetAllBranchServiceByServiceIdInitial());
  Future<void>getAllBranchServiceByServiceId({required int serviceId})async{
    emit(GetAllBranchServiceByServiceIdLoading());
    var result = await  branchServiceRepo.getBranchServicesByServiceId(serviceId: serviceId);
    // getAllCampingGroupRequests: getAllCampingGroupRequests
    result.fold((failure) => emit(GetAllBranchServiceByServiceIdFailure(errMessage: failure.errorMessage)), (getAllBranchServiceByServiceId) => emit(GetAllBranchServiceByServiceIdSuccess(branchServiceByServiceIdList: getAllBranchServiceByServiceId)));
  }
}