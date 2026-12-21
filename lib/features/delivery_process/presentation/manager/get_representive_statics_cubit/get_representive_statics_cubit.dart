import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'get_representive_statics_state.dart';
class GetRepresentativeStaticsStaticsCubit extends Cubit<GetRepresentativeStaticsStaticsState>{
  final DeliveryProcessRepo deliveryProcessRepo;
  GetRepresentativeStaticsStaticsCubit(this.deliveryProcessRepo):super(GetRepresentativeStaticsStaticsInitial());
  Future<void>getRepresentativeStatics()async{
    emit(GetRepresentativeStaticsStaticsLoading());
    var result = await deliveryProcessRepo.getRepresentativeStatics();
    result.fold((failure) => emit(GetRepresentativeStaticsStaticsFailure(errMessage: failure.errorMessage)), (orderDetailsByDeliveryProcessIdModel) => emit(GetRepresentativeStaticsStaticsSuccess(representativeStaticsModel: orderDetailsByDeliveryProcessIdModel)));
  }
}