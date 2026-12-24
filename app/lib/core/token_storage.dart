import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Secure storage on the phone. In the browser it needs HTTPS (or localhost), so the web app
/// keeps the token in the browser's normal storage.
class TokenStorage {
  static const _key = 'access_token';
  final _storage = const FlutterSecureStorage();

  Future<String?> read() async {
    try {
      if (kIsWeb) return (await SharedPreferences.getInstance()).getString(_key);
      return await _storage.read(key: _key);
    } catch (_) {
      return null;
    }
  }

  Future<void> write(String token) async {
    try {
      if (kIsWeb) {
        await (await SharedPreferences.getInstance()).setString(_key, token);
      } else {
        await _storage.write(key: _key, value: token);
      }
    } catch (_) {}
  }

  Future<void> clear() async {
    try {
      if (kIsWeb) {
        await (await SharedPreferences.getInstance()).remove(_key);
      } else {
        await _storage.delete(key: _key);
      }
    } catch (_) {}
  }
}
