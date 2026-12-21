
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:app/features/delivery_process/data/models/order_delivery_image_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'add_delivery_image_state.dart';

class InsertOrderDeliveryImageCubit extends Cubit<InsertOrderDeliveryImageState>{
  DeliveryProcessRepo deliveryProcessRepo;
  InsertOrderDeliveryImageCubit(this.deliveryProcessRepo):super(InsertOrderDeliveryImageInitial());
  Future<void> insertOrderDeliveryImage({required OrderDeliveryImageModel orderDeliveryImageModel}) async {
    emit(InsertOrderDeliveryImageLoading());
    var result = await deliveryProcessRepo.insertOrderDeliveryImage(orderDeliveryImageModel: orderDeliveryImageModel);
    result.fold(
          (failure) => emit(InsertOrderDeliveryImageFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertOrderDeliveryImageSuccess()),
    );
  }
}