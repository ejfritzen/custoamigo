import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleController extends Notifier<Locale> {
  static const _key = 'locale';
  static const fallback = Locale('pt', 'BR');
  static const supported = [fallback, Locale('en'), Locale('es')];

  @override
  Locale build() {
    _load();
    return fallback;
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_key);
    final saved = supported.where((l) => l.languageCode == code);
    if (saved.isNotEmpty) state = saved.first;
  }

  Future<void> set(Locale locale) async {
    state = locale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, locale.languageCode);
  }
}

final localeProvider =
    NotifierProvider<LocaleController, Locale>(LocaleController.new);
