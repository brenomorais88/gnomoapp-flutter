import 'package:dio/dio.dart';

class ApiClient {
  ApiClient() : _dio = Dio(_baseOptions) {
    _dio.interceptors.addAll([
      _AuthInterceptor(),
      LogInterceptor(
        requestBody: true,
        responseBody: true,
      ),
    ]);
  }

  static final BaseOptions _baseOptions = BaseOptions(
    baseUrl: 'http://localhost:8080',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    sendTimeout: const Duration(seconds: 10),
    headers: const <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  );

  final Dio _dio;

  Dio get dio => _dio;
}

/// Placeholder interceptor for future auth token handling.
class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    // Future: attach Authorization header/token refresh flow here.
    handler.next(options);
  }
}
