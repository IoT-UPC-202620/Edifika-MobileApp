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

  /// Llave pública de Culqi (`pk_test_…` / `pk_live_…`) para tokenizar
  /// tarjetas desde el teléfono. Vacía = modo de prueba: se envía
  /// `sim_<número>` y el microservicio Payment debe correr con
  /// `PAYMENT_GATEWAY_PROVIDER=simulated`.
  ///
  /// `flutter run --dart-define=CULQI_PUBLIC_KEY=pk_test_xxx`
  static const String culqiPublicKey = String.fromEnvironment('CULQI_PUBLIC_KEY');

  static const String culqiTokensUrl = String.fromEnvironment(
    'CULQI_TOKENS_URL',
    defaultValue: 'https://secure.culqi.com/v2/tokens',
  );
}
