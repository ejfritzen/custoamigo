import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api_client.dart';
import '../../core/offline_cache.dart';
import 'user.dart';

/// null = signed out. Loading while the stored token is validated at startup.
class AuthController extends AsyncNotifier<AuthUser?> {
  @override
  Future<AuthUser?> build() async {
    final token = await ref.read(tokenStorageProvider).read();
    if (token == null) return null;

    // With a saved profile the app opens at once, even without the server.
    final saved = await OfflineCache.user();
    if (saved != null) {
      Future(() => _refresh(token, saved.at));
      return AuthUser.fromJson(saved.data);
    }

    try {
      return await _fetchMe();
    } on DioException catch (e) {
      // Only the server can end a session: without network the token is kept.
      if (e.response?.statusCode == 401) await _forget();
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Checks the saved session with the server. A 401 signs out (see dioProvider).
  Future<void> _refresh(String token, DateTime savedAt) async {
    try {
      final user = await _fetchMe();
      if (await ref.read(tokenStorageProvider).read() == token) state = AsyncData(user);
    } on DioException catch (e) {
      if (isOffline(e)) offlineSince.value = savedAt;
    } catch (_) {}
  }

  Future<AuthUser> _fetchMe() async {
    final res = await ref.read(dioProvider).get('/auth/me');
    return _keep((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>);
  }

  Future<AuthUser> _keep(Map<String, dynamic> json) async {
    await OfflineCache.saveUser(json);
    return AuthUser.fromJson(json);
  }

  Future<void> _signedIn(Map<String, dynamic> data) async {
    await OfflineCache.clear();
    await ref.read(tokenStorageProvider).write(data['access_token'] as String);
    state = AsyncData(await _keep(data['user'] as Map<String, dynamic>));
  }

  Future<void> _forget() async {
    await ref.read(tokenStorageProvider).clear();
    await OfflineCache.clear();
  }

  Future<void> login(String email, String password) async {
    final dio = ref.read(dioProvider);
    try {
      final res = await dio.post('/auth/login',
          data: {'email': email, 'password': password});
      await _signedIn(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> register(Map<String, dynamic> body) async {
    try {
      final res = await ref.read(dioProvider).post('/auth/register', data: body);
      await _signedIn(res.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  Future<void> updateProfile(Map<String, dynamic> body) async {
    try {
      final res = await ref.read(dioProvider).patch('/auth/me', data: body);
      state = AsyncData(await _keep((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>));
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
    await _forget();
    state = const AsyncData(null);
  }

  /// Local sign out when the server says the token is no longer valid.
  Future<void> expire() async {
    await _forget();
    state = const AsyncData(null);
  }
}

final authProvider =
    AsyncNotifierProvider<AuthController, AuthUser?>(AuthController.new);
