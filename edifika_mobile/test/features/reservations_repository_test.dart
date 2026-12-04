import 'package:dio/dio.dart';
import 'package:edifika_mobile/core/network/api_client.dart';
import 'package:edifika_mobile/features/reservations/data/reservations_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_http_adapter.dart';
import '../helpers/memory_session_storage.dart';

/// Contrato del microservicio Reservation.
void main() {
  late FakeHttpAdapter adapter;
  late Dio dio;

  setUp(() {
    adapter = FakeHttpAdapter({});
    dio = createApiClient(session: MemorySessionStorage(), onUnauthorized: () {}, baseUrl: 'http://test/api/v1')
      ..httpClientAdapter = adapter;
  });

  test('las reservas del residente se piden con ?residentId=', () async {
    adapter.routes['GET /api/v1/reservations'] = const FakeRoute(200, [
      {'id': 1, 'residentId': 2, 'commonAreaId': 1, 'reservationDate': '2026-10-16', 'timeSlot': 9, 'status': 'ACTIVE', 'qrCodeAccess': 'qr', 'penaltyApplied': false},
    ]);

    final list = await ReservationsRepositoryImpl(dio).getReservations(residentId: 2);

    expect(list.single.residentId, 2);
    expect(adapter.requests.single.uri.queryParameters, {'residentId': '2'});
  });

  test('sin residentId no envía filtro', () async {
    adapter.routes['GET /api/v1/reservations'] = const FakeRoute(200, []);

    await ReservationsRepositoryImpl(dio).getReservations();

    expect(adapter.requests.single.uri.queryParameters, isEmpty);
  });

  test('disponibilidad: el mapa JSON {"hora": cupos} se convierte a enteros', () async {
    adapter.routes['GET /api/v1/reservations/availability'] = const FakeRoute(200, {'9': 1, '10': 0, '11': 4});

    final slots = await ReservationsRepositoryImpl(dio).getAvailability(commonAreaId: 1, date: '2026-10-16');

    expect(slots, {9: 1, 10: 0, 11: 4});
    expect(adapter.requests.single.uri.queryParameters, {'commonAreaId': '1', 'date': '2026-10-16'});
  });
}
