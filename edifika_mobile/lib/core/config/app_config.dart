/// Configuración de entorno de la app.
///
/// Único punto de configuración de la URL base, equivalente a
/// `environment.serverBaseUrl` del frontend web. Se cambia sin tocar código:
///
/// `flutter run --dart-define=API_BASE_URL=https://api-gateway.ejemplo/api/v1`
///
/// Por defecto apunta a la fake API (json-server del repo web) corriendo en la
/// PC. Desde el emulador de Android, `10.0.2.2` es el `localhost` de la PC.
class AppConfig {
  const AppConfig._();

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:3000/api/v1',
  );

  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration receiveTimeout = Duration(seconds: 15);

  /// Proyecto de Firebase para notificaciones push (FCM). Son los valores de
  /// la app Android registrada en la consola de Firebase (los mismos de
  /// `google-services.json`). Si falta alguno, el push queda desactivado y la
  /// app sigue funcionando con la bandeja de notificaciones.
  ///
  /// `--dart-define=FIREBASE_API_KEY=… --dart-define=FIREBASE_APP_ID=…`
  /// `--dart-define=FIREBASE_MESSAGING_SENDER_ID=… --dart-define=FIREBASE_PROJECT_ID=…`
  static const String firebaseApiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const String firebaseAppId = String.fromEnvironment('FIREBASE_APP_ID');
  static const String firebaseMessagingSenderId = String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID');
  static const String firebaseProjectId = String.fromEnvironment('FIREBASE_PROJECT_ID');

  static bool get pushEnabled =>
      firebaseApiKey.isNotEmpty &&
      firebaseAppId.isNotEmpty &&
      firebaseMessagingSenderId.isNotEmpty &&
      firebaseProjectId.isNotEmpty;
}
