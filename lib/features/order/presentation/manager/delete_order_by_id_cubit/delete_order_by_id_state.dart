abstract class DeleteOrderByIdState{}
class DeleteOrderByIdInitial extends DeleteOrderByIdState{}
class DeleteOrderByIdLoading extends DeleteOrderByIdState{}
class DeleteOrderByIdSuccess extends DeleteOrderByIdState{}
class DeleteOrderByIdFailure extends DeleteOrderByIdState{
  final String errMessage;
  DeleteOrderByIdFailure({required this.errMessage});
}