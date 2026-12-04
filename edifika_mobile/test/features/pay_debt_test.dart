import 'package:dio/dio.dart';
import 'package:edifika_mobile/core/network/api_client.dart';
import 'package:edifika_mobile/core/network/api_exception.dart';
import 'package:edifika_mobile/core/theme/app_theme.dart';
import 'package:edifika_mobile/features/auth/presentation/session_cubit.dart';
import 'package:edifika_mobile/features/payments/data/culqi_tokenizer.dart';
import 'package:edifika_mobile/features/payments/data/payments_repository_impl.dart';
import 'package:edifika_mobile/features/payments/domain/payment_method.dart';
import 'package:edifika_mobile/features/payments/domain/payment_result.dart';
import 'package:edifika_mobile/features/payments/domain/payments_repository.dart';
import 'package:edifika_mobile/features/payments/presentation/pay_debt_screen.dart';
import 'package:edifika_mobile/features/residential/domain/my_residence.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fake_http_adapter.dart';
import '../helpers/fakes.dart';
import '../helpers/memory_session_storage.dart';

Dio _api(FakeHttpAdapter adapter) =>
    createApiClient(session: MemorySessionStorage(), onUnauthorized: () {}, baseUrl: 'http://test/api/v1')
      ..httpClientAdapter = adapter;

void main() {
  setUpAll(() {
    initializeDateFormatting('es');
    registerFallbackValue(PaymentMethod.culqi);
  });

  group('CulqiTokenizer', () {
    test('sin llave pública usa el token simulado sim_<número> y no llama a Culqi', () async {
      final adapter = FakeHttpAdapter({});
      final tokenizer = CulqiTokenizer(publicKey: '', dio: Dio()..httpClientAdapter = adapter);

      expect(tokenizer.isSimulated, isTrue);
      expect(
        await tokenizer.createToken(
          cardNumber: '4111111111111111',
          cvv: '123',
          expirationMonth: 12,
          expirationYear: 2030,
          email: 'resident@edifika.com',
        ),
        'sim_4111111111111111',
      );
      expect(adapter.requests, isEmpty);
    });

    test('una llave que no es pública sigue bloqueando el pago con tarjeta', () async {
      final tokenizer = CulqiTokenizer(publicKey: 'sk_test_no');

      expect(tokenizer.isSimulated, isFalse);
      await expectLater(
        tokenizer.createToken(
          cardNumber: '4111111111111111',
          cvv: '123',
          expirationMonth: 12,
          expirationYear: 2030,
          email: 'resident@edifika.com',
        ),
        throwsA(isA<CulqiTokenException>()),
      );
    });
  });

  group('PaymentsRepository.payDebt', () {
    test('tarjeta: POST /payments con Idempotency-Key, token y sin monto', () async {
      final adapter = FakeHttpAdapter({
        'POST /api/v1/payments': const FakeRoute(201, {
          'id': 15, 'debtId': 1, 'userId': 2, 'amount': 850.0, 'currency': 'PEN', //
          'paymentDate': '2026-11-10T15:00:00.000+00:00', 'paymentMethod': 'CULQI', 'status': 'CONFIRMED',
        }),
      });

      final payment = await PaymentsRepositoryImpl(_api(adapter))
          .payDebt(debtId: 1, idempotencyKey: 'key-1', culqiToken: 'sim_4111111111111111');

      expect(payment.isConfirmed, isTrue);
      final request = adapter.requests.single;
      expect(request.headers['Idempotency-Key'], 'key-1');
      expect(request.data, {'debtId': 1, 'paymentMethod': 'CULQI', 'culqiToken': 'sim_4111111111111111'});
    });

    test('voucher no envía token', () async {
      final adapter = FakeHttpAdapter({
        'POST /api/v1/payments': const FakeRoute(201, {
          'id': 16, 'debtId': 1, 'userId': 2, 'amount': 850.0, 'paymentDate': null, //
          'paymentMethod': 'VOUCHER', 'status': 'REGISTERED',
        }),
      });

      final payment =
          await PaymentsRepositoryImpl(_api(adapter)).payDebt(debtId: 1, method: PaymentMethod.voucher, idempotencyKey: 'k');

      expect(payment.status, 'REGISTERED');
      expect(adapter.requests.single.data, {'debtId': 1, 'paymentMethod': 'VOUCHER'});
    });
  });

  group('PayDebtScreen', () {
    late MockPaymentsRepository payments;

    Future<void> pump(WidgetTester tester) async {
      final residential = MockResidentialRepository();
      when(() => residential.getBuilding(1)).thenAnswer((_) async => building);
      when(() => residential.getMyResidence()).thenAnswer((_) async => const MyResidence(
            buildingId: 1,
            buildingName: 'Edificio Los Olivos',
            unitId: 2,
            unitNumber: 102,
            relationType: 'OWNER',
          ));
      when(() => residential.getUnit(2)).thenAnswer((_) async => unit);
      final session = SessionCubit(auth: MockAuthRepository(), residential: residential, sessionExpired: const Stream.empty());
      await session.signedIn(tenant);

      await tester.pumpWidget(
        RepositoryProvider<PaymentsRepository>.value(
          value: payments,
          child: BlocProvider.value(
            value: session,
            child: MaterialApp(
              theme: AppTheme.light(),
              home: PayDebtScreen(
                args: PayDebtArgs(debt: debt(id: 1, amount: 180, due: '2030-01-31')),
                tokenizer: CulqiTokenizer(publicKey: ''),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    setUp(() => payments = MockPaymentsRepository());

    testWidgets('sin llave Culqi avisa que es modo de prueba', (tester) async {
      await pump(tester);
      expect(find.text('Modo de prueba'), findsOneWidget);
    });

    testWidgets('voucher: no pide tarjeta, registra el pago y queda en revisión', (tester) async {
      when(() => payments.payDebt(
            debtId: 1,
            idempotencyKey: any(named: 'idempotencyKey'),
            method: PaymentMethod.voucher,
            culqiToken: null,
          )).thenAnswer((_) async => const PaymentResult(id: 16, debtId: 1, amount: 180, currency: 'PEN', status: 'REGISTERED'));

      await pump(tester);
      await tester.tap(find.text('Voucher'));
      await tester.pumpAndSettle();
      expect(find.text('Número de tarjeta'), findsNothing);

      await tester.tap(find.textContaining('Registrar pago'));
      await tester.pumpAndSettle();

      expect(find.text('Pago registrado'), findsOneWidget);
      expect(find.textContaining('validará tu voucher'), findsOneWidget);
    });

    testWidgets('deuda con un pago en proceso (409) lo explica', (tester) async {
      when(() => payments.payDebt(
            debtId: 1,
            idempotencyKey: any(named: 'idempotencyKey'),
            method: PaymentMethod.transfer,
            culqiToken: null,
          )).thenThrow(const ApiException(ApiErrorKind.conflict, 'Conflict', statusCode: 409));

      await pump(tester);
      await tester.tap(find.text('Transf.'));
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('Registrar pago'));
      await tester.pumpAndSettle();

      expect(find.text('Esta deuda ya tiene un pago en proceso o confirmado.'), findsOneWidget);
    });
  });
}
