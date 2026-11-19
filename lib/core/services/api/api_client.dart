import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  void setToken(String token) {
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  void removeToken() {
    _dio.options.headers.remove('Authorization');
  }

  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.get<dynamic>(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response<dynamic>> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.post<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response<dynamic>> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.put<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response<dynamic>> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.delete<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<Response<dynamic>> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.patch<dynamic>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }
}

extension ApiClientExt on Response<dynamic> {
  Map<String, dynamic>? get responseMap => data as Map<String, dynamic>?;

  bool get success => responseMap?['status'] as bool? ?? false;

  int? get code => responseMap?['code'] as int?;

  String? get message => responseMap?['message'] as String?;

  List<String>? get errors {
    final value = responseMap?['errors'];
    if (value is List<dynamic>) {
      return value.map((item) => item.toString()).toList();
    }

    if (value == null) {
      return null;
    }

    return [value.toString()];
  }

  String get fullMessage =>
      '${message ?? 'Something went wrong'}'
      '${errors == null ? '' : ', ${errors!.join(', ')}'}';

  Map<String, dynamic> get parsedData =>
      responseMap?['data'] as Map<String, dynamic>? ?? <String, dynamic>{};

  List<dynamic> get parsedListData =>
      responseMap?['data'] as List<dynamic>? ?? const [];
}
