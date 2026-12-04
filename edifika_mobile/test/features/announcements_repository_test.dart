import 'package:dio/dio.dart';
import 'package:edifika_mobile/core/network/api_client.dart';
import 'package:edifika_mobile/features/announcements/data/announcements_repository_impl.dart';
import 'package:edifika_mobile/features/announcements/domain/announcement.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fake_http_adapter.dart';
import '../helpers/memory_session_storage.dart';

/// Contrato del microservicio Communications.
void main() {
  late FakeHttpAdapter adapter;
  late Dio dio;

  setUp(() {
    adapter = FakeHttpAdapter({});
    dio = createApiClient(session: MemorySessionStorage(), onUnauthorized: () {}, baseUrl: 'http://test/api/v1')
      ..httpClientAdapter = adapter;
  });

  Map<String, Object?> announcement(int id, {String status = 'ACTIVE'}) => {
        'id': id,
        'buildingId': 1,
        'createdByUserId': 1,
        'title': 'Corte de agua $id',
        'description': 'Mantenimiento',
        'message': 'El jueves no habrá agua de 9 a 12.',
        'priority': 'HIGH',
        'status': status,
        'createdAt': '2026-11-01T14:00:00.000+00:00',
      };

  test('anuncios del edificio sin los archivados', () async {
    adapter.routes['GET /api/v1/announcements'] =
        FakeRoute(200, [announcement(1), announcement(2, status: 'ARCHIVED'), announcement(3)]);

    final list = await AnnouncementsRepositoryImpl(dio).getByBuilding(1);

    expect(list.map((a) => a.id), [1, 3]);
    expect(list.first.buildingId, 1);
    expect(list.first.createdAt, '2026-11-01T14:00:00.000+00:00');
    expect(adapter.requests.single.uri.queryParameters, {'buildingId': '1'});
  });

  test('también acepta el modelo snake_case del web', () {
    final a = Announcement.fromJson({'id_announcement': 4, 'id_building': 1, 'title': 'Hola', 'created_at': '2026-11-02'});

    expect(a.id, 4);
    expect(a.buildingId, 1);
    expect(a.createdAt, '2026-11-02');
  });

  test('lecturas del usuario vía GET /announcements/reads?userId=', () async {
    adapter.routes['GET /api/v1/announcements/reads'] = const FakeRoute(200, [
      {'id': 10, 'announcementId': 1, 'userId': 2, 'readAt': '2026-11-02T10:00:00.000+00:00'},
    ]);

    final reads = await AnnouncementsRepositoryImpl(dio).getReadsByUser(2);

    expect(reads.single.announcementId, 1);
    expect(adapter.requests.single.uri.queryParameters, {'userId': '2'});
  });

  test('confirmar lectura usa POST /announcements/:id/read con { userId }', () async {
    adapter.routes['POST /api/v1/announcements/3/read'] =
        const FakeRoute(200, {'id': 11, 'announcementId': 3, 'userId': 2, 'readAt': '2026-11-02T10:00:00.000+00:00'});

    await AnnouncementsRepositoryImpl(dio).confirmRead(announcementId: 3, userId: 2);

    expect(adapter.requests.single.data, {'userId': 2});
  });

  test('sin la ruta de lecturas (Communications sin reads-api) devuelve [] en vez de fallar', () async {
    adapter.routes['GET /api/v1/announcements/reads'] = const FakeRoute(404, {'message': 'Not Found'});

    expect(await AnnouncementsRepositoryImpl(dio).getReadsByUser(2), isEmpty);
  });
}
