import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

const String baseUrl = 'https://dummyjson.com/';

class DioService {
  static final DioService instance = DioService._();

  late final Dio _dio;

  DioService._() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
      ),
    );

    _addInterceptors();
  }

  void _addInterceptors() {
    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    }
  }

  Future<Response> get(String path, {Map<String, dynamic>? queryParams, Map<String, dynamic>? data}) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParams, data: data);
      // final response = await _dio.fetch(RequestOptions(baseUrl: path, queryParameters: queryParams, data: data));
      return response;
    } on DioException catch (e) {
      throw Exception(e.message);
    }
  }
}
