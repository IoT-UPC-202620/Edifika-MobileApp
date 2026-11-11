import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/load_status.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/feedback_views.dart';
import '../../../core/widgets/screen_scaffold.dart';
import '../../../core/widgets/status_chip.dart';
import '../../auth/presentation/residence_gate.dart';
import '../../iot/domain/iot_models.dart';
import '../../iot/presentation/iot_labels.dart';
import '../domain/my_access_models.dart';
import 'my_access_cubit.dart';

/// Mis accesos (`/access/me/*`): puertas, tarjetas y últimos intentos.
class MyAccessScreen extends StatelessWidget {
  const MyAccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResidenceGate(
      builder: (context, user, residence) => BlocProvider(
        create: (context) => MyAccessCubit(context.read())..load(),
        child: Builder(
          builder: (context) {
            final cubit = context.read<MyAccessCubit>();
            return ScreenScaffold(
              title: 'Mis accesos',
              location: residence.location,
              onRefresh: () => cubit.load(silent: true),
              body: BlocBuilder<MyAccessCubit, MyAccessState>(
                builder: (context, state) => switch (state.status) {
                  LoadStatus.loading => const LoadingView(),
                  LoadStatus.failure => ErrorView(message: state.error ?? '', onRetry: cubit.load),
                  LoadStatus.ready when state.unavailable => const PendingIntegrationCard(
                      title: 'Mis accesos',
                      message: 'Disponible al conectar la app con el microservicio IoT Access Management.',
                    ),
                  LoadStatus.ready => _MyAccessView(state: state),
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class _MyAccessView extends StatelessWidget {
  const _MyAccessView({required this.state});

  final MyAccessState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader('Puertas'),
        if (state.doors.isEmpty)
          const EmptyView(message: 'Tu edificio aún no tiene puertas conectadas.', icon: Icons.door_front_door_outlined)
        else
          for (final door in state.doors) ...[
            _DoorCard(door: door),
            const SizedBox(height: AppSpacing.md),
          ],
        const SectionHeader('Mis tarjetas'),
        if (state.credentials.isEmpty)
          const EmptyView(
            message: 'No tienes tarjetas registradas. Pide a tu administración que registre la tuya.',
            icon: Icons.contactless_outlined,
          )
        else
          for (final credential in state.credentials) ...[
            _CredentialCard(credential: credential),
            const SizedBox(height: AppSpacing.md),
          ],
        const SectionHeader('Últimos accesos'),
        if (state.attempts.isEmpty)
          const EmptyView(message: 'Todavía no hay accesos registrados.', icon: Icons.history)
        else
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final attempt in state.attempts) _AttemptTile(attempt: attempt, doors: state.doors),
              ],
            ),
          ),
      ],
    );
  }
}

class _DoorCard extends StatelessWidget {
  const _DoorCard({required this.door});

  final DoorSummary door;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final (statusLabel, statusTone) = IotLabels.deviceStatus(door.status);
    final reservation = door.currentReservation;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.door_front_door_outlined, color: AppColors.primary),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: Text(door.name, style: textTheme.titleMedium)),
              StatusChip(statusLabel, tone: statusTone),
            ],
          ),
          if (door.location.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(door.location, style: textTheme.bodySmall),
          ],
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              StatusChip(
                door.canEnter ? 'Puedes entrar' : 'Sin acceso ahora',
                tone: door.canEnter ? StatusTone.success : StatusTone.neutral,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(IotLabels.accessMode(door.accessMode), style: textTheme.bodySmall),
            ],
          ),
          if (reservation != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              '${reservation.mine ? 'Tu reserva' : 'Reservada'}: '
              '${Formatters.instant(reservation.startsAt)} – ${Formatters.instant(reservation.endsAt)}',
              style: textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

class _CredentialCard extends StatelessWidget {
  const _CredentialCard({required this.credential});

  final AccessCredential credential;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final (statusLabel, statusTone) = IotLabels.credentialStatus(credential.status);
    return AppCard(
      child: Row(
        children: [
          const Icon(Icons.contactless_outlined, color: AppColors.primary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tarjeta ${credential.rfidUid}', style: textTheme.bodyLarge),
                if ((credential.suspensionReason ?? '').isNotEmpty)
                  Text(credential.suspensionReason!, style: textTheme.bodySmall),
              ],
            ),
          ),
          StatusChip(statusLabel, tone: statusTone),
        ],
      ),
    );
  }
}

class _AttemptTile extends StatelessWidget {
  const _AttemptTile({required this.attempt, required this.doors});

  final AccessAttempt attempt;
  final List<DoorSummary> doors;

  @override
  Widget build(BuildContext context) {
    final door = doors.where((d) => d.deviceId == attempt.deviceId).firstOrNull;
    final granted = attempt.granted;
    return ListTile(
      leading: Icon(
        granted ? Icons.check_circle_outline : Icons.block_outlined,
        color: granted ? AppColors.primary : AppColors.error,
      ),
      title: Text(door?.name ?? (attempt.deviceCode.isEmpty ? 'Puerta' : attempt.deviceCode)),
      subtitle: Text('${IotLabels.accessReason(attempt.reason)} · ${Formatters.instant(attempt.occurredAt)}'),
      trailing: StatusChip(granted ? 'Permitido' : 'Denegado', tone: granted ? StatusTone.success : StatusTone.danger),
    );
  }
}
