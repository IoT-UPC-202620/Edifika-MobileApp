import 'dart:async';

import 'package:edifika_mobile/core/events/data_changes.dart';
import 'package:edifika_mobile/core/network/api_client.dart';
import 'package:edifika_mobile/core/network/api_exception.dart';
import 'package:edifika_mobile/core/push/push_messaging.dart';
import 'package:edifika_mobile/features/notifications/data/device_tokens_repository_impl.dart';
import 'package:edifika_mobile/features/notifications/domain/device_tokens_repository.dart';
import 'package:edifika_mobile/features/notifications/presentation/push_registration.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/fake_http_adapter.dart';
import '../helpers/memory_session_storage.dart';

class _MockTokens extends Mock implements DeviceTokensRepository {}

class _FakePush implements PushMessaging {
  _FakePush({this.granted = true});

  final bool granted;
  final String token = 'fcm-token-1';
  final refresh = StreamController<String>.broadcast();
  final messages = StreamController<PushMessage>.broadcast();

  @override
  Future<bool> requestPermission() async => granted;

  @override
  Future<String?> getToken() async => token;

  @override
  Stream<String> get onTokenRefresh => refresh.stream;

  @override
  Stream<PushMessage> get onForegroundMessage => messages.stream;
}

void main() {
  late _MockTokens tokens;
  late DataChanges changes;

  setUp(() {
    tokens = _MockTokens();
    changes = DataChanges();
    when(() => tokens.register(userId: any(named: 'userId'), token: any(named: 'token'))).thenAnswer((_) async {});
  });

  test('POST /device-tokens con { userId, token }', () async {
    final adapter = FakeHttpAdapter({'POST /api/v1/device-tokens': const FakeRoute(201, {'id': 1, 'userId': 2, 'token': 't'})});
    final dio = createApiClient(session: MemorySessionStorage(), onUnauthorized: () {}, baseUrl: 'http://test/api/v1')
      ..httpClientAdapter = adapter;

    await DeviceTokensRepositoryImpl(dio).register(userId: 2, token: 'fcm-token-1');

    expect(adapter.requests.single.data, {'userId': 2, 'token': 'fcm-token-1'});
  });

  test('al iniciar sesión registra el token y también cuando rota', () async {
    final push = _FakePush();
    final registration = PushRegistration(push: push, tokens: tokens, changes: changes);

    await registration.start(2);
    push.refresh.add('fcm-token-2');
    await Future<void>.delayed(Duration.zero);

    verify(() => tokens.register(userId: 2, token: 'fcm-token-1')).called(1);
    verify(() => tokens.register(userId: 2, token: 'fcm-token-2')).called(1);
  });

  test('el mismo usuario no se registra dos veces; tras cerrar sesión deja de escuchar', () async {
    final push = _FakePush();
    final registration = PushRegistration(push: push, tokens: tokens, changes: changes);

    await registration.start(2);
    await registration.start(2);
    await registration.stop();
    push.refresh.add('fcm-token-3');
    await Future<void>.delayed(Duration.zero);

    verify(() => tokens.register(userId: 2, token: 'fcm-token-1')).called(1);
    verifyNever(() => tokens.register(userId: 2, token: 'fcm-token-3'));
  });

  test('sin permiso no registra nada', () async {
    final registration = PushRegistration(push: _FakePush(granted: false), tokens: tokens, changes: changes);

    await registration.start(2);

    verifyNever(() => tokens.register(userId: any(named: 'userId'), token: any(named: 'token')));
  });

  test('un error del servidor no rompe el inicio de sesión', () async {
    when(() => tokens.register(userId: any(named: 'userId'), token: any(named: 'token')))
        .thenThrow(const ApiException(ApiErrorKind.server, 'Error del servidor'));
    final registration = PushRegistration(push: _FakePush(), tokens: tokens, changes: changes);

    await expectLater(registration.start(2), completes);
  });

  test('un push en primer plano recarga los datos y se reenvía a la UI', () async {
    final push = _FakePush();
    final registration = PushRegistration(push: push, tokens: tokens, changes: changes);
    final reloads = <void>[];
    final sub = changes.stream.listen(reloads.add);
    final shown = <PushMessage>[];
    registration.foregroundMessages.listen(shown.add);

    await registration.start(2);
    push.messages.add(const PushMessage(title: 'Pago confirmado', body: 'Tu pago de S/ 850 fue confirmado.'));
    await Future<void>.delayed(Duration.zero);

    expect(reloads, hasLength(1));
    expect(shown.single.title, 'Pago confirmado');
    await sub.cancel();
  });

  test('push desactivado (sin Firebase) no hace nada', () async {
    final registration = PushRegistration(push: const DisabledPushMessaging(), tokens: tokens, changes: changes);

    await registration.start(2);

    verifyNever(() => tokens.register(userId: any(named: 'userId'), token: any(named: 'token')));
  });
}
