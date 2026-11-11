import 'dart:async';

/// Mensaje push recibido con la app abierta.
class PushMessage {
  const PushMessage({this.title, this.body});

  final String? title;
  final String? body;
}

/// Canal de notificaciones push del teléfono (FCM en producción).
abstract class PushMessaging {
  /// Pide permiso de notificaciones (Android 13+). `false` si se negó.
  Future<bool> requestPermission();

  /// Token del dispositivo, o `null` si no hay (sin permiso / sin Play Services).
  Future<String?> getToken();

  /// Firebase rota el token de vez en cuando: hay que volver a registrarlo.
  Stream<String> get onTokenRefresh;

  /// Mensajes que llegan con la app en primer plano (FCM no los muestra solo).
  Stream<PushMessage> get onForegroundMessage;
}

/// Sin proyecto de Firebase configurado: no hay push.
class DisabledPushMessaging implements PushMessaging {
  const DisabledPushMessaging();

  @override
  Future<bool> requestPermission() async => false;

  @override
  Future<String?> getToken() async => null;

  @override
  Stream<String> get onTokenRefresh => const Stream.empty();

  @override
  Stream<PushMessage> get onForegroundMessage => const Stream.empty();
}
