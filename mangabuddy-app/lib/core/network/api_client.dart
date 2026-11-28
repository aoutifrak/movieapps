import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mangabuddy/core/config/env.dart';
import 'package:mangabuddy/core/network/api_exceptions.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

class ApiClient {
  late final Dio _dio;

  ApiClient({Dio? dio}) {
    _dio =
        dio ??
        Dio(
          BaseOptions(
            baseUrl: Env.apiBaseUrl,
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
            responseType: ResponseType.plain,
            headers: {
              'Accept': 'application/json',
              'Content-Type': 'application/json',
            },
          ),
        );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['x-api-key'] = Env.appApiSecret;
          handler.next(options);
        },
        onError: (error, handler) {
          final statusCode = error.response?.statusCode;
          String? message;
          try {
            final data = error.response?.data;
            if (data is String && data.isNotEmpty) {
              final decoded = jsonDecode(data);
              if (decoded is Map) {
                final cast = Map<String, dynamic>.from(decoded);
                message = cast['error']?.toString();
              }
            }
          } catch (_) {}
          message ??= error.message;

          final exception = switch (statusCode) {
            401 => UnauthorizedException(message ?? 'Unauthorized'),
            404 => NotFoundException(message ?? 'Not found'),
            _ when statusCode != null && statusCode >= 500 =>
              ServerErrorException(message ?? 'Server error'),
            _ => ApiException(
              message ?? 'Unknown error',
              statusCode: statusCode,
            ),
          };

          handler.reject(
            DioException(
              requestOptions: error.requestOptions,
              response: error.response,
              error: exception,
              type: error.type,
            ),
          );
        },
      ),
    );
  }

  dynamic _deepCast(dynamic value) {
    if (value is Map) {
      return value.map((k, v) => MapEntry(k.toString(), _deepCast(v)));
    }
    if (value is List) {
      return value.map(_deepCast).toList();
    }
    return value;
  }

  Future<Map<String, dynamic>> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.post<String>(
        path,
        data: data,
        queryParameters: queryParameters,
      );
      final body = response.data;
      if (body == null || body.isEmpty) return {};
      final decoded = jsonDecode(body);
      final cast = _deepCast(decoded);
      if (cast is Map) return Map<String, dynamic>.from(cast);
      return {};
    } on DioException catch (e) {
      if (e.error is ApiException) {
        rethrow;
      }
      throw NetworkException('Connection failed: ${e.message}');
    }
  }

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get<String>(
        path,
        queryParameters: queryParameters,
      );
      final body = response.data;
      if (body == null || body.isEmpty) return {};
      final decoded = jsonDecode(body);
      final cast = _deepCast(decoded);
      if (cast is Map) return Map<String, dynamic>.from(cast);
      return {};
    } on DioException catch (e) {
      if (e.error is ApiException) {
        rethrow;
      }
      throw NetworkException('Connection failed: ${e.message}');
    }
  }
}
