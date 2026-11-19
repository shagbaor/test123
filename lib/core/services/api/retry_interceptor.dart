import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';

class RetryInterceptor extends Interceptor {
  RetryInterceptor({
    required this.dio,
    this.maxRetries = 2,
    this.initialBackoff = const Duration(milliseconds: 500),
    this.retryableStatuses = const {500, 502, 503, 504},
  });

  final Dio dio;
  final int maxRetries;
  final Duration initialBackoff;
  final Set<int> retryableStatuses;

  static const _retryHeader = 'x-retry-count';

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final retryCount = err.requestOptions.headers[_retryHeader] as int? ?? 0;
    if (retryCount >= maxRetries || !_shouldRetry(err)) {
      handler.next(err);
      return;
    }

    await Future<void>.delayed(initialBackoff * (retryCount + 1));
    final options = err.requestOptions;
    options.headers[_retryHeader] = retryCount + 1;

    try {
      final response = await dio.fetch<dynamic>(options);
      handler.resolve(response);
    } on DioException catch (error) {
      handler.next(error);
    }
  }

  bool _shouldRetry(DioException err) {
    if (err.type == DioExceptionType.cancel) {
      return false;
    }

    if (err.error is SocketException || err.error is TimeoutException) {
      return true;
    }

    if (err.type == DioExceptionType.connectionError ||
        err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout ||
        err.type == DioExceptionType.sendTimeout) {
      return true;
    }

    final statusCode = err.response?.statusCode;
    return statusCode != null && retryableStatuses.contains(statusCode);
  }
}
