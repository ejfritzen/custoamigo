import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'config.dart';

const _prefsKey = 'server_url';

/// Value read from storage before the app starts (see main.dart).
final savedServerUrlProvider = Provider<String?>((_) => null);

/// Address of the CustoAmigo server (e.g. http://192.168.1.3:8180).
/// Chosen by the user in the settings; the --dart-define value is only the default.
class ServerUrlController extends Notifier<String> {
  @override
  String build() => ref.watch(savedServerUrlProvider) ?? AppConfig.apiBaseUrl;

  bool get isDefault => state == AppConfig.apiBaseUrl;

  Future<void> save(String url) async {
    state = url;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, url);
  }

  Future<void> restoreDefault() async {
    state = AppConfig.apiBaseUrl;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }
}

final serverUrlProvider =
    NotifierProvider<ServerUrlController, String>(ServerUrlController.new);

Future<String?> loadSavedServerUrl() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString(_prefsKey);
}
