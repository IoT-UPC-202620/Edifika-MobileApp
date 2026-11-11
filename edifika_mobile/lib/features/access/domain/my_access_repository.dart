import '../../iot/domain/iot_models.dart';
import 'my_access_models.dart';

/// Vistas del residente en IoT Access Management (`/access/me/*`). El
/// usuario sale del JWT. La fake API no las tiene (404).
abstract class MyAccessRepository {
  Future<List<DoorSummary>> getDoors();

  /// Mis tarjetas RFID (UID enmascarado).
  Future<List<AccessCredential>> getCredentials();

  /// Últimos intentos de acceso, del más reciente al más antiguo (máx. 50).
  Future<List<AccessAttempt>> getAttempts({int limit = 20});
}
