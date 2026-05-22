import 'package:dio/dio.dart';

import '../helpers/app_config.dart';
import 'interceptors/auth_interceptor.dart';

class AppClient {
  static final AppClient _instance = AppClient._internal();
  late final Dio dio;

  factory AppClient() => _instance;

  AppClient._internal() {
    dio = Dio(BaseOptions(
      baseUrl: AppConfig.resolvedApiBaseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
      headers: {'Content-Type': 'application/json'},
    ));
    dio.interceptors.add(AuthInterceptor());
  }

  Future<Response<dynamic>> get(String path, {Map<String, dynamic>? queryParameters}) => dio.get(path, queryParameters: queryParameters);
  Future<Response<dynamic>> post(String path, {Object? data}) => dio.post(path, data: data);
  Future<Response<dynamic>> put(String path, {Object? data}) => dio.put(path, data: data);
  Future<Response<dynamic>> delete(String path) => dio.delete(path);
}
