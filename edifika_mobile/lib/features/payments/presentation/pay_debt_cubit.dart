import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/network/api_exception.dart';
import '../domain/card_payment.dart';
import '../domain/payment_models.dart';
import '../domain/payments_repository.dart';

part 'pay_debt_cubit.freezed.dart';

@freezed
abstract class PayDebtState with _$PayDebtState {
  const factory PayDebtState({
    required Debt debt,
    @Default(PaymentMethod.culqi) PaymentMethod method,
    @Default(false) bool submitting,
    String? error,

    /// Respuesta del servidor: `CONFIRMED`, `REJECTED` (con mensaje) o en revisión.
    Payment? result,
  }) = _PayDebtState;

  const PayDebtState._();

  /// El pago terminó y la deuda ya no se puede volver a pagar desde aquí.
  bool get finished => result != null && !result!.isRejected;
}

/// Pagar una deuda (`POST /payments`).
class PayDebtCubit extends Cubit<PayDebtState> {
  PayDebtCubit(
    this._payments,
    this._tokenizer, {
    required Debt debt,
    DateTime Function()? now,
    String Function()? newIdempotencyKey,
  })  : _now = now ?? DateTime.now,
        _newKey = newIdempotencyKey ?? _uuidV4,
        super(PayDebtState(debt: debt));

  final PaymentsRepository _payments;
  final CardTokenizer _tokenizer;
  final DateTime Function() _now;
  final String Function() _newKey;

  /// Clave del intento en curso. Se conserva solo si el intento quedó en el
  /// aire (red, timeout, 5xx) para que reintentar no cobre dos veces.
  String? _attemptKey;

  bool get isSimulated => _tokenizer.isSimulated;

  void selectMethod(PaymentMethod method) {
    if (state.submitting || state.finished) return;
    emit(state.copyWith(method: method, error: null));
  }

  Future<void> submit({CardData? card}) async {
    if (state.submitting || state.finished) return;
    if (state.method == PaymentMethod.culqi) {
      final invalid = card == null ? 'Completa los datos de la tarjeta.' : card.validationError(_now());
      if (invalid != null) {
        emit(state.copyWith(error: invalid));
        return;
      }
    }

    emit(state.copyWith(submitting: true, error: null, result: null));
    try {
      final token = state.method == PaymentMethod.culqi ? await _tokenizer.tokenize(card!) : null;
      final key = _attemptKey ??= _newKey();
      final payment = await _payments.payDebt(
        debtId: state.debt.id,
        method: state.method,
        idempotencyKey: key,
        culqiToken: token,
      );
      _attemptKey = null; // respuesta definitiva: el próximo intento es otro pago
      emit(state.copyWith(submitting: false, result: payment));
    } on ApiException catch (error) {
      final uncertain = const {ApiErrorKind.network, ApiErrorKind.timeout, ApiErrorKind.server}.contains(error.kind);
      if (!uncertain) _attemptKey = null;
      emit(state.copyWith(submitting: false, error: _messageFor(error)));
    }
  }

  static String _messageFor(ApiException error) => switch (error.kind) {
        ApiErrorKind.conflict => 'Esta deuda ya tiene un pago en proceso o confirmado.',
        ApiErrorKind.network || ApiErrorKind.timeout =>
          'No pudimos confirmar el pago por un problema de conexión. Vuelve a intentarlo: no se cobrará dos veces.',
        _ => error.message,
      };

  static String _uuidV4() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-'
        '${hex.substring(16, 20)}-${hex.substring(20)}';
  }
}
