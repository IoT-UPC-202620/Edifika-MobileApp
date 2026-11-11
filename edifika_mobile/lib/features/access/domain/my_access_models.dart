import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_access_models.freezed.dart';
part 'my_access_models.g.dart';

/// `CurrentReservationSummaryResource`: reserva vigente de una puerta.
@freezed
abstract class DoorReservationSummary with _$DoorReservationSummary {
  const factory DoorReservationSummary({
    required int id,
    required String startsAt,
    required String endsAt,
    @Default(false) bool mine,
  }) = _DoorReservationSummary;

  factory DoorReservationSummary.fromJson(Map<String, dynamic> json) => _$DoorReservationSummaryFromJson(json);
}

/// `DoorSummaryResource` (`GET /access/me/doors`): una puerta del edificio
/// vista por el residente autenticado.
@freezed
abstract class DoorSummary with _$DoorSummary {
  const factory DoorSummary({
    required int deviceId,
    required String deviceCode,
    required String name,
    @Default('') String location,
    int? buildingId,
    required String status,
    @Default('FREE_ACCESS') String accessMode,
    DoorReservationSummary? currentReservation,
    String? ledColor,
    @Default(false) bool canEnter,
    @Default(false) bool canReserve,
    @Default(false) bool canChangeLed,
  }) = _DoorSummary;

  factory DoorSummary.fromJson(Map<String, dynamic> json) => _$DoorSummaryFromJson(json);
}

/// `AccessAttemptResource` (`GET /access/me/attempts`).
@freezed
abstract class AccessAttempt with _$AccessAttempt {
  const AccessAttempt._();

  const factory AccessAttempt({
    required int id,
    int? deviceId,
    @Default('') String deviceCode,
    int? userId,
    int? credentialId,
    @Default('') String rfidUidMasked,
    @Default('') String accessMode,
    required String result,
    @Default('') String reason,
    required String occurredAt,
    String? receivedAt,
  }) = _AccessAttempt;

  factory AccessAttempt.fromJson(Map<String, dynamic> json) => _$AccessAttemptFromJson(json);

  bool get granted => result.toUpperCase() == 'GRANTED';
}
