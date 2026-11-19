import 'package:dio/dio.dart';
import 'package:vorapicks/core/errors/app_exception.dart';
import 'package:vorapicks/core/services/api/api_client.dart';
import 'package:vorapicks/core/services/api/api_response.dart';

mixin BaseRepository {
  Future<ApiResponse<T>> guard<T>(Future<T> Function() callback) async {
    try {
      final result = await callback();
      return Success(result);
    } on Exception catch (error, stackTrace) {
      if (error is AppException) {
        return Failure(error, stackTrace: stackTrace);
      }

      if (error is DioException) {
        return Failure(
          _mapDioException(error, stackTrace: stackTrace),
          stackTrace: stackTrace,
        );
      }

      return Failure(
        AppException(
          error.toString(),
          sourceError: error,
          stackTrace: stackTrace,
        ),
        stackTrace: stackTrace,
      );
    } on Object catch (error, stackTrace) {
      return Failure(
        AppException(
          'Unknown error: $error',
          sourceError: error,
          stackTrace: stackTrace,
        ),
        stackTrace: stackTrace,
      );
    }
  }

  AppException _mapDioException(
    DioException exception, {
    required StackTrace stackTrace,
  }) {
    if (exception.type == DioExceptionType.cancel) {
      return AppException.cancelled(
        exception.message ?? 'Request cancelled',
        code: exception.response?.statusCode ?? exception.response?.code,
        sourceError: exception,
        stackTrace: stackTrace,
      );
    }

    final statusCode =
        exception.response?.statusCode ?? exception.response?.code;
    final message =
        exception.response?.message ??
        exception.response?.fullMessage ??
        exception.message ??
        'Something went wrong';

    if (statusCode == 401 || statusCode == 403) {
      return AppException(
        message,
        code: statusCode,
        sourceError: exception,
        stackTrace: stackTrace,
        type: AppExceptionType.auth,
      );
    }

    if (statusCode == 400 || statusCode == 409 || statusCode == 422) {
      return AppException(
        message,
        code: statusCode,
        sourceError: exception,
        stackTrace: stackTrace,
        type: AppExceptionType.validation,
      );
    }

    if (exception.type == DioExceptionType.connectionError ||
        exception.type == DioExceptionType.connectionTimeout ||
        exception.type == DioExceptionType.receiveTimeout ||
        exception.type == DioExceptionType.sendTimeout) {
      return AppException(
        message,
        code: statusCode,
        sourceError: exception,
        stackTrace: stackTrace,
        type: AppExceptionType.network,
      );
    }

    if (statusCode != null && statusCode >= 500) {
      return AppException(
        message,
        code: statusCode,
        sourceError: exception,
        stackTrace: stackTrace,
        type: AppExceptionType.server,
      );
    }

    return AppException(
      message,
      code: statusCode,
      sourceError: exception,
      stackTrace: stackTrace,
    );
  }
}
