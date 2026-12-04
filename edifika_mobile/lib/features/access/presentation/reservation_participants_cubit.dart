import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/utils/load_status.dart';
import '../../iot/domain/iot_models.dart';
import '../../iot/domain/iot_repository.dart';
import '../../profile/domain/profile_repository.dart';
import '../../profile/domain/user_profile.dart';

part 'reservation_participants_cubit.freezed.dart';

@freezed
abstract class ReservationParticipantsState with _$ReservationParticipantsState {
  const ReservationParticipantsState._();

  const factory ReservationParticipantsState({
    @Default(LoadStatus.loading) LoadStatus status,
    String? error,
    DoorReservation? reservation,

    /// Participantes con autorización vigente (las revocadas no se muestran).
    @Default(<ReservationAuthorization>[]) List<ReservationAuthorization> participants,

    /// Usuarios del IAM por id, para mostrar nombres. Vacío si el IAM no responde.
    @Default(<int, UserProfile>{}) Map<int, UserProfile> users,

    /// Usuario que se está agregando o quitando.
    int? busyUserId,

    /// Resultado de la última acción, para un SnackBar.
    String? message,
  }) = _ReservationParticipantsState;

  /// Solo una reserva programada o activa admite cambios en su lista blanca.
  bool get editable => reservation != null && (reservation!.status == 'SCHEDULED' || reservation!.status == 'ACTIVE');

  /// Usuarios que se pueden agregar: ni el titular ni quienes ya participan.
  List<UserProfile> get candidates {
    final taken = {reservation?.holderUserId, for (final p in participants) p.userId};
    final list = users.values.where((u) => !taken.contains(u.id)).toList()
      ..sort((a, b) => a.fullName.toLowerCase().compareTo(b.fullName.toLowerCase()));
    return list;
  }

  String nameOf(int userId) => users[userId]?.fullName ?? 'Usuario #$userId';
}

/// Lista blanca de una reserva de puerta: mientras la sala está reservada solo
/// abren el titular y los participantes. La gestionan el titular y el admin.
class ReservationParticipantsCubit extends Cubit<ReservationParticipantsState> {
  ReservationParticipantsCubit(this._iot, this._profiles, this.reservationId)
      : super(const ReservationParticipantsState());

  final IotRepository _iot;
  final ProfileRepository _profiles;
  final int reservationId;

  Future<void> load({bool silent = false}) async {
    if (!silent || state.status != LoadStatus.ready) {
      emit(state.copyWith(status: LoadStatus.loading, error: null));
    }
    try {
      final reservation = _iot.getReservation(reservationId);
      final participants = _iot.getAuthorizations(reservationId);
      final users = _loadUsers();
      await Future.wait([reservation, participants, users]);
      if (isClosed) return;
      emit(state.copyWith(
        status: LoadStatus.ready,
        reservation: await reservation,
        participants: _active(await participants),
        users: await users ?? state.users,
        error: null,
      ));
    } on ApiException catch (error) {
      if (isClosed) return;
      if (state.status == LoadStatus.ready) {
        emit(state.copyWith(message: error.message));
      } else {
        emit(state.copyWith(status: LoadStatus.failure, error: error.message));
      }
    }
  }

  /// Los nombres solo enriquecen la lista: si el IAM falla se muestra el id.
  Future<Map<int, UserProfile>?> _loadUsers() async {
    try {
      final users = await _profiles.getUsers();
      return {for (final u in users) u.id: u};
    } on ApiException {
      return null;
    }
  }

  static List<ReservationAuthorization> _active(List<ReservationAuthorization> all) =>
      all.where((a) => a.status == 'ACTIVE').toList();

  Future<void> add(int userId) async {
    if (state.busyUserId != null) return;
    emit(state.copyWith(busyUserId: userId, message: null));
    try {
      final added = await _iot.addAuthorization(reservationId, userId);
      if (isClosed) return;
      emit(state.copyWith(
        busyUserId: null,
        participants: [...state.participants.where((p) => p.userId != userId), added],
        message: '${state.nameOf(userId)} ya puede entrar con su tarjeta.',
      ));
    } on ApiException catch (error) {
      if (isClosed) return;
      emit(state.copyWith(busyUserId: null, message: error.message));
    }
  }

  Future<void> remove(int userId) async {
    if (state.busyUserId != null) return;
    emit(state.copyWith(busyUserId: userId, message: null));
    try {
      await _iot.removeAuthorization(reservationId, userId);
      if (isClosed) return;
      emit(state.copyWith(
        busyUserId: null,
        participants: state.participants.where((p) => p.userId != userId).toList(),
        message: '${state.nameOf(userId)} ya no puede entrar a la sala.',
      ));
    } on ApiException catch (error) {
      if (isClosed) return;
      emit(state.copyWith(busyUserId: null, message: error.message));
    }
  }
}
