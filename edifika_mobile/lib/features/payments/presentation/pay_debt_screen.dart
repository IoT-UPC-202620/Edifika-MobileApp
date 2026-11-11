import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/feedback_views.dart';
import '../../../core/widgets/screen_scaffold.dart';
import '../../auth/presentation/residence_gate.dart';
import '../domain/card_payment.dart';
import '../domain/payment_models.dart';
import 'pay_debt_cubit.dart';

/// Deuda a pagar (la lista ya la tiene).
class PayDebtArgs {
  const PayDebtArgs({required this.debt});

  final Debt debt;
}

/// Pagar una deuda. Al terminar hace `pop(true)` para que la lista recargue.
class PayDebtScreen extends StatelessWidget {
  const PayDebtScreen({super.key, required this.args});

  final PayDebtArgs args;

  @override
  Widget build(BuildContext context) {
    return ResidenceGate(
      builder: (context, user, residence) => BlocProvider(
        create: (context) => PayDebtCubit(context.read(), context.read(), debt: args.debt),
        child: ScreenScaffold(
          title: 'Pagar deuda',
          location: residence.location,
          body: _PayDebtView(email: user.email),
        ),
      ),
    );
  }
}

class _PayDebtView extends StatefulWidget {
  const _PayDebtView({required this.email});

  final String email;

  @override
  State<_PayDebtView> createState() => _PayDebtViewState();
}

class _PayDebtViewState extends State<_PayDebtView> {
  final _number = TextEditingController();
  final _month = TextEditingController();
  final _year = TextEditingController();
  final _cvv = TextEditingController();

  @override
  void dispose() {
    _number.dispose();
    _month.dispose();
    _year.dispose();
    _cvv.dispose();
    super.dispose();
  }

  CardData _card() {
    final year = int.tryParse(_year.text.trim()) ?? 0;
    return CardData(
      number: _number.text.replaceAll(RegExp(r'\D'), ''),
      cvv: _cvv.text.trim(),
      expirationMonth: int.tryParse(_month.text.trim()) ?? 0,
      expirationYear: year < 100 ? 2000 + year : year,
      email: widget.email,
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final cubit = context.read<PayDebtCubit>();
    return BlocBuilder<PayDebtCubit, PayDebtState>(
      builder: (context, state) {
        final debt = state.debt;
        final result = state.result;
        if (result != null && state.finished) return _ResultView(payment: result);

        final byCard = state.method == PaymentMethod.culqi;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppCard(
              tone: AppCardTone.highlighted,
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(debt.description, style: textTheme.labelMedium),
                  const SizedBox(height: AppSpacing.sm),
                  Text(Formatters.money(debt.amount, debt.currency), style: textTheme.displaySmall),
                  const SizedBox(height: AppSpacing.sm),
                  Text('Vence el ${Formatters.date(debt.dueDate)}', style: textTheme.bodySmall),
                ],
              ),
            ),
            const SectionHeader('Método de pago'),
            SegmentedButton<PaymentMethod>(
              segments: const [
                ButtonSegment(value: PaymentMethod.culqi, label: Text('Tarjeta'), icon: Icon(Icons.credit_card)),
                ButtonSegment(value: PaymentMethod.voucher, label: Text('Voucher'), icon: Icon(Icons.receipt_outlined)),
                ButtonSegment(value: PaymentMethod.transfer, label: Text('Transferencia'), icon: Icon(Icons.account_balance_outlined)),
              ],
              selected: {state.method},
              onSelectionChanged: state.submitting ? null : (value) => cubit.selectMethod(value.first),
            ),
            const SizedBox(height: AppSpacing.lg),
            if (byCard) ...[
              if (cubit.isSimulated) ...[
                const InfoBanner(
                  title: 'Modo de prueba',
                  message: 'No se realizan cobros reales. Usa 4111 1111 1111 1111 para un pago aprobado.',
                ),
                const SizedBox(height: AppSpacing.lg),
              ],
              LabeledField(
                label: 'Número de tarjeta',
                child: TextField(
                  key: const Key('card-number'),
                  controller: _number,
                  keyboardType: TextInputType.number,
                  autofillHints: const [AutofillHints.creditCardNumber],
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d ]')), LengthLimitingTextInputFormatter(23)],
                  decoration: const InputDecoration(hintText: '0000 0000 0000 0000'),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: LabeledField(
                      label: 'Mes',
                      child: TextField(
                        key: const Key('card-month'),
                        controller: _month,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(2)],
                        decoration: const InputDecoration(hintText: 'MM'),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: LabeledField(
                      label: 'Año',
                      child: TextField(
                        key: const Key('card-year'),
                        controller: _year,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
                        decoration: const InputDecoration(hintText: 'AA'),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: LabeledField(
                      label: 'CVV',
                      child: TextField(
                        key: const Key('card-cvv'),
                        controller: _cvv,
                        obscureText: true,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
                        decoration: const InputDecoration(hintText: '123'),
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                'Los datos de tu tarjeta se envían cifrados a Culqi y no se guardan en Edifika.',
                style: textTheme.bodySmall,
              ),
            ] else
              const InfoBanner(
                title: 'Pago en revisión',
                message: 'Registraremos tu pago y la administración lo validará con el comprobante. '
                    'Hasta entonces la deuda seguirá figurando como pendiente.',
              ),
            if (result != null && result.isRejected) ...[
              const SizedBox(height: AppSpacing.lg),
              Semantics(
                liveRegion: true,
                child: Text(
                  'Pago rechazado: ${result.declineMessage ?? 'la tarjeta no fue aceptada.'}',
                  style: textTheme.bodyMedium?.copyWith(color: AppColors.error),
                ),
              ),
            ],
            if (state.error != null) ...[
              const SizedBox(height: AppSpacing.lg),
              Semantics(
                liveRegion: true,
                child: Text(state.error!, style: textTheme.bodyMedium?.copyWith(color: AppColors.error)),
              ),
            ],
            const SizedBox(height: AppSpacing.xl),
            FilledButton.icon(
              key: const Key('pay-submit'),
              onPressed: state.submitting ? null : () => cubit.submit(card: byCard ? _card() : null),
              icon: state.submitting
                  ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : Icon(byCard ? Icons.lock_outline : Icons.send_outlined),
              label: Text(
                state.submitting
                    ? 'Procesando…'
                    : byCard
                        ? 'Pagar ${Formatters.money(debt.amount, debt.currency)}'
                        : 'Registrar pago',
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ResultView extends StatelessWidget {
  const _ResultView({required this.payment});

  final Payment payment;

  @override
  Widget build(BuildContext context) {
    final confirmed = payment.isConfirmed;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        InfoBanner(
          success: confirmed,
          icon: confirmed ? Icons.check_circle_outline : Icons.hourglass_top_outlined,
          title: confirmed ? 'Pago confirmado' : 'Pago registrado',
          message: confirmed
              ? 'Se pagó ${Formatters.money(payment.amount, payment.currency)}. Operación P-${payment.id}.'
              : 'La administración revisará tu pago. Te avisaremos cuando se confirme.',
        ),
        const SizedBox(height: AppSpacing.xl),
        FilledButton(
          onPressed: () => context.pop(true),
          child: const Text('Volver a mis deudas'),
        ),
      ],
    );
  }
}
