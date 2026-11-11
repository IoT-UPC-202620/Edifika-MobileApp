import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../core/events/data_changes.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/push/push_messaging.dart';
import '../domain/device_tokens_repository.dart';

/// Registra el token push del teléfono para el usuario con sesión y lo
/// mantiene al día. Un mensaje recibido en primer plano emite
/// [DataChanges] para que Inicio y la bandeja se recarguen.
class PushRegistration {
  PushRegistration({
    required PushMessaging push,
    required DeviceTokensRepository tokens,
    required DataChanges changes,
  })  : _push = push,
        _tokens = tokens,
        _changes = changes;

  final PushMessaging _push;
  final DeviceTokensRepository _tokens;
  final DataChanges _changes;

  StreamSubscription<String>? _refreshSub;
  StreamSubscription<PushMessage>? _messageSub;
  int? _userId;

  /// Mensajes en primer plano, para mostrarlos en la UI.
  final _foreground = StreamController<PushMessage>.broadcast();
  Stream<PushMessage> get foregroundMessages => _foreground.stream;

  /// Llamar al iniciar sesión. Nunca lanza: el push es opcional.
  Future<void> start(int userId) async {
    if (_userId == userId) return;
    await stop();
    _userId = userId;
    try {
      if (!await _push.requestPermission()) return;
      final token = await _push.getToken();
      if (token != null && token.isNotEmpty) await _register(userId, token);
      _refreshSub = _push.onTokenRefresh.listen((token) => _register(userId, token));
      _messageSub = _push.onForegroundMessage.listen((message) {
        _changes.notify();
        _foreground.add(message);
      });
    } catch (error) {
      debugPrint('[push] no se pudo activar: $error');
    }
  }

  /// Llamar al cerrar sesión.
  Future<void> stop() async {
    if (_userId == null && _refreshSub == null) return;
    _userId = null;
    await _refreshSub?.cancel();
    await _messageSub?.cancel();
    _refreshSub = null;
    _messageSub = null;
  }

  Future<void> _register(int userId, String token) async {
    try {
      await _tokens.register(userId: userId, token: token);
    } on ApiException catch (error) {
      debugPrint('[push] no se pudo registrar el token: ${error.message}');
    }
  }

  Future<void> dispose() async {
    await stop();
    await _foreground.close();
  }
}
