import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'core/server_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final saved = await loadSavedServerUrl();
  runApp(ProviderScope(
    overrides: [savedServerUrlProvider.overrideWithValue(saved)],
    child: const PersonalApp(),
  ));
}
