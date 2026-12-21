import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../models/get_order_model_for_current_user.dart';
import '../models/order_model.dart';

abstract class OrderRepo {
  Future<Either<Failure, List<OrderModel>>> getAllOrder();
  Future<Either<Failure, List<GetOrderModelForCurrentUser>>>
  getAllOrderForCurrentUser();
  Future<Either<Failure, List<OrderModel>>> getAllOrderByUserId({
    required int userId,
  });
  Future<Either<Failure, OrderModel>> getOrderById({required int id});
  Future<Either<Failure, void>> insertOrder({required OrderModel orderModel});
  Future<Either<Failure, void>> updateOrder({
    required OrderModel orderUpdateInputModel,
  });
  Future<Either<Failure, OrderModel>> insertOrderAndReturnIdForCurrentUser({
    required OrderModel insertOrderModel,
  });
  Future<Either<Failure, void>> deleteOrder({required int orderId});

  /// OrderItem
  Future<Either<Failure, OrderModel>>
  insertOrderWithItemsForCurrentUserAndReturnId({
    required OrderModel orderModel,
  });
  Future<Either<Failure, void>> insertOrderWithItemsForCurrentUser({
    required OrderModel orderModel,
  });
  Future<Either<Failure, void>> insertOrderItem({
    required OrderItems orderItemModel,
  });
  Future<Either<Failure, void>> insertOrderForCurrentUser({
    required OrderModel orderModel,
  });
  Future<Either<Failure, void>> deleteOrderItemById({required int orderItemId});
  Future<Either<Failure, void>> deleteOrderItemRange({
    required List<OrderItems> orderItemList,
  });
  Future<Either<Failure, void>> updateOrderItem({
    required OrderItems orderItemUpdateInputModel,
  });
  Future<Either<Failure, OrderItems>> getOrderItemById({
    required int orderItemId,
  });
  Future<Either<Failure, List<OrderItems>>> getAllOrderItemByOrderId({
    required int orderId,
  });
  /*Future<Either<Failure,int>>getOrderCount();
  Future<Either<Failure,List<OrderModel>>>getAllPaginatedOrder({required int pageSize,required int pageNumber,required String filter});*/
}
