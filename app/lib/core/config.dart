import 'package:flutter/foundation.dart' show kIsWeb;

class AppConfig {
  /// Set with --dart-define=API_BASE_URL=... (see docker-compose.yml). The web page published
  /// inside the server (publish-web.sh) has none: the API is where the page came from.
  static const _defined = String.fromEnvironment('API_BASE_URL');

  static final String apiBaseUrl = _defined.isNotEmpty
      ? _defined
      : kIsWeb
          ? Uri.base.origin
          : 'http://localhost:8180';
}
