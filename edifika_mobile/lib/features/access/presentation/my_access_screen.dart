import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/feedback_views.dart';
import '../../../core/widgets/screen_scaffold.dart';
import '../../../core/widgets/status_chip.dart';
import '../../auth/presentation/residence_gate.dart';
import '../../iot/domain/iot_models.dart' show DoorReservation;
import '../../iot/domain/iot_repository.dart';
import '../../iot/presentation/iot_labels.dart';
import '../../residential/domain/residence.dart';
import '../data/access_repository.dart';
import '../domain/access_models.dart';
import 'reservation_participants_screen.dart';

/// Colores que el residente puede poner en la luz de la sala mientras la reserva es suya.
const roomLedColors = [
  ('#FFFFFF', Color(0xFFFFFFFF)),
  ('#FF0000', Color(0xFFFF0000)),
  ('#00FF00', Color(0xFF00FF00)),
  ('#0000FF', Color(0xFF0000FF)),
  ('#FFB000', Color(0xFFFFB000)),
  ('#B000FF', Color(0xFFB000FF)),
];

/// Mis accesos (OWNER y TENANT): puertas, tarjetas e intentos recientes.
/// La sala recreativa (nodo `-r`) además se reserva, cambia de luz y gestiona participantes.
/// Endpoints: /access/me/doors, /access/me/credentials, /access/me/attempts, /access/me/reservations.
class MyAccessScreen extends StatelessWidget {
  const MyAccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResidenceGate(
      builder: (context, user, residence) => _MyAccessView(residence: residence),
    );
  }
}

class _MyAccessData {
  const _MyAccessData(this.doors, this.credentials, this.attempts, this.reservations);

  final List<AccessDoor> doors;
  final List<MyCredential> credentials;
  final List<AccessAttempt> attempts;

  /// Reservas vigentes (programadas o activas).
  final List<DoorReservation> reservations;
}

class _MyAccessView extends StatefulWidget {
  const _MyAccessView({required this.residence});

  final Residence residence;

  @override
  State<_MyAccessView> createState() => _MyAccessViewState();
}

class _MyAccessViewState extends State<_MyAccessView> {
  late Future<_MyAccessData> _future = _load();

  /// Puerta con una reserva o un cambio de luz en curso.
  int? _busyDeviceId;

  Future<_MyAccessData> _load() async {
    final repository = context.read<AccessRepository>();
    final results = await Future.wait([
      repository.myDoors(),
      repository.myCredentials(),
      repository.myAttempts(),
      _reservationsOrEmpty(repository),
    ]);
    return _MyAccessData(
      results[0] as List<AccessDoor>,
      results[1] as List<MyCredential>,
      results[2] as List<AccessAttempt>,
      [
        for (final r in results[3] as List<DoorReservation>)
          if (r.status == 'SCHEDULED' || r.status == 'ACTIVE') r,
      ],
    );
  }

  /// Las reservas son un extra: si fallan, la pantalla carga igual.
  Future<List<DoorReservation>> _reservationsOrEmpty(AccessRepository repository) async {
    try {
      return await repository.myReservations();
    } on ApiException {
      return const [];
    }
  }

  Future<void> _refresh() async {
    final next = _load();
    setState(() {
        _future = next;
      });
    await next.catchError((_) => const _MyAccessData([], [], [], []));
  }

