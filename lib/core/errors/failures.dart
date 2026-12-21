import 'package:dio/dio.dart';

import 'api_message.dart';

abstract class Failure {
  final String errorMessage;
  const Failure(this.errorMessage);
}

class ServerFailure extends Failure {
  ServerFailure(String errorMessage) : super(errorMessage);

  factory ServerFailure.fromDioError(DioError dioError) {
    switch (dioError.type) {
      case DioErrorType.connectionTimeout:
        return ServerFailure('Connection timeout with ApiServer');
      case DioErrorType.sendTimeout:
        return ServerFailure('Send timeout with ApiServer');
      case DioErrorType.receiveTimeout:
        return ServerFailure('Receive timeout with ApiServer');
      case DioErrorType.badResponse:
        return ServerFailure.fromResponse(
          dioError.response?.statusCode ?? 0,
          apiErrorMessage(dioError),
        );
      case DioErrorType.cancel:
        return ServerFailure('Request to ApiServer was canceled');
      case DioErrorType.unknown:
        if (dioError.message!.contains('SocketException')) {
          return ServerFailure('No Internet Connection');
        }
        return ServerFailure('Unexpected Error, Please try again');
      default:
        return ServerFailure('Oops! There was an error, please try again');
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    String message = 'Oops! Something went wrong. Please try again.';

    if (response is String) {
      message = response;
    } else if (response is Map<String, dynamic>) {
      if (response.containsKey('error') &&
          response['error'] is Map<String, dynamic>) {
        message = response['error']['message']?.toString() ?? message;
      } else if (response.containsKey('message')) {
        message = response['message']?.toString() ?? message;
      } else if (response.containsKey('Message')) {
        message = response['Message']?.toString() ?? message;
      }
    }

    switch (statusCode) {
      case 400:
      case 401:
      case 403:
        return ServerFailure(
          message.isNotEmpty ? message : 'Authentication Error',
        );
      case 404:
        return ServerFailure(
          'Your request was not found. Please try again later.',
        );
      case 500:
        return ServerFailure(message);
      default:
        return ServerFailure(message);
    }
  }
}

/*class ServerFailure extends Failure {
  ServerFailure(String errorMessage) : super(errorMessage);

  factory ServerFailure.fromDioError(DioError dioError) {
    switch (dioError.type) {
      case DioErrorType.connectionTimeout:
        return ServerFailure('Connection timeout with ApiServer');
      case DioErrorType.sendTimeout:
        return ServerFailure('Send timeout with ApiServer');
      case DioErrorType.receiveTimeout:
        return ServerFailure('Receive timeout with ApiServer');
      case DioErrorType.badResponse:
        return ServerFailure.fromResponse(
          dioError.response?.statusCode ?? 0,
          dioError.response?.data,
        );
      case DioErrorType.cancel:
        return ServerFailure('Request to ApiServer was canceled');
      case DioErrorType.unknown:
        if (dioError.message!.contains('SocketException')) {
          return ServerFailure('No Internet Connection');
        }
        return ServerFailure('Unexpected Error, Please try again');
      default:
        return ServerFailure('Oops! There was an error, please try again');
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    if (statusCode == 400 || statusCode == 401 || statusCode == 403) {
      return ServerFailure(response['error']['message'] ?? 'Authentication Error');
    } else if (statusCode == 404) {
      return ServerFailure('Your request was not found. Please try again later.');
    } else if (statusCode == 500) {
      return ServerFailure('Internal server error. Please try again later.');
    } else {
      return ServerFailure('Oops! Something went wrong. Please try again.');
    }
  }
}*/
