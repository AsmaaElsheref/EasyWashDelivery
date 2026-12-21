import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'paged_deliveries_state.dart';
/*class GetAllPaginatedPendingCustomPackageCubit extends Cubit<GetAllPaginatedPendingCustomPackageState>{
  final CustomPackageRepo customPackageRepo;
  GetAllPaginatedPendingCustomPackageCubit(this.customPackageRepo):super(GetAllPaginatedPendingCustomPackageInitial());
  Future<void> getAllPaginatedPendingCustomPackage({
    required int pageSize,
    required int pageNumber,
    required String filter
  }) async {
    /*// Comment this out if you want to keep the old data displayed
     emit(GetFilteredCertificatesLoading());*/
    final result = await customPackageRepo.getAllPaginatedPendingCustomPackage(
      pageSize: pageSize,
      pageNumber: pageNumber, filter:filter,
    );

    result.fold(
          (failure) => emit(GetAllPaginatedPendingCustomPackageFailure(errMessage: failure.errorMessage)),
          (list) => emit(GetAllPaginatedPendingCustomPackageSuccess(getAllPaginatedPendingCustomPackageList: list)),
    );
  }
}*/

class GetAllPaginatedDeliveryProcessCubit
    extends Cubit<GetAllPaginatedDeliveryProcessState> {

  final DeliveryProcessRepo deliveryProcessRepo;

  GetAllPaginatedDeliveryProcessCubit(this.deliveryProcessRepo)
      : super(GetAllPaginatedDeliveryProcessInitial());

  List<DeliveryProcessModel> allDeliveryProcess = [];
  bool _isInitialLoaded = false;
  int currentPage = 1;
  bool isLoadingMore = false;
  bool hasMoreData = true;
  int totalCount = 0;
  void setTotalCount(int count) {
    totalCount = count;
  }
  Future<void> getPaginatedDeliveryProcess({
    required int pageSize,
    required String filter,
    bool isFirstLoad = false,
  }) async {
    if (isLoadingMore || !hasMoreData) return;

    // 🔥 prevent duplicate initial calls
    if (isFirstLoad && _isInitialLoaded) return;
    _isInitialLoaded = true;

    if (isFirstLoad) {
      currentPage = 1;
      allDeliveryProcess.clear();
      hasMoreData = true;
      emit(GetAllPaginatedDeliveryProcessLoading());
    } else {
      isLoadingMore = true;
    }

    final result = await deliveryProcessRepo.getAllPaginatedDeliveryProcess(
      pageSize: pageSize,
      pageNumber: currentPage,
      filter: filter,
    );

    result.fold(
          (failure) {
        isLoadingMore = false;
        emit(GetAllPaginatedDeliveryProcessFailure(
          errMessage: failure.errorMessage,
        ));
      },
          (newList) {
        isLoadingMore = false;

        if (isFirstLoad) {
          allDeliveryProcess = newList; // 🔥 replace not add
        } else {
          allDeliveryProcess.addAll(newList);
        }

        currentPage++;

        if (totalCount != 0 &&
            allDeliveryProcess.length >= totalCount) {
          hasMoreData = false;
        }

        emit(GetAllPaginatedDeliveryProcessSuccess(
          getAllPaginatedDeliveryProcessList: allDeliveryProcess,
        ));
      },
    );
  }
  /*Future<void> getPaginatedPackages({
    required int pageSize,
    required String filter,
    bool isFirstLoad = false,
  }) async {
    if (isLoadingMore || !hasMoreData) return;

    if (isFirstLoad) {
      currentPage = 1;
      allPendingPackages.clear();
      hasMoreData = true;
      emit(GetAllPaginatedPendingCustomPackageLoading());
    } else {
      isLoadingMore = true;
    }

    final result = await customPackageRepo.getAllPaginatedPendingCustomPackage(
      pageSize: pageSize,
      pageNumber: currentPage,
      filter: filter,
    );

    result.fold(
          (failure) {
        isLoadingMore = false;
        emit(GetAllPaginatedPendingCustomPackageFailure(
            errMessage: failure.errorMessage));
      },
          (newList) {
        isLoadingMore = false;

        if (newList.isEmpty) {
          hasMoreData = false;
        } else {
          currentPage++;
          allPendingPackages.addAll(newList);

          if (totalCount != 0 && allPendingPackages.length >= totalCount) {
            hasMoreData = false;
          }
        }

        emit(GetAllPaginatedPendingCustomPackageSuccess(
          getAllPaginatedPendingCustomPackageList: allPendingPackages,
        ));
      },
    );
  }*/
  void reset() {
    allDeliveryProcess.clear();
    currentPage = 1;
    hasMoreData = true;
    isLoadingMore = false;
    _isInitialLoaded = false;
  }

}
/*Future<void> getPackages({
    required int pageSize,
    required String filter,
    bool isFirstLoad = false,
  }) async {

    if (isLoadingMore || !hasMoreData) return;

    if (isFirstLoad) {
      currentPage = 1;
      allPendingPackages.clear();
      hasMoreData = true;
      emit(GetAllPaginatedPendingCustomPackageLoading());
    } else {
      isLoadingMore = true;
    }

    final result = await customPackageRepo.getAllPaginatedPendingCustomPackage(
      pageSize: pageSize,
      pageNumber: currentPage,
      filter: filter,
    );

    result.fold(
          (failure) {
        isLoadingMore = false;
        emit(GetAllPaginatedPendingCustomPackageFailure(
            errMessage: failure.errorMessage));
      },

          (newList) {
        isLoadingMore = false;

        if (newList.isEmpty) {
          hasMoreData = false;
        } else {
          currentPage++;
          allPendingPackages.addAll(newList);

          // ✅ هنا الصح
          if (allPendingPackages.length >= totalCount) {
            hasMoreData = false;
          }
        }

        emit(GetAllPaginatedPendingCustomPackageSuccess(
          getAllPaginatedPendingCustomPackageList: allPendingPackages,
        ));
      },
    );
  }*/
