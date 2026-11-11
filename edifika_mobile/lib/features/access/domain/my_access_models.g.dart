// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_access_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DoorReservationSummary _$DoorReservationSummaryFromJson(
  Map<String, dynamic> json,
) => _DoorReservationSummary(
  id: (json['id'] as num).toInt(),
  startsAt: json['startsAt'] as String,
  endsAt: json['endsAt'] as String,
  mine: json['mine'] as bool? ?? false,
);

Map<String, dynamic> _$DoorReservationSummaryToJson(
  _DoorReservationSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'startsAt': instance.startsAt,
  'endsAt': instance.endsAt,
  'mine': instance.mine,
};

_DoorSummary _$DoorSummaryFromJson(Map<String, dynamic> json) => _DoorSummary(
  deviceId: (json['deviceId'] as num).toInt(),
  deviceCode: json['deviceCode'] as String,
  name: json['name'] as String,
  location: json['location'] as String? ?? '',
  buildingId: (json['buildingId'] as num?)?.toInt(),
  status: json['status'] as String,
  accessMode: json['accessMode'] as String? ?? 'FREE_ACCESS',
  currentReservation: json['currentReservation'] == null
      ? null
      : DoorReservationSummary.fromJson(
          json['currentReservation'] as Map<String, dynamic>,
        ),
  ledColor: json['ledColor'] as String?,
  canEnter: json['canEnter'] as bool? ?? false,
  canReserve: json['canReserve'] as bool? ?? false,
  canChangeLed: json['canChangeLed'] as bool? ?? false,
);

Map<String, dynamic> _$DoorSummaryToJson(_DoorSummary instance) =>
    <String, dynamic>{
      'deviceId': instance.deviceId,
      'deviceCode': instance.deviceCode,
      'name': instance.name,
      'location': instance.location,
      'buildingId': instance.buildingId,
      'status': instance.status,
      'accessMode': instance.accessMode,
      'currentReservation': instance.currentReservation,
      'ledColor': instance.ledColor,
      'canEnter': instance.canEnter,
      'canReserve': instance.canReserve,
      'canChangeLed': instance.canChangeLed,
    };

_AccessAttempt _$AccessAttemptFromJson(Map<String, dynamic> json) =>
    _AccessAttempt(
      id: (json['id'] as num).toInt(),
      deviceId: (json['deviceId'] as num?)?.toInt(),
      deviceCode: json['deviceCode'] as String? ?? '',
      userId: (json['userId'] as num?)?.toInt(),
      credentialId: (json['credentialId'] as num?)?.toInt(),
      rfidUidMasked: json['rfidUidMasked'] as String? ?? '',
      accessMode: json['accessMode'] as String? ?? '',
      result: json['result'] as String,
      reason: json['reason'] as String? ?? '',
      occurredAt: json['occurredAt'] as String,
      receivedAt: json['receivedAt'] as String?,
    );

Map<String, dynamic> _$AccessAttemptToJson(_AccessAttempt instance) =>
    <String, dynamic>{
      'id': instance.id,
      'deviceId': instance.deviceId,
      'deviceCode': instance.deviceCode,
      'userId': instance.userId,
      'credentialId': instance.credentialId,
      'rfidUidMasked': instance.rfidUidMasked,
      'accessMode': instance.accessMode,
      'result': instance.result,
      'reason': instance.reason,
      'occurredAt': instance.occurredAt,
      'receivedAt': instance.receivedAt,
    };
