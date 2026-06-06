/// Build-time configuration for the app.
///
/// Values are injected at compile time via `--dart-define` /
/// `--dart-define-from-file`. The real values live in a **gitignored**
/// `dart_defines.json` at the project root (copy it from the committed
/// `dart_defines.example.json`). Nothing secret is committed to source control.
///
/// Run/build with, e.g.:
///   flutter run --dart-define-from-file=dart_defines.json
class Env {
  const Env._();

  /// Base URL of the Atlas CRM backend API.
  ///
  /// The committed default is a harmless placeholder; the real URL is injected
  /// at build time.
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://your-backend.example.com/CRMapp',
  );

  /// API authentication token, sent as the `Authorization: Token <token>`
  /// header. Empty unless injected at build time.
  static const String apiToken = String.fromEnvironment('API_TOKEN');
}
