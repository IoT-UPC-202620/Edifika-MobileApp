import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/load_status.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/feedback_views.dart';
import '../../../core/widgets/screen_scaffold.dart';
import '../../../core/widgets/status_chip.dart';
import '../../profile/domain/user_profile.dart';
import 'reservation_participants_cubit.dart';

/// Argumentos de la ruta de participantes (titular desde Mis accesos, admin desde el dispositivo).
class ReservationParticipantsArgs {
  const ReservationParticipantsArgs({required this.reservationId, required this.doorName});

  final int reservationId;
  final String doorName;
}

/// Lista blanca de la reserva: quién, además del titular, abre la sala con su tarjeta.
class ReservationParticipantsScreen extends StatelessWidget {
  const ReservationParticipantsScreen({super.key, required this.args});

  final ReservationParticipantsArgs args;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReservationParticipantsCubit(context.read(), context.read(), args.reservationId)..load(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<ReservationParticipantsCubit>();
          return BlocListener<ReservationParticipantsCubit, ReservationParticipantsState>(
            listenWhen: (previous, current) => current.message != null && previous.message != current.message,
            listener: (context, state) =>
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message!))),
            child: ScreenScaffold(
              title: 'Participantes',
              location: args.doorName,
              showBack: true,
              onRefresh: () => cubit.load(silent: true),
              body: BlocBuilder<ReservationParticipantsCubit, ReservationParticipantsState>(
                builder: (context, state) => switch (state.status) {
                  LoadStatus.loading => const LoadingView(),
                  LoadStatus.failure => ErrorView(message: state.error ?? '', onRetry: cubit.load),
                  LoadStatus.ready => _ParticipantsView(state: state, doorName: args.doorName),
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ParticipantsView extends StatelessWidget {
  const _ParticipantsView({required this.state, required this.doorName});

  final ReservationParticipantsState state;
  final String doorName;

  @override
  Widget build(BuildContext context) {
    final reservation = state.reservation!;
    final textTheme = Theme.of(context).textTheme;
    final (statusLabel, statusTone) = _status(reservation.status);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.meeting_room_outlined, color: AppColors.primary),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: Text('Reserva #${reservation.id}', style: textTheme.titleMedium)),
                  StatusChip(statusLabel, tone: statusTone),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                '${Formatters.instant(reservation.startsAt)} – ${Formatters.instant(reservation.endsAt)}',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  InitialsAvatar(state.nameOf(reservation.holderUserId), radius: 14),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text('Titular: ${state.nameOf(reservation.holderUserId)}', style: textTheme.bodyMedium)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        const InfoBanner(
          title: 'Lista blanca de la sala',
          message: 'Mientras la reserva está activa, la puerta solo se abre con la tarjeta del titular '
              'y de estos participantes. Los cambios llegan a la puerta en segundos.',
          icon: Icons.verified_user_outlined,
        ),
        SectionHeader(
          'Participantes (${state.participants.length})',
          actionLabel: state.editable ? 'Agregar' : null,
          onAction: state.editable ? () => _pickParticipant(context, state) : null,
        ),
        if (state.participants.isEmpty)
          EmptyView(
            message: state.editable
                ? 'Aún no hay participantes. Agrega a quienes podrán entrar con su tarjeta.'
                : 'Esta reserva no tuvo participantes.',
            icon: Icons.group_add_outlined,
          )
        else
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                for (final participant in state.participants)
                  _ParticipantTile(
                    name: state.nameOf(participant.userId),
                    email: state.users[participant.userId]?.email ?? '',
                    busy: state.busyUserId == participant.userId,
                    onRemove: state.editable
                        ? () => context.read<ReservationParticipantsCubit>().remove(participant.userId)
                        : null,
                  ),
              ],
            ),
          ),
        if (state.editable) ...[
          const SizedBox(height: AppSpacing.lg),
          FilledButton.icon(
            onPressed: state.busyUserId != null ? null : () => _pickParticipant(context, state),
            icon: const Icon(Icons.person_add_alt_1_outlined),
            label: const Text('Agregar participante'),
          ),
        ],
      ],
    );
  }

  static (String, StatusTone) _status(String status) => switch (status) {
        'ACTIVE' => ('Activa', StatusTone.success),
        'SCHEDULED' => ('Programada', StatusTone.pending),
        'CANCELLED' => ('Cancelada', StatusTone.neutral),
        _ => ('Finalizada', StatusTone.neutral),
      };

  Future<void> _pickParticipant(BuildContext context, ReservationParticipantsState state) async {
    final cubit = context.read<ReservationParticipantsCubit>();
    final picked = await showModalBottomSheet<UserProfile>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _CandidatePicker(candidates: state.candidates),
    );
    if (picked != null) await cubit.add(picked.id);
  }
}

class _ParticipantTile extends StatelessWidget {
  const _ParticipantTile({required this.name, required this.email, required this.busy, this.onRemove});

  final String name;
  final String email;
  final bool busy;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: InitialsAvatar(name),
      title: Text(name),
      subtitle: email.isEmpty ? null : Text(email),
      trailing: busy
          ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
          : onRemove == null
              ? null
              : IconButton(
                  tooltip: 'Quitar a $name',
                  icon: const Icon(Icons.person_remove_outlined, color: AppColors.error),
                  onPressed: onRemove,
                ),
    );
  }
}

/// Buscador de residentes para agregar a la reserva.
class _CandidatePicker extends StatefulWidget {
  const _CandidatePicker({required this.candidates});

  final List<UserProfile> candidates;

  @override
  State<_CandidatePicker> createState() => _CandidatePickerState();
}

class _CandidatePickerState extends State<_CandidatePicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final matches = widget.candidates
        .where((u) => query.isEmpty || u.fullName.toLowerCase().contains(query) || u.email.toLowerCase().contains(query))
        .toList();
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.6,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screen),
              child: Text('Agregar participante', style: Theme.of(context).textTheme.titleMedium),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screen),
              child: TextField(
                autofocus: false,
                decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Buscar por nombre o correo'),
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
            Expanded(
              child: matches.isEmpty
                  ? const EmptyView(message: 'No hay más residentes para agregar.', icon: Icons.person_search_outlined)
                  : ListView.builder(
                      itemCount: matches.length,
                      itemBuilder: (context, index) {
                        final user = matches[index];
                        return ListTile(
                          leading: InitialsAvatar(user.fullName),
                          title: Text(user.fullName),
                          subtitle: Text(user.email),
                          trailing: const Icon(Icons.add_circle_outline, color: AppColors.primary),
                          onTap: () => Navigator.of(context).pop(user),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
