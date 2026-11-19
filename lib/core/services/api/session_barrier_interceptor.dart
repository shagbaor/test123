import 'package:dio/dio.dart';
import 'package:vorapicks/core/errors/session_expired_exception.dart';
import 'package:vorapicks/core/services/session/session_manager.dart';
import 'package:vorapicks/core/services/session/session_status.dart';

class SessionBarrierInterceptor extends Interceptor {
  SessionBarrierInterceptor(this._sessionManager, this._dio);

  final SessionManager _sessionManager;
  final Dio _dio;

  static const _bypassPrefixes = ['/auth/', '/template/'];

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final shouldBypass = _bypassPrefixes.any(options.path.startsWith);
    if (shouldBypass) {
      handler.next(options);
      return;
    }

    switch (_sessionManager.status) {
      case SessionStatus.ready:
        handler.next(options);
      case SessionStatus.invalid:
        handler.reject(
          DioException(
            requestOptions: options,
            error: SessionExpiredException(),
            type: DioExceptionType.cancel,
            message: 'Session expired. Request rejected.',
          ),
        );
      case SessionStatus.bootstrapping:
        try {
          await _sessionManager.ready;

          final authHeader = _dio.options.headers['Authorization'];
          if (authHeader != null) {
            options.headers['Authorization'] = authHeader;
          }

          handler.next(options);
        } on SessionExpiredException catch (error) {
          handler.reject(
            DioException(
              requestOptions: options,
              error: error,
              type: DioExceptionType.cancel,
              message: 'Session expired during bootstrap. Request rejected.',
            ),
          );
        }
    }
  }
}
