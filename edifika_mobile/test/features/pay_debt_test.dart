import 'package:dio/dio.dart';
import 'package:edifika_mobile/core/network/api_client.dart';
import 'package:edifika_mobile/core/network/api_exception.dart';
import 'package:edifika_mobile/features/payments/data/culqi_card_tokenizer.dart';
import 'package:edifika_mobile/features/payments/data/payments_repository_impl.dart';
import 'package:edifika_mobile/features/payments/domain/card_payment.dart';
import 'package:edifika_mobile/features/payments/domain/payment_models.dart';
import 'package:edifika_mobile/features/payments/presentation/pay_debt_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fake_http_adapter.dart';
import '../helpers/fakes.dart';
import '../helpers/memory_session_storage.dart';

class _MockTokenizer extends Mock implements CardTokenizer {}

const _approvedCard = CardData(
  number: '4111111111111111',
  cvv: '123',
  expirationMonth: 12,
  expirationYear: 2030,
  email: 'resident@edifika.com',
);

Payment _payment(String status, {String? date, String? message}) => Payment(
      id: 15,
      debtId: 1,
      userId: 2,
      amount: 850,
      paymentDate: date,
      paymentMethod: 'CULQI',
      status: status,
      declineMessage: message,
    );

void main() {
  setUpAll(() => registerFallbackValue(PaymentMethod.culqi));

  group('CardData', () {
    final now = DateTime(2026, 11, 10);

    test('tarjeta de prueba válida', () => expect(_approvedCard.validationError(now), isNull));

    test('rechaza Luhn inválido, vencida y CVV corto', () {
      expect(const CardData(number: '4111111111111112', cvv: '123', expirationMonth: 12, expirationYear: 2030, email: 'a@b.c')
          .validationError(now), contains('número'));
      expect(const CardData(number: '4111111111111111', cvv: '123', expirationMonth: 10, expirationYear: 2026, email: 'a@b.c')
          .validationError(now), contains('vencida'));
      expect(const CardData(number: '4111111111111111', cvv: '12', expirationMonth: 12, expirationYear: 2030, email: 'a@b.c')
          .validationError(now), contains('CVV'));
    });

    test('el mes en curso todavía es válido', () {
      expect(const CardData(number: '4111111111111111', cvv: '123', expirationMonth: 11, expirationYear: 2026, email: 'a@b.c')
          .validationError(now), isNull);
    });
  });

  group('CulqiCardTokenizer', () {
    test('sin llave pública usa el token simulado sim_<número>', () async {
      final tokenizer = CulqiCardTokenizer(publicKey: '');

      expect(tokenizer.isSimulated, isTrue);
      expect(await tokenizer.tokenize(_approvedCard), 'sim_4111111111111111');
    });

    test('con llave pública pide el token a Culqi sin el JWT de Edifika', () async {
      final adapter = FakeHttpAdapter({
        'POST /v2/tokens': const FakeRoute(201, {'object': 'token', 'id': 'tkn_test_abc'}),
      });
      final tokenizer = CulqiCardTokenizer(
        publicKey: 'pk_test_123',
        tokensUrl: 'https://secure.culqi.test/v2/tokens',
        dio: Dio()..httpClientAdapter = adapter,
      );

      expect(await tokenizer.tokenize(_approvedCard), 'tkn_test_abc');
      final request = adapter.requests.single;
      expect(request.headers['Authorization'], 'Bearer pk_test_123');
      expect(request.data, {
        'card_number': '4111111111111111',
        'cvv': '123',
        'expiration_month': '12',
        'expiration_year': '2030',
        'email': 'resident@edifika.com',
      });
    });

    test('el user_message de Culqi llega al residente', () async {
      final adapter = FakeHttpAdapter({
        'POST /v2/tokens': const FakeRoute(400, {'object': 'error', 'user_message': 'El número de tarjeta es inválido.'}),
      });
      final tokenizer = CulqiCardTokenizer(
        publicKey: 'pk_test_123',
        tokensUrl: 'https://secure.culqi.test/v2/tokens',
        dio: Dio()..httpClientAdapter = adapter,
      );

      await expectLater(
        tokenizer.tokenize(_approvedCard),
        throwsA(isA<ApiException>().having((e) => e.message, 'message', 'El número de tarjeta es inválido.')),
      );
    });
  });

  group('PaymentsRepository.payDebt', () {
    test('POST /payments con Idempotency-Key y sin monto', () async {
      final adapter = FakeHttpAdapter({
        'POST /api/v1/payments': const FakeRoute(201, {
          'id': 15, 'debtId': 1, 'userId': 2, 'amount': 850.0, 'currency': 'PEN', //
          'paymentDate': '2026-11-10T15:00:00.000+00:00', 'paymentMethod': 'CULQI', 'status': 'CONFIRMED',
        }),
      });
      final dio = createApiClient(session: MemorySessionStorage(), onUnauthorized: () {}, baseUrl: 'http://test/api/v1')
        ..httpClientAdapter = adapter;

      final payment = await PaymentsRepositoryImpl(dio)
          .payDebt(debtId: 1, method: PaymentMethod.culqi, idempotencyKey: 'key-1', culqiToken: 'sim_4111111111111111');

      expect(payment.isConfirmed, isTrue);
      final request = adapter.requests.single;
      expect(request.headers['Idempotency-Key'], 'key-1');
      expect(request.data, {'debtId': 1, 'paymentMethod': 'CULQI', 'culqiToken': 'sim_4111111111111111'});
    });

    test('voucher no envía token', () async {
      final adapter = FakeHttpAdapter({
        'POST /api/v1/payments': const FakeRoute(201, {
          'id': 16, 'debtId': 1, 'userId': 2, 'amount': 850.0, 'paymentDate': null, 'paymentMethod': 'VOUCHER', 'status': 'REGISTERED',
        }),
      });
      final dio = createApiClient(session: MemorySessionStorage(), onUnauthorized: () {}, baseUrl: 'http://test/api/v1')
        ..httpClientAdapter = adapter;

      final payment = await PaymentsRepositoryImpl(dio).payDebt(debtId: 1, method: PaymentMethod.voucher, idempotencyKey: 'k');

      expect(payment.isInReview, isTrue);
      expect(adapter.requests.single.data, {'debtId': 1, 'paymentMethod': 'VOUCHER'});
    });
  });

  group('PayDebtCubit', () {
    late MockPaymentsRepository payments;
    late _MockTokenizer tokenizer;
    late List<String> keys;

    PayDebtCubit build() {
      var n = 0;
      return PayDebtCubit(
        payments,
        tokenizer,
        debt: debt(),
        now: () => DateTime(2026, 11, 10),
        newIdempotencyKey: () => 'key-${++n}',
      );
    }

    void stubPay(Future<Payment> Function() answer) {
      when(() => payments.payDebt(
            debtId: any(named: 'debtId'),
            method: any(named: 'method'),
            idempotencyKey: any(named: 'idempotencyKey'),
            culqiToken: any(named: 'culqiToken'),
          )).thenAnswer((inv) {
        keys.add(inv.namedArguments[#idempotencyKey] as String);
        return answer();
      });
    }

    setUp(() {
      payments = MockPaymentsRepository();
      tokenizer = _MockTokenizer();
      keys = [];
      when(() => tokenizer.isSimulated).thenReturn(true);
      when(() => tokenizer.tokenize(any())).thenAnswer((inv) async => 'sim_${(inv.positionalArguments.first as CardData).number}');
    });

    setUpAll(() => registerFallbackValue(_approvedCard));

    test('pago con tarjeta aprobado termina el flujo', () async {
      stubPay(() async => _payment('CONFIRMED', date: '2026-11-10'));
      final cubit = build();

      await cubit.submit(card: _approvedCard);

      expect(cubit.state.finished, isTrue);
      expect(cubit.state.result?.isConfirmed, isTrue);
      verify(() => payments.payDebt(debtId: 1, method: PaymentMethod.culqi, idempotencyKey: 'key-1', culqiToken: 'sim_4111111111111111'))
          .called(1);
    });

    test('tarjeta inválida no llama al servidor', () async {
      final cubit = build();

      await cubit.submit(card: const CardData(number: '123', cvv: '1', expirationMonth: 1, expirationYear: 2030, email: 'a@b.c'));

      expect(cubit.state.error, contains('número'));
      verifyNever(() => tokenizer.tokenize(any()));
    });

    test('rechazo: muestra el mensaje y el reintento usa otra clave', () async {
      stubPay(() async => _payment('REJECTED', message: 'La tarjeta no tiene fondos suficientes.'));
      final cubit = build();

      await cubit.submit(card: _approvedCard);
      expect(cubit.state.finished, isFalse);
      expect(cubit.state.result?.declineMessage, 'La tarjeta no tiene fondos suficientes.');

      await cubit.submit(card: _approvedCard);
      expect(keys, ['key-1', 'key-2']);
    });

    test('timeout: el reintento reutiliza la clave (no cobra dos veces)', () async {
      var calls = 0;
      stubPay(() async {
        calls++;
        if (calls == 1) throw const ApiException(ApiErrorKind.timeout, 'timeout');
        return _payment('CONFIRMED', date: '2026-11-10');
      });
      final cubit = build();

      await cubit.submit(card: _approvedCard);
      expect(cubit.state.error, contains('no se cobrará dos veces'));
      await cubit.submit(card: _approvedCard);

      expect(keys, ['key-1', 'key-1']);
      expect(cubit.state.finished, isTrue);
    });

    test('deuda con pago en proceso (409)', () async {
      stubPay(() async => throw const ApiException(ApiErrorKind.conflict, 'conflict', statusCode: 409));
      final cubit = build();

      await cubit.submit(card: _approvedCard);

      expect(cubit.state.error, 'Esta deuda ya tiene un pago en proceso o confirmado.');
    });

    test('voucher queda en revisión sin tokenizar', () async {
      stubPay(() async => _payment('REGISTERED'));
      final cubit = build()..selectMethod(PaymentMethod.voucher);

      await cubit.submit();

      expect(cubit.state.finished, isTrue);
      expect(cubit.state.result?.isInReview, isTrue);
      verifyNever(() => tokenizer.tokenize(any()));
    });
  });
}
