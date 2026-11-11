import 'package:edifika_mobile/core/theme/app_theme.dart';
import 'package:edifika_mobile/features/access/domain/my_access_models.dart';
import 'package:edifika_mobile/features/access/domain/my_access_repository.dart';
import 'package:edifika_mobile/features/access/presentation/my_access_screen.dart';
import 'package:edifika_mobile/features/auth/presentation/session_cubit.dart';
import 'package:edifika_mobile/features/iot/domain/iot_models.dart';
import 'package:edifika_mobile/features/residential/domain/residential_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fakes.dart';

class _MockMyAccessRepository extends Mock implements MyAccessRepository {}

void main() {
  setUpAll(() => initializeDateFormatting('es'));

  testWidgets('muestra puertas, tarjetas y accesos denegados con su motivo', (tester) async {
    final residential = MockResidentialRepository();
    when(() => residential.getBuilding(1)).thenAnswer((_) async => building);
    when(() => residential.getActiveUserUnit(buildingId: 1, userId: 2))
        .thenAnswer((_) async => const UserUnit(id: 1, idUnit: 2, idUser: 2, status: 'ACTIVE'));
    when(() => residential.getUnit(2)).thenAnswer((_) async => unit);
    final session = SessionCubit(auth: MockAuthRepository(), residential: residential, sessionExpired: const Stream.empty());
    await session.signedIn(tenant);

    final access = _MockMyAccessRepository();
    when(() => access.getDoors()).thenAnswer((_) async => const [
          DoorSummary(deviceId: 3, deviceCode: 'door-lobby-01', name: 'Puerta principal', status: 'ACTIVE', canEnter: true),
        ]);
    when(() => access.getCredentials()).thenAnswer((_) async => const [
          AccessCredential(id: 4, rfidUid: '****A1B2', buildingId: 1, status: 'SUSPENDED', suspensionReason: 'Deuda vencida'),
        ]);
    when(() => access.getAttempts(limit: any(named: 'limit'))).thenAnswer((_) async => const [
          AccessAttempt(id: 9, deviceId: 3, result: 'DENIED', reason: 'DELINQUENT', occurredAt: '2026-11-10T10:00:00Z'),
        ]);

    await tester.pumpWidget(
      RepositoryProvider<MyAccessRepository>.value(
        value: access,
        child: BlocProvider.value(
          value: session,
          child: MaterialApp(theme: AppTheme.light(), home: const MyAccessScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Puerta principal'), findsWidgets);
    expect(find.text('Puedes entrar'), findsOneWidget);
    expect(find.text('Tarjeta ****A1B2'), findsOneWidget);
    expect(find.text('Suspendida'), findsOneWidget);
    expect(find.text('Denegado'), findsOneWidget);
    expect(find.textContaining('Acceso restringido por deuda'), findsOneWidget);
  });
}
