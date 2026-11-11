import 'package:dio/dio.dart';

import '../../../core/config/api_endpoints.dart';
import '../../../core/events/data_changes.dart';
import '../../../core/network/api_client.dart';
import '../domain/card_payment.dart';
import '../domain/payment_models.dart';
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
  Future<Payment> payDebt({
    required int debtId,
    required PaymentMethod method,
    required String idempotencyKey,
    String? culqiToken,
  }) =>
      guardApiCall(() async {
        final response = await _dio.post<Map<String, dynamic>>(
          ApiEndpoints.payments,
          options: Options(headers: {'Idempotency-Key': idempotencyKey}),
          data: {
            'debtId': debtId,
            'paymentMethod': method.apiValue,
            'culqiToken': ?culqiToken,
          },
        );
        _changes?.notify();
        return Payment.fromJson(response.data!);
      });
}
