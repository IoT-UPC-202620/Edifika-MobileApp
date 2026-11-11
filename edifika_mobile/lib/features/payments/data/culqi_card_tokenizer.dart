import 'package:dio/dio.dart';

import '../../../core/config/app_config.dart';
import '../../../core/network/api_exception.dart';
import '../domain/card_payment.dart';

/// Tokeniza con la API de Culqi (`POST /v2/tokens` con la llave pública).
///
/// Usa un cliente HTTP propio: el token de sesión de Edifika nunca se envía a
/// Culqi, y los datos de la tarjeta nunca pasan por el backend de Edifika.
class CulqiCardTokenizer implements CardTokenizer {
  CulqiCardTokenizer({
    String publicKey = AppConfig.culqiPublicKey,
    String tokensUrl = AppConfig.culqiTokensUrl,
    Dio? dio,
  })  : _publicKey = publicKey,
        _tokensUrl = tokensUrl,
        _dio = dio ??
            Dio(BaseOptions(
              connectTimeout: AppConfig.connectTimeout,
              receiveTimeout: AppConfig.receiveTimeout,
              contentType: Headers.jsonContentType,
            ));

  final String _publicKey;
  final String _tokensUrl;
  final Dio _dio;

  @override
  bool get isSimulated => _publicKey.isEmpty;

  @override
  Future<String> tokenize(CardData card) async {
    // Modo de prueba: el gateway simulado del microservicio decide el
    // resultado por el número de tarjeta (4111… aprobada, 4000040000000008 sin fondos…).
    if (isSimulated) return 'sim_${card.number}';

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        _tokensUrl,
        options: Options(headers: {'Authorization': 'Bearer $_publicKey'}),
        data: {
          'card_number': card.number,
          'cvv': card.cvv,
          'expiration_month': card.expirationMonth.toString().padLeft(2, '0'),
          'expiration_year': card.expirationYear.toString(),
          'email': card.email,
        },
      );
      final id = response.data?['id'];
      if (id is String && id.isNotEmpty) return id;
      throw const ApiException(ApiErrorKind.unknown, 'No se pudo validar la tarjeta.');
    } on DioException catch (error) {
      final body = error.response?.data;
      final message = body is Map ? body['user_message'] : null;
      if (message is String && message.isNotEmpty) {
        throw ApiException(ApiErrorKind.badRequest, message, statusCode: error.response?.statusCode);
      }
      throw ApiException.fromDio(error);
    }
  }
}
