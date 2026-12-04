import 'announcement.dart';

/// Anuncios del edificio (microservicio Communications).
abstract class AnnouncementsRepository {
  /// Anuncios vigentes del edificio (sin los archivados).
  Future<List<Announcement>> getByBuilding(int buildingId);

  /// Lecturas confirmadas por el usuario (`GET /announcements/reads?userId=`). Si el
  /// Communications desplegado aún no expone esa ruta devuelve `[]`: el estado "leído"
  /// solo se conoce entonces tras confirmar en la sesión.
  Future<List<AnnouncementRead>> getReadsByUser(int userId);

  /// `POST /announcements/{id}/read` con `{userId}`. Si ya estaba leído el backend responde error.
  Future<void> confirmRead({required int announcementId, required int userId});
}
