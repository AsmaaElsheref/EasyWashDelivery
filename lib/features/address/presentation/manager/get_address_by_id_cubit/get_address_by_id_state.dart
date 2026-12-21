


import 'package:app/features/delivery_process/data/models/order_model.dart';

import '../../../data/models/address_model.dart';

abstract class GetAddressByIdState{}
class GetAddressByIdInitial extends GetAddressByIdState{}
class GetAddressByIdLoading extends GetAddressByIdState{}
class GetAddressByIdSuccess extends  GetAddressByIdState{
  final AddressModel addressByIDModel ;
  GetAddressByIdSuccess({required this.addressByIDModel});
}
class GetAddressByIdFailure extends GetAddressByIdState{
  final String errMessage;
  GetAddressByIdFailure({required this.errMessage});
}