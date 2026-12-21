

import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';

abstract class GetDeliveryProcessByOrderIdState{}
class GetDeliveryProcessByOrderIdInitial extends GetDeliveryProcessByOrderIdState{}
class GetDeliveryProcessByOrderIdLoading extends GetDeliveryProcessByOrderIdState{}
class GetDeliveryProcessByOrderIdSuccess extends  GetDeliveryProcessByOrderIdState{
  final DeliveryProcessModel deliveryProcessByOrderIdModel ;
  GetDeliveryProcessByOrderIdSuccess({required this.deliveryProcessByOrderIdModel});
}
class GetDeliveryProcessByOrderIdFailure extends GetDeliveryProcessByOrderIdState{
  final String errMessage;
  GetDeliveryProcessByOrderIdFailure({required this.errMessage});
}