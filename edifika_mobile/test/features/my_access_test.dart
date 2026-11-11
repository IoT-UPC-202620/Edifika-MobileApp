import 'package:dio/dio.dart';
import 'package:edifika_mobile/core/network/api_client.dart';
import 'package:edifika_mobile/core/network/api_exception.dart';
import 'package:edifika_mobile/core/utils/load_status.dart';
import 'package:edifika_mobile/features/access/data/my_access_repository_impl.dart';
import 'package:edifika_mobile/features/access/domain/my_access_repository.dart';
import 'package:edifika_mobile/features/access/presentation/my_access_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fake_http_adapter.dart';
import '../helpers/memory_session_storage.dart';

class _MockMyAccessRepository extends Mock implements MyAccessRepository {}

const _door = {
  'deviceId': 3,
  'deviceCode': 'door-lobby-01',
  'name': 'Puerta principal',
  'location': 'Lobby',
  'buildingId': 1,
  'status': 'ACTIVE',
  'accessMode': 'RESERVED',
  'currentReservation': {'id': 7, 'startsAt': '2026-11-10T15:00:00Z', 'endsAt': '2026-11-10T16:00:00Z', 'mine': true},
  'ledColor': 'GREEN',
  'canEnter': true,
  'canReserve': false,
  'canChangeLed': true,
};

const _credential = {
  'id': 4,
  'rfidUid': '****A1B2',
  'buildingId': 1,
  'userId': 2,
  'holderName': 'Residente Demo',
  'status': 'ACTIVE',
  'suspensionReason': null,
  'validFrom': null,
  'validUntil': null,
  'origin': 'ENROLLMENT',
  'createdAt': '2026-10-01T10:00:00Z',
  'updatedAt': '2026-10-01T10:00:00Z',
};

Map<String, Object?> _attempt(int id, String at, {String result = 'GRANTED', String reason = 'GRANTED'}) => {
      'id': id,
      'deviceId': 3,
      'deviceCode': 'door-lobby-01',
      'userId': 2,
      'credentialId': null,
      'rfidUidMasked': '****A1B2',
      'accessMode': 'RESERVED',
      'result': result,
      'reason': reason,
      'occurredAt': at,
      'receivedAt': at,
    };

void main() {
  group('MyAccessRepositoryImpl', () {
    late FakeHttpAdapter adapter;
    late Dio dio;

    setUp(() {
      adapter = FakeHttpAdapter({});
      dio = createApiClient(session: MemorySessionStorage(), onUnauthorized: () {}, baseUrl: 'http://test/api/v1')
        ..httpClientAdapter = adapter;
    });

    test('puertas, tarjetas e intentos de /access/me', () async {
      adapter.routes['GET /api/v1/access/me/doors'] = const FakeRoute(200, [_door]);
      adapter.routes['GET /api/v1/access/me/credentials'] = const FakeRoute(200, [_credential]);
      adapter.routes['GET /api/v1/access/me/attempts'] = FakeRoute(200, [
        _attempt(1, '2026-11-09T10:00:00Z'),
        _attempt(2, '2026-11-10T10:00:00Z', result: 'DENIED', reason: 'DELINQUENT'),
      ]);
      final repository = MyAccessRepositoryImpl(dio);

      final doors = await repository.getDoors();
      final credentials = await repository.getCredentials();
      final attempts = await repository.getAttempts();

      expect(doors.single.canEnter, isTrue);
      expect(doors.single.currentReservation?.mine, isTrue);
      expect(credentials.single.rfidUid, '****A1B2');
      expect(attempts.map((a) => a.id), [2, 1], reason: 'más reciente primero');
      expect(attempts.first.granted, isFalse);
      expect(adapter.requests.last.uri.queryParameters, {'limit': '20'});
    });
  });

  group('MyAccessCubit', () {
    test('sin /access/me (fake API) muestra pendiente de integración', () async {
      final repository = _MockMyAccessRepository();
      const notFound = ApiException(ApiErrorKind.notFound, 'No se encontró el recurso solicitado.', statusCode: 404);
      when(() => repository.getDoors()).thenAnswer((_) async => throw notFound);
      when(() => repository.getCredentials()).thenAnswer((_) async => throw notFound);
      when(() => repository.getAttempts(limit: any(named: 'limit'))).thenAnswer((_) async => throw notFound);

      final cubit = MyAccessCubit(repository);
      await cubit.load();

      expect(cubit.state.status, LoadStatus.ready);
      expect(cubit.state.unavailable, isTrue);
    });

    test('error de red queda en failure', () async {
      final repository = _MockMyAccessRepository();
      when(() => repository.getDoors()).thenAnswer((_) async => throw const ApiException(ApiErrorKind.network, 'Sin conexión'));
      when(() => repository.getCredentials()).thenAnswer((_) async => []);
      when(() => repository.getAttempts(limit: any(named: 'limit'))).thenAnswer((_) async => []);

      final cubit = MyAccessCubit(repository);
      await cubit.load();

      expect(cubit.state.status, LoadStatus.failure);
      expect(cubit.state.error, 'Sin conexión');
    });
  });
}