  void _show(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _runOn(AccessDoor door, Future<String> Function(IotRepository iot) action) async {
    if (_busyDeviceId != null) return;
    setState(() => _busyDeviceId = door.deviceId);
    try {
      _show(await action(context.read<IotRepository>()));
      await _refresh();
    } on ApiException catch (error) {
      _show(error.message);
    } finally {
      if (mounted) setState(() => _busyDeviceId = null);
    }
  }

  Future<void> _reserve(AccessDoor door) async {
    final duration = await showModalBottomSheet<Duration>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Text('Reservar ${door.name} desde ahora', style: Theme.of(context).textTheme.titleMedium),
            ),
            for (final (label, minutes) in const [('30 minutos', 30), ('1 hora', 60), ('2 horas', 120)])
              ListTile(
                leading: const Icon(Icons.schedule),
                title: Text(label),
                onTap: () => Navigator.of(context).pop(Duration(minutes: minutes)),
              ),
          ],
        ),
      ),
    );
    if (duration == null || !mounted) return;
    await _runOn(door, (iot) async {
      final now = DateTime.now();
      final reservation = await iot.createReservation(door.deviceId, startsAt: now, endsAt: now.add(duration));
      return '${door.name} reservada (#${reservation.id}).';
    });
  }

  Future<void> _setLed(AccessDoor door, String color) => _runOn(door, (iot) async {
        await iot.setLedColor(door.deviceId, color);
        return 'Color enviado a ${door.name}.';
      });

  void _openParticipants(int reservationId, String doorName) => context.push(
        '/access/participants',
        extra: ReservationParticipantsArgs(reservationId: reservationId, doorName: doorName),
      );

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ScreenScaffold(
      title: 'Mis accesos',
      location: widget.residence.location,
      showBack: false,
      onRefresh: _refresh,
      body: FutureBuilder<_MyAccessData>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) return const LoadingView();
          if (snapshot.hasError) {
            final error = snapshot.error;
            return ErrorView(message: error is ApiException ? error.message : '$error', onRetry: _refresh);
          }
          final data = snapshot.data!;
          final doorNames = {for (final d in data.doors) d.deviceCode: d.name};
          final doorNamesById = {for (final d in data.doors) d.deviceId: d.name};
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader('Puertas'),
              if (data.doors.isEmpty) const EmptyView(message: 'No tienes puertas asignadas.', icon: Icons.door_front_door_outlined),
              for (final door in data.doors) ...[
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.door_front_door_outlined),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(door.name, style: textTheme.titleSmall),
                                Text(door.location, style: textTheme.bodySmall),
                                const SizedBox(height: AppSpacing.xs),
                                _AccessLine(door: door),
                              ],
                            ),
                          ),
                          Builder(builder: (_) {
                            final (label, tone) = IotLabels.deviceStatus(door.status);
                            return StatusChip(label, tone: tone);
                          }),
                        ],
                      ),
                      if (door.isRoom)
                        _RoomControls(
                          door: door,
                          busy: _busyDeviceId == door.deviceId,
                          onReserve: () => _reserve(door),
                          onLed: (color) => _setLed(door, color),
                          onParticipants: () => _openParticipants(door.currentReservation!.id, door.name),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              if (data.reservations.isNotEmpty) ...[
                const SectionHeader('Mis reservas de sala'),
                for (final reservation in data.reservations) ...[
                  AppCard(
                    onTap: () => _openParticipants(
                      reservation.id,
                      doorNamesById[reservation.deviceId] ?? 'Puerta #${reservation.deviceId}',
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.event_available_outlined),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${doorNamesById[reservation.deviceId] ?? 'Puerta #${reservation.deviceId}'} · #${reservation.id}',
                                style: textTheme.titleSmall,
                              ),
                              Text(
                                '${Formatters.instant(reservation.startsAt)} – ${Formatters.instant(reservation.endsAt)}',
                                style: textTheme.bodySmall,
                              ),
                              Text(
                                switch (reservation.authorizedUserIds.length) {
                                  0 => 'Sin participantes',
                                  1 => '1 participante',
                                  final n => '$n participantes',
                                },
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ],
              const SectionHeader('Mis tarjetas'),
              if (data.credentials.isEmpty) const EmptyView(message: 'No tienes tarjetas registradas.', icon: Icons.credit_card_off_outlined),
              for (final credential in data.credentials) ...[
                AppCard(
                  child: Row(
                    children: [
                      const Icon(Icons.badge_outlined),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Tarjeta ${credential.rfidUid}', style: textTheme.titleSmall),
                            Text(
                              credential.validUntil == null
                                  ? 'Sin fecha de vencimiento'
                                  : 'Válida hasta ${Formatters.instant(credential.validUntil)}',
                              style: textTheme.bodySmall,
                            ),
                            if ((credential.suspensionReason ?? '').isNotEmpty)
                              Text(
                                credential.suspensionReason!,
                                style: textTheme.bodySmall?.copyWith(color: AppColors.error),
                              ),
                          ],
                        ),
                      ),
                      Builder(builder: (_) {
                        final (label, tone) = AccessLabels.credentialStatus(credential.status);
                        return StatusChip(label, tone: tone);
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              const SectionHeader('Intentos recientes'),
              if (data.attempts.isEmpty) const EmptyView(message: 'Aún no hay intentos de acceso.', icon: Icons.history),
              for (final attempt in data.attempts) ...[
                AppCard(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
                  child: Row(
                    children: [
                      Icon(attempt.granted ? Icons.lock_open : Icons.block,
                          color: attempt.granted ? AppColors.success : AppColors.error),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(doorNames[attempt.deviceCode] ?? attempt.deviceCode, style: textTheme.titleSmall),
                            Text(
                              '${AccessLabels.reason(attempt.reason)} · ${Formatters.instant(attempt.occurredAt)}',
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Reserva, luz y participantes de la sala recreativa.
class _RoomControls extends StatelessWidget {
  const _RoomControls({
    required this.door,
    required this.busy,
    required this.onReserve,
    required this.onLed,
    required this.onParticipants,
  });

  final AccessDoor door;
  final bool busy;
  final VoidCallback onReserve;
  final ValueChanged<String> onLed;
  final VoidCallback onParticipants;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final reservation = door.currentReservation;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (reservation != null)
            Text(
              '${reservation.mine ? 'Tu reserva' : 'Reservada'}: '
              '${Formatters.instant(reservation.startsAt)} – ${Formatters.instant(reservation.endsAt)}',
              style: textTheme.bodySmall,
            ),
          if (reservation == null && door.canReserve)
            FilledButton.icon(
              onPressed: busy ? null : onReserve,
              icon: const Icon(Icons.event_available_outlined),
              label: const Text('Reservar sala'),
            ),
          if (door.reservedByMe) ...[
            if (door.canChangeLed) ...[
              const SizedBox(height: AppSpacing.md),
              Text('Luz de la sala', style: textTheme.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  for (final (hex, color) in roomLedColors)
                    Semantics(
                      button: true,
                      selected: door.ledColor?.toUpperCase() == hex,
                      label: 'Color $hex',
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: busy ? null : () => onLed(hex),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: door.ledColor?.toUpperCase() == hex
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context).colorScheme.outline,
                              width: door.ledColor?.toUpperCase() == hex ? 3 : 1,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.md),
            OutlinedButton.icon(
              onPressed: onParticipants,
              icon: const Icon(Icons.group_outlined),
              label: const Text('Participantes'),
            ),
          ],
        ],
      ),
    );
  }
}

/// Si el residente puede entrar ahora y en qué modo está la puerta.
class _AccessLine extends StatelessWidget {
  const _AccessLine({required this.door});

  final AccessDoor door;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Wrap(
      spacing: AppSpacing.sm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        StatusChip(
          door.canEnter ? 'Puedes entrar' : 'Sin acceso ahora',
          tone: door.canEnter ? StatusTone.success : StatusTone.danger,
        ),
        if (door.accessMode.isNotEmpty) Text(IotLabels.accessMode(door.accessMode), style: textTheme.bodySmall),
      ],
    );
  }
}
