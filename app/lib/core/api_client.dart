import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/auth/auth_controller.dart';
import 'offline_cache.dart';
import 'server_config.dart';
import 'token_storage.dart';

final tokenStorageProvider = Provider((_) => TokenStorage());

class ApiException implements Exception {
  ApiException(this.statusCode, this.message, {this.fieldErrors = const {}});

  final int? statusCode;
  final String message;
  final Map<String, List<String>> fieldErrors;

  bool get isForbidden => statusCode == 403;
  bool get isNetwork => statusCode == null;
  bool get isUnauthorized => statusCode == 401;

  static ApiException from(Object error) {
    if (error is ApiException) return error;
    if (error is DioException) {
      final code = error.response?.statusCode;
      final data = error.response?.data;
      final fields = <String, List<String>>{};
      var message = error.message ?? 'error';
      if (data is Map) {
        message = (data['message'] ?? message).toString();
        final errors = data['errors'];
        if (errors is Map) {
          errors.forEach((k, v) => fields[k.toString()] =
              (v as List).map((e) => e.toString()).toList());
        }
      }
      return ApiException(code, message, fieldErrors: fields);
    }
    return ApiException(null, error.toString());
  }
}

final dioProvider = Provider<Dio>((ref) {
  // Rebuilt whenever the user changes the server address.
  final server = ref.watch(serverUrlProvider);
  final dio = Dio(BaseOptions(
    baseUrl: '$server/api/v1',
    connectTimeout: const Duration(seconds: 8),
    receiveTimeout: const Duration(seconds: 20),
    headers: {'Accept': 'application/json'},
  ));

  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) async {
      final token = await ref.read(tokenStorageProvider).read();
      if (token != null) options.headers['Authorization'] = 'Bearer $token';
      handler.next(options);
    },
    onError: (error, handler) {
      final isLogin = error.requestOptions.path.endsWith('/auth/login');
      if (error.response?.statusCode == 401 && !isLogin) {
        ref.read(authProvider.notifier).expire();
      }
      handler.next(error);
    },
  ));

  // after the 401 handling: it only acts when the server does not answer
  dio.interceptors.add(OfflineCache());

  return dio;
});
