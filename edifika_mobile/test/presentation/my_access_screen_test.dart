import 'package:edifika_mobile/core/network/api_exception.dart';
import 'package:edifika_mobile/core/theme/app_theme.dart';
import 'package:edifika_mobile/features/access/data/access_repository.dart';
import 'package:edifika_mobile/features/access/domain/access_models.dart';
import 'package:edifika_mobile/features/access/presentation/my_access_screen.dart';
import 'package:edifika_mobile/features/auth/presentation/session_cubit.dart';
import 'package:edifika_mobile/features/iot/domain/iot_models.dart';
import 'package:edifika_mobile/features/iot/domain/iot_repository.dart';
import 'package:edifika_mobile/features/residential/domain/my_residence.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fakes.dart';

class _MockAccessRepository extends Mock implements AccessRepository {}

const _lobby = AccessDoor(
  deviceId: 2,
  deviceCode: 'esp32-32516c',
  name: 'Puerta gimnasio',
  location: 'Piso 2',
  status: 'ACTIVE',
  canEnter: true,
  canReserve: true,
);

const _freeRoom = AccessDoor(
  deviceId: 3,
  deviceCode: 'esp32-32516c-r',
  name: 'Sala recreativa',
  location: 'Piso 2',
  status: 'ACTIVE',
  canEnter: true,
  accessMode: 'FREE_ACCESS',
  canReserve: true,
);

const _myRoom = AccessDoor(
  deviceId: 3,
  deviceCode: 'esp32-32516c-r',
  name: 'Sala recreativa',
  location: 'Piso 2',
  status: 'ACTIVE',
  canEnter: true,
  accessMode: 'RESERVED',
  currentReservation:
      DoorReservationSummary(id: 5, startsAt: '2026-12-04T01:52:53Z', endsAt: '2026-12-04T02:52:53Z', mine: true),
  ledColor: '#00FF00',
  canReserve: true,
  canChangeLed: true,
);

void main() {
  setUpAll(() => initializeDateFormatting('es'));

  late _MockAccessRepository access;
  late MockIotRepository iot;

  setUp(() {
    access = _MockAccessRepository();
    iot = MockIotRepository();
    when(() => access.myCredentials()).thenAnswer((_) async => []);
    when(() => access.myAttempts(limit: any(named: 'limit'))).thenAnswer((_) async => []);
    when(() => access.myReservations()).thenAnswer((_) async => []);
  });

  Future<void> pump(WidgetTester tester) async {
    final residential = MockResidentialRepository();
    when(() => residential.getBuilding(1)).thenAnswer((_) async => building);
    when(() => residential.getMyResidence()).thenAnswer((_) async => const MyResidence(
          buildingId: 1,
          buildingName: 'Edificio Los Olivos',
          unitId: 2,
          unitNumber: 102,
          relationType: 'OWNER',
        ));
    when(() => residential.getUnit(2)).thenAnswer((_) async => unit);
    final session = SessionCubit(auth: MockAuthRepository(), residential: residential, sessionExpired: const Stream.empty());
    await session.signedIn(tenant);

    await tester.pumpWidget(
      MultiRepositoryProvider(
        providers: [
          RepositoryProvider<AccessRepository>.value(value: access),
          RepositoryProvider<IotRepository>.value(value: iot),
        ],
        child: BlocProvider.value(
          value: session,
          child: MaterialApp(theme: AppTheme.light(), home: const MyAccessScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('solo la sala libre ofrece "Reservar sala", y reservar la pide al backend', (tester) async {
    when(() => access.myDoors()).thenAnswer((_) async => [_lobby, _freeRoom]);
    when(() => iot.createReservation(3, startsAt: any(named: 'startsAt'), endsAt: any(named: 'endsAt'))).thenAnswer(
      (_) async => const DoorReservation(
        id: 5,
        deviceId: 3,
        holderUserId: 2,
        startsAt: '2026-12-04T01:52:53Z',
        endsAt: '2026-12-04T02:52:53Z',
        status: 'ACTIVE',
      ),
    );

    await pump(tester);
    expect(find.text('Reservar sala'), findsOneWidget, reason: 'la entrada principal no es reservable');

    await tester.tap(find.text('Reservar sala'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1 hora'));
    await tester.pumpAndSettle();

    final captured = verify(
      () => iot.createReservation(3, startsAt: captureAny(named: 'startsAt'), endsAt: captureAny(named: 'endsAt')),
    ).captured;
    expect((captured[1] as DateTime).difference(captured[0] as DateTime), const Duration(hours: 1));
    expect(find.text('Sala recreativa reservada (#5).'), findsOneWidget);
  });

  testWidgets('con la reserva propia muestra la luz, los participantes y la lista de reservas', (tester) async {
    when(() => access.myDoors()).thenAnswer((_) async => [_myRoom]);
    when(() => access.myReservations()).thenAnswer((_) async => const [
          DoorReservation(
            id: 5,
            deviceId: 3,
            holderUserId: 2,
            startsAt: '2026-12-04T01:52:53Z',
            endsAt: '2026-12-04T02:52:53Z',
            status: 'ACTIVE',
            authorizedUserIds: [4],
          ),
          DoorReservation(
            id: 4,
            deviceId: 3,
            holderUserId: 2,
            startsAt: '2026-12-01T01:00:00Z',
            endsAt: '2026-12-01T02:00:00Z',
            status: 'ENDED',
          ),
        ]);
    when(() => iot.setLedColor(3, '#FF0000')).thenAnswer(
      (_) async => const DeviceCommand(commandId: 'c1', deviceId: 3, type: 'rgb', status: 'PENDING'),
    );

    await pump(tester);
    expect(find.text('Reservar sala'), findsNothing);
    expect(find.text('Luz de la sala'), findsOneWidget);
    expect(find.text('Participantes'), findsOneWidget);
    expect(find.text('Mis reservas de sala'), findsOneWidget);
    expect(find.text('1 participante'), findsOneWidget, reason: 'las reservas terminadas no se listan');

    await tester.tap(find.bySemanticsLabel('Color #FF0000'));
    await tester.pumpAndSettle();
    verify(() => iot.setLedColor(3, '#FF0000')).called(1);
  });

  testWidgets('si /access/me/reservations falla, la pantalla carga igual', (tester) async {
    when(() => access.myDoors()).thenAnswer((_) async => [_freeRoom]);
    when(() => access.myReservations()).thenThrow(const ApiException(ApiErrorKind.server, 'El servidor tuvo un problema'));

    await pump(tester);
    expect(find.text('Sala recreativa'), findsOneWidget);
    expect(find.text('Mis reservas de sala'), findsNothing);
  });

  testWidgets('muestra si puedes entrar, el modo de la puerta y por qué una tarjeta está suspendida', (tester) async {
    when(() => access.myDoors()).thenAnswer((_) async => [
          _lobby,
          const AccessDoor(
            deviceId: 3,
            deviceCode: 'esp32-32516c-r',
            name: 'Sala recreativa',
            location: 'Piso 2',
            status: 'ACTIVE',
            canEnter: false,
            accessMode: 'RESERVED',
          ),
        ]);
    when(() => access.myCredentials()).thenAnswer((_) async => const [
          MyCredential(id: 4, rfidUid: '****A1B2', status: 'SUSPENDED', suspensionReason: 'Deuda vencida'),
        ]);

    await pump(tester);
    expect(find.text('Puedes entrar'), findsOneWidget);
    expect(find.text('Sin acceso ahora'), findsOneWidget);
    expect(find.text('Deuda vencida'), findsOneWidget);
  });
}
