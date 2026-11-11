import 'announcement.dart';

/// Microservicio Communications. La fake API no tiene anuncios: ahí las
/// llamadas terminan en `ApiException` (404) y la pantalla lo indica.
abstract class AnnouncementsRepository {
  /// Anuncios vigentes del edificio (sin los archivados).
  Future<List<Announcement>> getByBuilding(int buildingId);

  Future<List<AnnouncementRead>> getReadsByUser(int userId);

  Future<AnnouncementRead> confirmRead({required int announcementId, required int userId});
}
