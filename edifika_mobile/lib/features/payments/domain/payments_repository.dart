import 'payment_method.dart';
import 'payment_models.dart';
import 'payment_result.dart';

abstract class PaymentsRepository {
  Future<List<Debt>> getDebtsByUnit(int unitId);

  Future<List<Payment>> getPaymentsByUser(int userId);

  /// `POST /payments` con `{debtId, paymentMethod, culqiToken?}` y header `Idempotency-Key`.
  /// El backend cobra el monto de la deuda (el cliente no envía monto) y el usuario sale del JWT.
  ///
  /// - `CULQI` necesita [culqiToken]. Un rechazo de tarjeta llega como 201 con status REJECTED.
  /// - `VOUCHER` y `TRANSFER` quedan `REGISTERED` hasta que la administración los valide.
  ///
  /// Repetir la misma [idempotencyKey] devuelve el mismo pago. Lanza `ApiException` `conflict`
  /// si la deuda ya tiene un pago en proceso o confirmado.
  Future<PaymentResult> payDebt({
    required int debtId,
    required String idempotencyKey,
    PaymentMethod method = PaymentMethod.culqi,
    String? culqiToken,
  });
}
