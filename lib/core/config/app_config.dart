abstract final class AppConfig {
  /// Defaults to the local mock server (`dart run tool/mock_server.dart`).
  /// Override with `--dart-define=API_BASE_URL=https://...`
  static const apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8080',
  );

  static const requestTimeout = Duration(seconds: 15);
}
