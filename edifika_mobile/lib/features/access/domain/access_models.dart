import '../../../core/widgets/status_chip.dart';

int _int(Object? v) => (v as num?)?.toInt() ?? 0;

/// Reserva vigente de una puerta, tal como la ve el residente.
class DoorReservationSummary {
  const DoorReservationSummary({required this.id, required this.startsAt, required this.endsAt, required this.mine});

  factory DoorReservationSummary.fromJson(Map<String, dynamic> json) => DoorReservationSummary(
        id: _int(json['id']),
        startsAt: json['startsAt'] as String? ?? '',
        endsAt: json['endsAt'] as String? ?? '',
        mine: json['mine'] as bool? ?? false,
      );

  final int id;
  final String startsAt;
  final String endsAt;

  /// La reserva es del usuario del token.
  final bool mine;
}

/// `GET /access/me/doors`: puertas a las que puede entrar el residente.
class AccessDoor {
  const AccessDoor({
    required this.deviceId,
    required this.deviceCode,
    required this.name,
    required this.location,
    required this.status,
    required this.canEnter,
    this.accessMode = '',
    this.currentReservation,
    this.ledColor,
    this.canReserve = false,
    this.canChangeLed = false,
  });

  factory AccessDoor.fromJson(Map<String, dynamic> json) {
    final reservation = json['currentReservation'];
    return AccessDoor(
      deviceId: _int(json['deviceId']),
      deviceCode: json['deviceCode'] as String? ?? '',
      name: json['name'] as String? ?? '',
      location: json['location'] as String? ?? '',
      status: json['status'] as String? ?? '',
      canEnter: json['canEnter'] as bool? ?? false,
      accessMode: json['accessMode'] as String? ?? '',
      currentReservation: reservation is Map<String, dynamic> ? DoorReservationSummary.fromJson(reservation) : null,
      ledColor: json['ledColor'] as String?,
      canReserve: json['canReserve'] as bool? ?? false,
      canChangeLed: json['canChangeLed'] as bool? ?? false,
    );
  }

  final int deviceId;
  final String deviceCode;
  final String name;
  final String location;
  final String status;
  final bool canEnter;

  /// `FREE_ACCESS`, `RESERVED`, ...
  final String accessMode;
  final DoorReservationSummary? currentReservation;
  final String? ledColor;
  final bool canReserve;
  final bool canChangeLed;

  /// El nodo de la sala recreativa: la misma placa que la entrada, con el sufijo `-r`.
  /// Solo esa puerta se reserva desde la app; reservar la entrada activaría la lista blanca en la principal.
  bool get isRoom => deviceCode.endsWith('-r');

  bool get reservedByMe => currentReservation?.mine ?? false;
}

/// `GET /access/me/credentials`: tarjetas RFID del residente.
class MyCredential {
  const MyCredential({
    required this.id,
    required this.rfidUid,
    required this.status,
    this.suspensionReason,
    this.validUntil,
  });

  factory MyCredential.fromJson(Map<String, dynamic> json) => MyCredential(
        id: _int(json['id']),
        rfidUid: json['rfidUid'] as String? ?? '',
        status: json['status'] as String? ?? '',
        suspensionReason: json['suspensionReason'] as String?,
        validUntil: json['validUntil'] as String?,
      );

  final int id;
  final String rfidUid;
  final String status;
  final String? suspensionReason;
  final String? validUntil;
}

/// `GET /access/me/attempts` y `GET /access/attempts`: intentos de acceso.
class AccessAttempt {
  const AccessAttempt({
    required this.id,
    required this.deviceCode,
    required this.result,
    required this.reason,
    required this.occurredAt,
    this.rfidUidMasked,
    this.userId,
  });

  factory AccessAttempt.fromJson(Map<String, dynamic> json) => AccessAttempt(
        id: _int(json['id']),
        deviceCode: json['deviceCode'] as String? ?? '',
        result: json['result'] as String? ?? '',
        reason: json['reason'] as String? ?? '',
        occurredAt: json['occurredAt'] as String? ?? '',
        rfidUidMasked: json['rfidUidMasked'] as String?,
        userId: (json['userId'] as num?)?.toInt(),
      );

  final int id;
  final String deviceCode;
  final String result;
  final String reason;
  final String occurredAt;
  final String? rfidUidMasked;
  final int? userId;

  bool get granted => result.toUpperCase() == 'GRANTED';
}

/// Textos de presentacion (mismo criterio que la web).
class AccessLabels {
  const AccessLabels._();

  static String reason(String reason) => switch (reason.toUpperCase()) {
        'GRANTED' => 'Acceso concedido',
        'NOT_REGISTERED' => 'Credencial no registrada',
        'SUSPENDED' => 'Credencial suspendida',
        'DELINQUENT' => 'Residente con deuda',
        'REVOKED' => 'Credencial revocada',
        'EXPIRED' => 'Credencial vencida',
        'NOT_AUTHORIZED' => 'No autorizado',
        'MAINTENANCE' => 'Área en mantenimiento',
        'OUT_OF_SCHEDULE' => 'Fuera del horario autorizado',
        'UNSUPPORTED' => 'No soportado',
        _ => reason,
      };

  static (String, StatusTone) credentialStatus(String status) => switch (status.toUpperCase()) {
        'ACTIVE' => ('Activa', StatusTone.success),
        'SUSPENDED' => ('Suspendida', StatusTone.pending),
        'LOST' => ('Reportada perdida', StatusTone.danger),
        'REVOKED' => ('Revocada', StatusTone.danger),
        'EXPIRED' => ('Vencida', StatusTone.neutral),
        _ => (status, StatusTone.neutral),
      };
}
