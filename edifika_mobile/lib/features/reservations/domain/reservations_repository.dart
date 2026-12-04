import 'reservation_models.dart';

abstract class ReservationsRepository {
  Future<List<CommonArea>> getCommonAreas();

  /// Reservas del residente (`GET /reservations?residentId=`). Sin
  /// [residentId] devuelve todas (vista de administración).
  Future<List<Reservation>> getReservations({int? residentId});

  /// Cupos libres por hora (`GET /reservations/availability`): `{hora: cupos}`.
  /// 0 = ocupado. Cuenta las reservas de todos los residentes.
  Future<Map<int, int>> getAvailability({required int commonAreaId, required String date});

  /// Lanza `ApiException` con `ApiErrorKind.conflict` si el horario ya está tomado.
  Future<Reservation> createReservation({
    required int residentId,
    required int commonAreaId,
    required String reservationDate,
    required int timeSlot,
    int numberOfGuests = 1,
  });

  Future<Reservation> cancelReservation(int reservationId);
}
