import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/uuid.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/feedback_views.dart';
import '../../../core/widgets/screen_scaffold.dart';
import '../../auth/presentation/session_cubit.dart';
import '../data/culqi_tokenizer.dart';
import '../domain/payment_method.dart';
import '../domain/payment_models.dart';
import '../domain/payment_result.dart';
import '../domain/payments_repository.dart';
import 'card_input.dart';

class PayDebtArgs {
  const PayDebtArgs({required this.debt});

  final Debt debt;
}

enum _Phase { form, processing, success, inReview, rejected, failed }

/// Pagar una deuda con tarjeta (solo OWNER, desde "Mis deudas").
///
/// 1. La tarjeta se tokeniza directo contra Culqi con la llave publica ([CulqiTokenizer]).
/// 2. Solo el token va al backend: `POST /payments` con una Idempotency-Key (UUID) por intento.
/// Los datos de la tarjeta viven solo en los campos de texto de esta pantalla: no se guardan,
/// no se loguean y se borran al salir.
class PayDebtScreen extends StatefulWidget {
  const PayDebtScreen({super.key, required this.args, this.tokenizer});

  final PayDebtArgs args;

  /// Inyectable en pruebas.
  final CulqiTokenizer? tokenizer;

  @override
  State<PayDebtScreen> createState() => _PayDebtScreenState();
}

class _PayDebtScreenState extends State<PayDebtScreen> {
  final _formKey = GlobalKey<FormState>();
  final _number = TextEditingController();
  final _expiry = TextEditingController();
  final _cvv = TextEditingController();
  late final TextEditingController _email;
  late final CulqiTokenizer _tokenizer = widget.tokenizer ?? CulqiTokenizer();

  _Phase _phase = _Phase.form;
  PaymentMethod _method = PaymentMethod.culqi;
  CardBrand _brand = CardBrand.unknown;
  String? _formError;
  String? _resultMessage;
  bool _canRetrySame = false;
  PaymentResult? _result;

  /// Un intento = una clave. Se conserva para reintentar tras un error de red (el backend
  /// devuelve el mismo pago sin volver a cobrar) y se renueva al pagar con otra tarjeta.
  String? _attemptKey;

  /// Token de un solo uso de Culqi (no es dato de tarjeta); se reutiliza solo en el reintento.
  String? _token;

  Debt get _debt => widget.args.debt;

  @override
  void initState() {
    super.initState();
    _email = TextEditingController(text: context.read<SessionCubit>().state.user?.email ?? '');
    _number.addListener(() {
      final brand = CardBrand.detect(onlyDigits(_number.text));
      if (brand != _brand) setState(() => _brand = brand);
    });
  }

  @override
  void dispose() {
    // Limpia los datos de la tarjeta al salir de la pantalla.
    _clearCard();
    _number.dispose();
    _expiry.dispose();
    _cvv.dispose();
    _email.dispose();
    super.dispose();
  }

  void _clearCard() {
    _number.clear();
    _expiry.clear();
    _cvv.clear();
    _token = null;
  }

  Future<void> _pay() async {
    if (_phase == _Phase.processing) return; // evita doble envio
    // En el reintento tras error de red el formulario no esta montado: sus datos ya se validaron.
    if (_phase == _Phase.form && !(_formKey.currentState?.validate() ?? false)) return;
    final byCard = _method == PaymentMethod.culqi;
    final expiry = parseExpiry(_expiry.text);
    if (byCard && expiry == null && _token == null) return;
    setState(() {
      _phase = _Phase.processing;
      _formError = null;
    });
    _attemptKey ??= uuidV4();

    try {
      if (byCard) {
        _token ??= await _tokenizer.createToken(
          cardNumber: onlyDigits(_number.text),
          cvv: _cvv.text,
          expirationMonth: expiry!.$1,
          expirationYear: expiry.$2,
          email: _email.text.trim(),
        );
      }
      final result = await context.read<PaymentsRepository>().payDebt(
            debtId: _debt.id,
            method: _method,
            culqiToken: byCard ? _token : null,
            idempotencyKey: _attemptKey!,
          );
      if (!mounted) return;
      if (!byCard && !result.isRejected) {
        // Voucher / transferencia: quedan registrados hasta que la administración los valide.
        setState(() {
          _result = result;
          _phase = _Phase.inReview;
        });
      } else if (result.isConfirmed) {
        _clearCard();
        setState(() {
          _result = result;
          _phase = _Phase.success;
        });
      } else if (result.isRejected) {
        setState(() {
          _result = result;
          _resultMessage = result.declineMessage ?? 'La tarjeta fue rechazada.';
          _phase = _Phase.rejected;
        });
      } else {
        // REGISTERED / PENDING_VERIFICATION: no reintentar para no cobrar dos veces.
        setState(() {
          _resultMessage = 'Tu pago quedó en verificación. Te avisaremos cuando se confirme; no lo intentes de nuevo.';
          _canRetrySame = false;
          _phase = _Phase.failed;
        });
      }
    } on CulqiTokenException catch (error) {
      if (!mounted) return;
      setState(() {
        if (error.network) {
          _resultMessage = error.message;
          _canRetrySame = true;
          _phase = _Phase.failed;
        } else {
          // Culqi rechazo los datos (no hubo cobro): se vuelve al formulario con el mensaje.
          _formError = error.message;
          _phase = _Phase.form;
        }
      });
    } on ApiException catch (error) {
      if (!mounted) return;
      final network = error.kind == ApiErrorKind.network || error.kind == ApiErrorKind.timeout;
      setState(() {
        _resultMessage = switch (error.statusCode) {
          _ when network => 'No hay conexión. Revisa tu internet y vuelve a intentarlo: no se cobrará dos veces.',
          502 => 'El procesador de pagos no respondió. Tu pago quedó en verificación; no lo intentes de nuevo.',
          409 => 'Esta deuda ya tiene un pago en proceso o confirmado.',
          _ => error.message,
        };
        _canRetrySame = network;
        _phase = _Phase.failed;
      });
    }
  }

