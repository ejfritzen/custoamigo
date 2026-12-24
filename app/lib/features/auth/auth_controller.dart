import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api_client.dart';
import 'user.dart';

/// null = signed out. Loading while the stored token is validated at startup.
class AuthController extends AsyncNotifier<AuthUser?> {
  @override
  Future<AuthUser?> build() async {
    final token = await ref.read(tokenStorageProvider).read();
    if (token == null) return null;
    try {
      return await _fetchMe();
    } catch (_) {
      await ref.read(tokenStorageProvider).clear();
      return null;
    }
  }

  Future<AuthUser> _fetchMe() async {
    final res = await ref.read(dioProvider).get('/auth/me');
    return AuthUser.fromJson((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>);
  }

  Future<void> login(String email, String password) async {
    final dio = ref.read(dioProvider);
    try {
      final res = await dio.post('/auth/login',
          data: {'email': email, 'password': password});
      await ref
          .read(tokenStorageProvider)
          .write(res.data['access_token'] as String);
      state = AsyncData(AuthUser.fromJson(res.data['user'] as Map<String, dynamic>));
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> register(Map<String, dynamic> body) async {
    try {
      final res = await ref.read(dioProvider).post('/auth/register', data: body);
      await ref.read(tokenStorageProvider).write(res.data['access_token'] as String);
      state = AsyncData(AuthUser.fromJson(res.data['user'] as Map<String, dynamic>));
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> updateProfile(Map<String, dynamic> body) async {
    try {
      final res = await ref.read(dioProvider).patch('/auth/me', data: body);
      state = AsyncData(AuthUser.fromJson((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>));
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> forgotPassword(String email) async {
    try {
      await ref.read(dioProvider).post('/auth/forgot-password', data: {'email': email});
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> resetPassword({
    required String token,
    required String email,
    required String password,
  }) async {
    try {
      await ref.read(dioProvider).post('/auth/reset-password', data: {
        'token': token,
        'email': email,
        'password': password,
        'password_confirmation': password,
      });
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> logout() async {
    try {
      await ref.read(dioProvider).post('/auth/logout');
    } catch (_) {}
    await ref.read(tokenStorageProvider).clear();
    state = const AsyncData(null);
  }

  /// Local sign out when the server says the token is no longer valid.
  Future<void> expire() async {
    await ref.read(tokenStorageProvider).clear();
    state = const AsyncData(null);
  }
}

final authProvider =
    AsyncNotifierProvider<AuthController, AuthUser?>(AuthController.new);
