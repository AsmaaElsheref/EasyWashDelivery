

import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';
import 'package:app/features/delivery_process/data/models/order_model.dart';
import 'package:app/features/delivery_process/data/models/order_with_details_model.dart';
import 'package:app/features/delivery_process/data/models/representive_statics_model.dart';

abstract class GetRepresentativeStaticsStaticsState{}
class GetRepresentativeStaticsStaticsInitial extends GetRepresentativeStaticsStaticsState{}
class GetRepresentativeStaticsStaticsLoading extends GetRepresentativeStaticsStaticsState{}
class GetRepresentativeStaticsStaticsSuccess extends  GetRepresentativeStaticsStaticsState{
  final  RepresentativeStaticsModel representativeStaticsModel ;
  GetRepresentativeStaticsStaticsSuccess({required this.representativeStaticsModel});
}
class GetRepresentativeStaticsStaticsFailure extends GetRepresentativeStaticsStaticsState{
  final String errMessage;
  GetRepresentativeStaticsStaticsFailure({required this.errMessage});
}