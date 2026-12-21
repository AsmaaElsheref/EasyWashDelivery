
import 'package:app/features/delivery_process/data/delivery_process_repo/delivery_process_repo.dart';
import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:app/features/delivery_process/data/models/order_delivery_image_model.dart';
import 'package:app/features/delivery_process/data/models/order_receipt_image_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'add_receipt_image_state.dart';

class InsertOrderReceiptImageCubit extends Cubit<InsertOrderReceiptImageState>{
  DeliveryProcessRepo deliveryProcessRepo;
  InsertOrderReceiptImageCubit(this.deliveryProcessRepo):super(InsertOrderReceiptImageInitial());
  Future<void> insertOrderReceiptImage({required OrderReceiptImageModel orderReceiptImageModel}) async {
    emit(InsertOrderReceiptImageLoading());
    var result = await deliveryProcessRepo.insertOrderReceiptImage(orderReceiptImageModel: orderReceiptImageModel);
    result.fold(
          (failure) => emit(InsertOrderReceiptImageFailure(errMessage: failure.errorMessage)),
          (_) => emit(InsertOrderReceiptImageSuccess()),
    );
  }
}