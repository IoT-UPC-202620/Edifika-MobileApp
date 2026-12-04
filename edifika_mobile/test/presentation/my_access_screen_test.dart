import 'package:edifika_mobile/core/theme/app_theme.dart';
import 'package:edifika_mobile/features/access/data/access_repository.dart';
import 'package:edifika_mobile/features/access/domain/access_models.dart';
import 'package:edifika_mobile/features/access/presentation/my_access_screen.dart';
import 'package:edifika_mobile/features/auth/presentation/session_cubit.dart';
import 'package:edifika_mobile/features/residential/domain/my_residence.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fakes.dart';

class _MockAccessRepository extends Mock implements AccessRepository {}

void main() {
  setUpAll(() => initializeDateFormatting('es'));

  testWidgets('muestra si puedes entrar, el modo de la puerta y por qué una tarjeta está suspendida', (tester) async {
    final access = _MockAccessRepository();
    when(() => access.myDoors()).thenAnswer((_) async => const [
          AccessDoor(
            deviceId: 2,
            deviceCode: 'esp32-32516c',
            name: 'Puerta gimnasio',
            location: 'Piso 2',
            status: 'ACTIVE',
            canEnter: true,
            accessMode: 'FREE_ACCESS',
          ),
          AccessDoor(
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
    when(() => access.myAttempts(limit: any(named: 'limit'))).thenAnswer((_) async => const []);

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
      RepositoryProvider<AccessRepository>.value(
        value: access,
        child: BlocProvider.value(
          value: session,
          child: MaterialApp(theme: AppTheme.light(), home: const MyAccessScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Puedes entrar'), findsOneWidget);
    expect(find.text('Sin acceso ahora'), findsOneWidget);
    expect(find.text('Acceso libre'), findsOneWidget);
    expect(find.text('Deuda vencida'), findsOneWidget);
  });
}
