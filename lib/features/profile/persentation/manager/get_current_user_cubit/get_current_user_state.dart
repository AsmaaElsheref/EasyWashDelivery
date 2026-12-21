import 'package:app/features/profile/data/models/delivery_representative_model.dart';

abstract class GetCurrentUserState {}

class GetCurrentUserInitial extends GetCurrentUserState {}

class GetCurrentUserLoading extends GetCurrentUserState {}

class GetCurrentUserSuccess extends GetCurrentUserState {
  final DeliveryRepresentativeModel representative;
  GetCurrentUserSuccess({required this.representative});
}

class GetCurrentUserFailure extends GetCurrentUserState {
  final String errMessage;
  GetCurrentUserFailure({required this.errMessage});
}

