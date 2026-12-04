import 'package:edifika_mobile/core/network/api_exception.dart';
import 'package:edifika_mobile/core/utils/load_status.dart';
import 'package:edifika_mobile/features/access/presentation/reservation_participants_cubit.dart';
import 'package:edifika_mobile/features/iot/domain/iot_models.dart';
import 'package:edifika_mobile/features/profile/domain/user_profile.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fakes.dart';

const _reservation = DoorReservation(
  id: 4,
  deviceId: 3,
  holderUserId: 3,
  startsAt: '2026-12-03T04:00:00Z',
  endsAt: '2026-12-03T05:00:00Z',
  status: 'ACTIVE',
);

const _users = [
  UserProfile(id: 2, fullName: 'Administrador Edifika', email: 'admin@edifika.com'),
  UserProfile(id: 3, fullName: 'Propietario Demo', email: 'propietario@edifika.com'),
  UserProfile(id: 4, fullName: 'Inquilino Demo', email: 'inquilino@edifika.com'),
];

void main() {
  late MockIotRepository iot;
  late MockProfileRepository profiles;

  setUp(() {
    iot = MockIotRepository();
    profiles = MockProfileRepository();
    when(() => iot.getReservation(4)).thenAnswer((_) async => _reservation);
    when(() => profiles.getUsers()).thenAnswer((_) async => _users);
  });

  test('lista solo los participantes vigentes y ofrece al resto, sin el titular', () async {
    when(() => iot.getAuthorizations(4)).thenAnswer((_) async => const [
          ReservationAuthorization(reservationId: 4, userId: 4, status: 'ACTIVE'),
          ReservationAuthorization(reservationId: 4, userId: 2, status: 'REVOKED'),
        ]);
    final cubit = ReservationParticipantsCubit(iot, profiles, 4);

    await cubit.load();

    expect(cubit.state.status, LoadStatus.ready);
    expect(cubit.state.participants.map((p) => p.userId), [4]);
    expect(cubit.state.candidates.map((u) => u.id), [2], reason: 'ni el titular (3) ni el participante (4)');
    expect(cubit.state.nameOf(3), 'Propietario Demo');
    expect(cubit.state.editable, isTrue);
  });

  test('agregar y quitar actualizan la lista blanca', () async {
    when(() => iot.getAuthorizations(4)).thenAnswer((_) async => const []);
    when(() => iot.addAuthorization(4, 4))
        .thenAnswer((_) async => const ReservationAuthorization(reservationId: 4, userId: 4, status: 'ACTIVE'));
    when(() => iot.removeAuthorization(4, 4)).thenAnswer((_) async {});
    final cubit = ReservationParticipantsCubit(iot, profiles, 4);
    await cubit.load();

    await cubit.add(4);
    expect(cubit.state.participants.map((p) => p.userId), [4]);
    expect(cubit.state.message, 'Inquilino Demo ya puede entrar con su tarjeta.');

    await cubit.remove(4);
    expect(cubit.state.participants, isEmpty);
    expect(cubit.state.busyUserId, isNull);
  });

  test('sin el IAM muestra los ids y el error del backend llega como mensaje', () async {
    when(() => profiles.getUsers()).thenAnswer((_) async => throw const ApiException(ApiErrorKind.unauthorized, 'Sin permiso'));
    when(() => iot.getAuthorizations(4)).thenAnswer((_) async => const []);
    when(() => iot.addAuthorization(4, 9))
        .thenAnswer((_) async => throw const ApiException(ApiErrorKind.badRequest, 'El usuario ya está autorizado'));
    final cubit = ReservationParticipantsCubit(iot, profiles, 4);
    await cubit.load();

    expect(cubit.state.nameOf(3), 'Usuario #3');
    await cubit.add(9);
    expect(cubit.state.message, 'El usuario ya está autorizado');
  });

  test('una reserva cancelada no se edita', () async {
    when(() => iot.getReservation(4)).thenAnswer((_) async => _reservation.copyWith(status: 'CANCELLED'));
    when(() => iot.getAuthorizations(4)).thenAnswer((_) async => const []);
    final cubit = ReservationParticipantsCubit(iot, profiles, 4);
    await cubit.load();

    expect(cubit.state.editable, isFalse);
  });
}
