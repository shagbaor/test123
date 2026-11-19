enum AppExceptionType { cancel, auth, validation, network, server, unknown }

class AppException implements Exception {
  AppException(
    this.message, {
    this.code,
    this.stackTrace,
    this.sourceError,
    this.type = AppExceptionType.unknown,
    this.isSilent = false,
  });

  factory AppException.cancelled(
    String message, {
    int? code,
    StackTrace? stackTrace,
    dynamic sourceError,
  }) {
    return AppException(
      message,
      code: code,
      stackTrace: stackTrace,
      sourceError: sourceError,
      type: AppExceptionType.cancel,
      isSilent: true,
    );
  }

  final String message;
  final int? code;
  final StackTrace? stackTrace;
  final dynamic sourceError;
  final AppExceptionType type;
  final bool isSilent;

  bool get isCancellation => type == AppExceptionType.cancel;
  bool get shouldNotifyUser => !isSilent;

  @override
  String toString() => 'AppException(type: $type, message: $message)';
}