  void _retryWithAnotherCard() {
    setState(() {
      _clearCard();
      _attemptKey = null; // nuevo intento, nueva Idempotency-Key
      _result = null;
      _resultMessage = null;
      _formError = null;
      _phase = _Phase.form;
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _phase != _Phase.processing,
      child: ScreenScaffold(
        title: 'Pagar deuda',
        location: _debt.description,
        body: switch (_phase) {
          _Phase.form || _Phase.processing => _buildForm(context),
          _Phase.success => _buildSuccess(context),
          _Phase.rejected => _buildRejected(context),
          _Phase.failed => _buildFailed(context),
          _Phase.inReview => _buildInReview(context),
        },
      ),
    );
  }

  Widget _amountCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      tone: AppCardTone.highlighted,
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Monto a pagar', style: textTheme.labelMedium),
          const SizedBox(height: AppSpacing.sm),
          // El backend cobra el monto de la deuda en soles; aqui solo se muestra.
          Text(Formatters.money(_debt.amount, 'PEN'), style: textTheme.displaySmall),
          const SizedBox(height: AppSpacing.xs),
          Text('${_debt.description} · vence ${Formatters.date(_debt.dueDate)}', style: textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final processing = _phase == _Phase.processing;
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _amountCard(context),
          const SizedBox(height: AppSpacing.xl),
          SegmentedButton<PaymentMethod>(
            segments: const [
              ButtonSegment(value: PaymentMethod.culqi, label: Text('Tarjeta'), icon: Icon(Icons.credit_card)),
              ButtonSegment(value: PaymentMethod.voucher, label: Text('Voucher'), icon: Icon(Icons.receipt_long)),
              ButtonSegment(value: PaymentMethod.transfer, label: Text('Transf.'), icon: Icon(Icons.account_balance)),
            ],
            selected: {_method},
            onSelectionChanged: processing
                ? null
                : (selection) => setState(() {
                      _method = selection.first;
                      _formError = null;
                    }),
          ),
          const SizedBox(height: AppSpacing.xl),
          if (_method != PaymentMethod.culqi) ...[
            InfoBanner(
              title: _method == PaymentMethod.voucher ? 'Pago con voucher' : 'Pago por transferencia',
              message: 'Registra el pago y la administración lo validará. La deuda queda en revisión mientras tanto.',
              icon: Icons.info_outline,
            ),
          ] else ...[
          if (_tokenizer.isSimulated) ...[
            const InfoBanner(
              title: 'Modo de prueba',
              message: 'Esta app no tiene llave de Culqi: la tarjeta no se cobra. Usa 4111 1111 1111 1111 para aprobar.',
              icon: Icons.science_outlined,
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          TextFormField(
            controller: _number,
            enabled: !processing,
            keyboardType: TextInputType.number,
            autofillHints: const [AutofillHints.creditCardNumber],
            inputFormatters: [CardNumberFormatter()],
            decoration: InputDecoration(
              labelText: 'Número de tarjeta',
              hintText: '4111 1111 1111 1111',
              prefixIcon: const Icon(Icons.credit_card),
              suffixText: _brand == CardBrand.unknown ? null : _brand.label,
            ),
            validator: (value) {
              final digits = onlyDigits(value ?? '');
              final brand = CardBrand.detect(digits);
              if (brand == CardBrand.unknown) return 'Aceptamos Visa, Mastercard, American Express y Diners.';
              if (digits.length != brand.length || !luhnValid(digits)) return 'Número de tarjeta inválido.';
              return null;
            },
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _expiry,
                  enabled: !processing,
                  keyboardType: TextInputType.number,
                  inputFormatters: [ExpiryFormatter()],
                  decoration: const InputDecoration(labelText: 'Vencimiento', hintText: 'MM/AA'),
                  validator: (value) => parseExpiry(value ?? '') == null ? 'Fecha inválida o vencida.' : null,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: TextFormField(
                  controller: _cvv,
                  enabled: !processing,
                  obscureText: true,
                  enableSuggestions: false,
                  autocorrect: false,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
                  decoration: const InputDecoration(labelText: 'CVV', hintText: '•••'),
                  validator: (value) =>
                      (value ?? '').length != _brand.cvvLength ? 'CVV de ${_brand.cvvLength} dígitos.' : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          TextFormField(
            controller: _email,
            enabled: !processing,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Correo para el comprobante', prefixIcon: Icon(Icons.mail_outline)),
            validator: (value) =>
                RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch((value ?? '').trim()) ? null : 'Correo inválido.',
          ),
          ],
          if (_formError != null) ...[
            const SizedBox(height: AppSpacing.md),
            InfoBanner(title: 'No se pudo validar la tarjeta', message: _formError, icon: Icons.error_outline),
          ],
          const SizedBox(height: AppSpacing.xl),
          FilledButton.icon(
            // Bloqueado mientras procesa (la Idempotency-Key es la segunda proteccion).
            onPressed: processing ? null : _pay,
            icon: processing
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.lock_outline),
            label: Text(switch ((processing, _method)) {
              (true, _) => 'Procesando pago…',
              (false, PaymentMethod.culqi) => 'Pagar ${Formatters.money(_debt.amount, 'PEN')}',
              (false, _) => 'Registrar pago de ${Formatters.money(_debt.amount, 'PEN')}',
            }),
          ),
          if (_method == PaymentMethod.culqi) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              'Los datos de tu tarjeta se envían cifrados directamente a Culqi; Edifika no los guarda.',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInReview(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.hourglass_top, color: AppColors.primary, size: 72),
        const SizedBox(height: AppSpacing.lg),
        Text('Pago registrado', style: textTheme.headlineSmall, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.md),
        Text(
          'La administración validará tu ${_method == PaymentMethod.voucher ? 'voucher' : 'transferencia'}. '
          'Verás la deuda como pagada cuando se confirme.',
          style: textTheme.bodyLarge,
          textAlign: TextAlign.center,
        ),
        if (_result != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text('Operación N.° ${_result!.id}', style: textTheme.bodySmall, textAlign: TextAlign.center),
        ],
        const SizedBox(height: AppSpacing.xl),
        FilledButton(onPressed: () => context.pop(true), child: const Text('Volver a mis deudas')),
      ],
    );
  }

  Widget _buildSuccess(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final result = _result!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.check_circle, color: AppColors.success, size: 72),
        const SizedBox(height: AppSpacing.lg),
        Text('¡Pago realizado!', style: textTheme.headlineSmall, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.lg),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(Formatters.money(result.amount, result.currency), style: textTheme.displaySmall),
              const SizedBox(height: AppSpacing.sm),
              Text(_debt.description, style: textTheme.bodyLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Fecha: ${Formatters.instant(result.paymentDate, fallback: Formatters.instant(DateTime.now().toUtc().toIso8601String()))}',
                style: textTheme.bodyMedium,
              ),
              Text('Operación N.° ${result.id}', style: textTheme.bodySmall),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        FilledButton(onPressed: () => context.pop(true), child: const Text('Volver a mis deudas')),
      ],
    );
  }

  Widget _buildRejected(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.cancel, color: AppColors.error, size: 72),
        const SizedBox(height: AppSpacing.lg),
        Text('Pago rechazado', style: textTheme.headlineSmall, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.md),
        Text(_resultMessage ?? '', style: textTheme.bodyLarge, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.sm),
        Text('No se realizó ningún cobro.', style: textTheme.bodySmall, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.xl),
        FilledButton.icon(
          onPressed: _retryWithAnotherCard,
          icon: const Icon(Icons.credit_card),
          label: const Text('Reintentar con otra tarjeta'),
        ),
        const SizedBox(height: AppSpacing.sm),
        OutlinedButton(onPressed: () => context.pop(false), child: const Text('Volver a mis deudas')),
      ],
    );
  }

  Widget _buildFailed(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(_canRetrySame ? Icons.wifi_off : Icons.hourglass_top, color: AppColors.error, size: 72),
        const SizedBox(height: AppSpacing.lg),
        Text(_canRetrySame ? 'Sin conexión' : 'No se pudo completar el pago',
            style: textTheme.headlineSmall, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.md),
        Text(_resultMessage ?? '', style: textTheme.bodyLarge, textAlign: TextAlign.center),
        const SizedBox(height: AppSpacing.xl),
        if (_canRetrySame)
          FilledButton.icon(
            // Mismo intento (misma Idempotency-Key): si el cobro ya se hizo, no se repite.
            onPressed: _pay,
            icon: const Icon(Icons.refresh),
            label: const Text('Reintentar'),
          ),
        const SizedBox(height: AppSpacing.sm),
        OutlinedButton(onPressed: () => context.pop(false), child: const Text('Volver a mis deudas')),
      ],
    );
  }
}
