

import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';

abstract class GetDeliveryProcessByIdState{}
class GetDeliveryProcessByIdInitial extends GetDeliveryProcessByIdState{}
class GetDeliveryProcessByIdLoading extends GetDeliveryProcessByIdState{}
class GetDeliveryProcessByIdSuccess extends  GetDeliveryProcessByIdState{
  final DeliveryProcessModel deliveryProcessByIDModel ;
  GetDeliveryProcessByIdSuccess({required this.deliveryProcessByIDModel});
}
class GetDeliveryProcessByIdFailure extends GetDeliveryProcessByIdState{
  final String errMessage;
  GetDeliveryProcessByIdFailure({required this.errMessage});
}