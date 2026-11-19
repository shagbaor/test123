import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:vorapicks/app/config/app_config.dart';
import 'package:vorapicks/app/injection.config.dart';
import 'package:vorapicks/core/services/api/retry_interceptor.dart';
import 'package:vorapicks/core/services/api/session_barrier_interceptor.dart';
import 'package:vorapicks/core/services/session/session_manager.dart';

final GetIt locator = GetIt.instance;

@InjectableInit(preferRelativeImports: true)
void configureDependencies() => locator.init();

@module
abstract class RegisterModule {
  @lazySingleton
  AppConfig appConfig() => AppConfig.fromEnvironment();

  @lazySingleton
  Dio dio(AppConfig config, SessionManager sessionManager) {
    final dio = Dio(
      BaseOptions(
        baseUrl: config.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        validateStatus: (status) => true,
        receiveDataWhenStatusError: true,
      ),
    );

    dio.interceptors.addAll([
      SessionBarrierInterceptor(sessionManager, dio),
      RetryInterceptor(dio: dio),
      PrettyDioLogger(requestBody: true),
    ]);

    return dio;
  }
}
