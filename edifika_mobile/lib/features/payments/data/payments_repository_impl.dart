import 'package:dio/dio.dart';

import '../../../core/config/api_endpoints.dart';
import '../../../core/events/data_changes.dart';
import '../../../core/network/api_client.dart';
import '../domain/payment_method.dart';
import '../domain/payment_models.dart';
import '../domain/payment_result.dart';
import '../domain/payments_repository.dart';

class PaymentsRepositoryImpl implements PaymentsRepository {
  PaymentsRepositoryImpl(this._dio, [this._changes]);

  final Dio _dio;
  final DataChanges? _changes;

  @override
  Future<List<Debt>> getDebtsByUnit(int unitId) => guardApiCall(() async {
        final response = await _dio.get<Object>('${ApiEndpoints.debts}/unit/$unitId');
        return parseList(response.data, Debt.fromJson);
      });

  @override
  Future<List<Payment>> getPaymentsByUser(int userId) => guardApiCall(() async {
        final response = await _dio.get<Object>('${ApiEndpoints.payments}/user/$userId');
        return parseList(response.data, Payment.fromJson);
      });

  @override
  Future<PaymentResult> payDebt({
    required int debtId,
    required String idempotencyKey,
    PaymentMethod method = PaymentMethod.culqi,
    String? culqiToken,
  }) =>
      guardApiCall(() async {
        final response = await _dio.post<Map<String, dynamic>>(
          ApiEndpoints.payments,
          data: {'debtId': debtId, 'paymentMethod': method.apiValue, 'culqiToken': ?culqiToken},
          options: Options(headers: {'Idempotency-Key': idempotencyKey}),
        );
        // Deudas, inicio y pagos se recargan solos.
        _changes?.notify();
        return PaymentResult.fromJson(response.data!);
      });
}
