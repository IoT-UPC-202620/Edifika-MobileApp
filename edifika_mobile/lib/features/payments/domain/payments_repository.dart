import 'card_payment.dart';
import 'payment_models.dart';

abstract class PaymentsRepository {
  Future<List<Debt>> getDebtsByUnit(int unitId);

  Future<List<Payment>> getPaymentsByUser(int userId);

  /// `POST /payments`. El monto lo pone el servidor (el de la deuda) y el
  /// usuario sale del JWT. [idempotencyKey] identifica el intento: reutilizarlo
  /// solo al reintentar el mismo pago (p. ej. tras un timeout).
  ///
  /// Un rechazo de tarjeta no es un error: vuelve un [Payment] `REJECTED`
  /// con `declineMessage`. Lanza `ApiException` `conflict` si la deuda ya
  /// tiene un pago en proceso o confirmado.
  Future<Payment> payDebt({
    required int debtId,
    required PaymentMethod method,
    required String idempotencyKey,
    String? culqiToken,
  });
}
