import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/utils/load_status.dart';
import '../../iot/domain/iot_models.dart';
import '../domain/my_access_models.dart';
import '../domain/my_access_repository.dart';

part 'my_access_cubit.freezed.dart';

@freezed
abstract class MyAccessState with _$MyAccessState {
  const factory MyAccessState({
    @Default(LoadStatus.loading) LoadStatus status,
    String? error,
    @Default(<DoorSummary>[]) List<DoorSummary> doors,
    @Default(<AccessCredential>[]) List<AccessCredential> credentials,
    @Default(<AccessAttempt>[]) List<AccessAttempt> attempts,

    /// La API no expone `/access/me` (fake API).
    @Default(false) bool unavailable,
  }) = _MyAccessState;
}

/// Mis accesos: puertas, tarjetas RFID e historial del residente.
class MyAccessCubit extends Cubit<MyAccessState> {
  MyAccessCubit(this._repository) : super(const MyAccessState());

  final MyAccessRepository _repository;

  Future<void> load({bool silent = false}) async {
    if (!silent || state.status != LoadStatus.ready) {
      emit(state.copyWith(status: LoadStatus.loading, error: null));
    }
    try {
      final doors = _repository.getDoors();
      final credentials = _repository.getCredentials();
      final attempts = _repository.getAttempts();
      await Future.wait([doors, credentials, attempts]);
      emit(MyAccessState(
        status: LoadStatus.ready,
        doors: await doors,
        credentials: await credentials,
        attempts: await attempts,
      ));
    } on ApiException catch (error) {
      if (error.kind == ApiErrorKind.notFound) {
        emit(const MyAccessState(status: LoadStatus.ready, unavailable: true));
      } else {
        emit(state.copyWith(status: LoadStatus.failure, error: error.message));
      }
    }
  }
}
