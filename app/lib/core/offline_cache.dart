import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// null while the server answers; otherwise the date of the saved data on screen.
final offlineSince = ValueNotifier<DateTime?>(null);

/// No answer at all (no network, server off) or a gateway telling that the server is down.
bool isOffline(DioException error) {
  if (error.type == DioExceptionType.cancel) return false;
  final status = error.response?.statusCode;
  return status == null || status == 502 || status == 503 || status == 504;
}

/// Keeps the last answer of every GET on the phone and serves it when the server is unreachable.
/// The signed-in user is kept apart (see AuthController).
class OfflineCache extends Interceptor {
  static const _prefix = 'offline:';
  static const _userKey = '${_prefix}user';
  static const maxEntries = 100;

  static bool _cacheable(RequestOptions options) =>
      options.method == 'GET' && !options.path.startsWith('/auth/');

  @override
  Future<void> onResponse(Response response, ResponseInterceptorHandler handler) async {
    offlineSince.value = null;
    if (_cacheable(response.requestOptions) && response.statusCode == 200) {
      await _write('$_prefix${response.requestOptions.uri}', response.data);
    }
    handler.next(response);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (_cacheable(err.requestOptions) && isOffline(err)) {
      final saved = await _read('$_prefix${err.requestOptions.uri}');
      if (saved != null) {
        offlineSince.value = saved.at;
        return handler.resolve(
            Response(requestOptions: err.requestOptions, statusCode: 200, data: saved.data));
      }
    }
    handler.next(err);
  }

  static Future<void> saveUser(Map<String, dynamic> user) => _write(_userKey, user);

  static Future<({Map<String, dynamic> data, DateTime at})?> user() async {
    final saved = await _read(_userKey);
    return saved == null ? null : (data: saved.data as Map<String, dynamic>, at: saved.at);
  }

  /// Another account (or nobody) is going to use the app: forget everything.
  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    for (final key in prefs.getKeys().where((k) => k.startsWith(_prefix)).toList()) {
      await prefs.remove(key);
    }
    offlineSince.value = null;
  }

  static Future<({dynamic data, DateTime at})?> _read(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return (data: map['data'], at: DateTime.parse(map['at'] as String));
    } catch (_) {
      return null;
    }
  }

  static Future<void> _write(String key, Object? data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode({'at': DateTime.now().toIso8601String(), 'data': data}));
    await _trim(prefs);
  }

  /// Drops the oldest answers so the cache does not grow forever.
  static Future<void> _trim(SharedPreferences prefs) async {
    final keys = prefs.getKeys().where((k) => k.startsWith(_prefix) && k != _userKey).toList();
    if (keys.length <= maxEntries) return;
    // every entry starts with {"at":"<ISO date>", so the text itself sorts by date
    keys.sort((a, b) => prefs.getString(a)!.compareTo(prefs.getString(b)!));
    for (final key in keys.take(keys.length - maxEntries)) {
      await prefs.remove(key);
    }
  }
}
