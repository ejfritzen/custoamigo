class AppConfig {
  /// Set with --dart-define=API_BASE_URL=... (see docker-compose.yml).
  static const apiBaseUrl =
      String.fromEnvironment('API_BASE_URL', defaultValue: 'http://localhost:8080');
}
