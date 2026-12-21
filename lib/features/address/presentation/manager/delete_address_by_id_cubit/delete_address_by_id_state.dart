abstract class DeleteAddressByIdState{}
class DeleteAddressByIdInitial extends DeleteAddressByIdState{}
class DeleteAddressByIdLoading extends DeleteAddressByIdState{}
class DeleteAddressByIdSuccess extends DeleteAddressByIdState{}
class DeleteAddressByIdFailure extends DeleteAddressByIdState{
  final String errMessage;
  DeleteAddressByIdFailure({required this.errMessage});
}