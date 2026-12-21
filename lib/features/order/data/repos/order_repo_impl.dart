import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/constants/endpoint.dart';
import '../../../../core/data_provider/remote/dio_helper.dart';
import '../../../../core/errors/failures.dart';
import '../../../delivery_process/data/models/order_model.dart';
import '../models/get_order_model_for_current_user.dart';
import '../models/order_model.dart';
import 'order_repo.dart';

class OrderRepoImpl implements OrderRepo {
  @override
  Future<Either<Failure, void>> deleteOrder({required int orderId}) async {
    // TODO: implement deleteOrder
    var response = await DioHelper.putData(
      url: '${EndPoints.deleteOrder}$orderId',
      //,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        // clientByIdModel = ClientByIdModel.fromJson(response.data);
        return Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<OrderModel>>> getAllOrder() async {
    // TODO: implement getAllOrder
    List<OrderModel> getOrderList = [];
    var response = await DioHelper.getData(
      url: EndPoints.getAllOrder,
      //,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branch in response.data) {
          getOrderList.add(OrderModel.fromJson(branch));
        }
        return Right(getOrderList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, OrderModel>> getOrderById({required int id}) async {
    // TODO: implement getBranchById
    OrderModel orderByIDModel;
    var response = await DioHelper.getData(url: '${EndPoints.getOrderById}$id');
    try {
      if (response.statusCode == 200) {
        orderByIDModel = OrderModel.fromJson(response.data);
        return Right(orderByIDModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<GetOrderModelForCurrentUser>>>
  getAllOrderForCurrentUser() async {
    // TODO: implement getAllOrderForCurrentUser
    List<GetOrderModelForCurrentUser> getOrderListForCurrentUser = [];
    var response = await DioHelper.getData(
      url: EndPoints.getAllOrderForCurrentUser,
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var order in response.data) {
          getOrderListForCurrentUser.add(
            GetOrderModelForCurrentUser.fromJson(order),
          );
        }
        return Right(getOrderListForCurrentUser);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> insertOrder({
    required OrderModel orderModel,
  }) async {
    // TODO: implement insertOrder
    var response = await DioHelper.postData(
      url: EndPoints.insertOrder,
      data: orderModel.toJson(),
      //  token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(orderModel);
        return Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> updateOrder({
    required OrderModel orderUpdateInputModel,
  }) async {
    // TODO: implement updateOrder
    var response = await DioHelper.putData(
      url: EndPoints.updateOrder,
      data: orderUpdateInputModel.toJson(),
      //  token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(response.data['message']);
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<OrderModel>>> getAllOrderByUserId({
    required int userId,
  }) async {
    // TODO: implement getAllOrderByUserId
    List<OrderModel> getOrderList = [];
    var response = await DioHelper.getData(
      url: '${EndPoints.getAllOrderByUserId}$userId',
      //,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var branch in response.data) {
          getOrderList.add(OrderModel.fromJson(branch));
        }
        return Right(getOrderList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> deleteOrderItemById({
    required int orderItemId,
  }) async {
    // TODO: implement deleteOrderItemById
    var response = await DioHelper.putData(
      url: '${EndPoints.deleteOrderItem}$orderItemId',
      //  ,token: Constants.token
      data: {},
    );
    try {
      if (response.statusCode == 200) {
        // clientByIdModel = ClientByIdModel.fromJson(response.data);
        return Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> deleteOrderItemRange({
    required List<OrderItems> orderItemList,
  }) async {
    // TODO: implement deleteOrderItemRange
    try {
      var response = await DioHelper.putListData(
        url: EndPoints.deleteOrderItemRange,
        //   token: Constants.token,
        data: orderItemList.map((e) => e.toJson()).toList(),
      );

      if (response.statusCode == 200) {
        print(orderItemList);
        return Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, OrderItems>> getOrderItemById({
    required int orderItemId,
  }) async {
    // TODO: implement getOrderItemById
    OrderItems orderItemByIdModel;

    var response = await DioHelper.getData(
      url: '${EndPoints.getOrderItemById}$orderItemId',
      //  ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        orderItemByIdModel = OrderItems.fromJson(response.data);
        return Right(orderItemByIdModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> insertOrderItem({
    required OrderItems orderItemModel,
  }) async {
    // TODO: implement insertOrderItem
    var response = await DioHelper.postData(
      url: EndPoints.insertOrderItem,
      data: orderItemModel.toJson(),
      //   token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        print(orderItemModel);
        return Right(null);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> updateOrderItem({
    required OrderItems orderItemUpdateInputModel,
  }) async {
    // TODO: implement updateOrderItemItem
    var response = await DioHelper.putData(
      url: EndPoints.updateOrderItem,
      data: orderItemUpdateInputModel.toJson(),
      //    token: Constants.token
    );

    try {
      if (response.statusCode == 200) {
        return const Right(null);
      } else {
        return Left(response.data['message']);
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, List<OrderItems>>> getAllOrderItemByOrderId({
    required int orderId,
  }) async {
    // TODO: implement getAllOrderItemByOrderId
    List<OrderItems> getOrderItemList = [];
    var response = await DioHelper.getData(
      url: '${EndPoints.getAllOrderItemByOrderId}$orderId',
      // ,token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        for (var orderItem in response.data) {
          getOrderItemList.add(OrderItems.fromJson(orderItem));
        }
        return Right(getOrderItemList);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> insertOrderForCurrentUser({
    required OrderModel orderModel,
  }) async {
    // TODO: implement insertOrderForCurrentUser
    var response = await DioHelper.postData(
      url: EndPoints.insertOrderForCurrentUser,
      data: orderModel.toJson(),
      //   token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        print(orderModel);
        return Right(orderModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, OrderModel>> insertOrderAndReturnIdForCurrentUser({
    required OrderModel insertOrderModel,
  }) async {
    // TODO: implement insertOrderAndReturnIdForCurrentUser
    var response = await DioHelper.postData(
      url: EndPoints.insertOrderAndReturnIdForCurrentUser,
      data: insertOrderModel.toJson(),
      //   token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        print(insertOrderModel);
        return Right(insertOrderModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, void>> insertOrderWithItemsForCurrentUser({
    required OrderModel orderModel,
  }) async {
    // TODO: implement insertWithItemsForCurrentUser
    var response = await DioHelper.postData(
      url: EndPoints.insertOrderWithItemsForCurrentUser,
      data: orderModel.toJson(),
      //    token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        print(orderModel);
        return Right(orderModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }

  @override
  Future<Either<Failure, OrderModel>>
  insertOrderWithItemsForCurrentUserAndReturnId({
    required OrderModel orderModel,
  }) async {
    // TODO: implement insertOrderWithItemsForCurrentUserAndReturnId
    var response = await DioHelper.postData(
      url: EndPoints.insertOrderWithItemsForCurrentUserAndReturnId,
      data: orderModel.toJson(),
      //    token: Constants.token
    );
    try {
      if (response.statusCode == 200) {
        print(orderModel);
        return Right(orderModel);
      } else {
        return Left(ServerFailure(response.data['message']));
      }
    } catch (e) {
      if (e is DioError) {
        return Left(ServerFailure.fromDioError(e));
      } else {
        return Left(ServerFailure(e.toString()));
      }
    }
  }
}
// Future<Either<Failure,void>>insertOrderItem({required OrderItems orderItemModel});