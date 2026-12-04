/// `POST /device-tokens` del microservicio Notification (idempotente: el
/// servicio conserva un token por usuario).
abstract class DeviceTokensRepository {
  Future<void> register({required int userId, required String token});
}
