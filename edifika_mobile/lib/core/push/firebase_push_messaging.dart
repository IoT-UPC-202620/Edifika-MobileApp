import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import '../config/app_config.dart';
import 'push_messaging.dart';

/// FCM. El microservicio Notification envía el push al token registrado en
/// `POST /device-tokens` cada vez que crea una notificación para el usuario.
class FirebasePushMessaging implements PushMessaging {
  FirebasePushMessaging._();

  /// Inicializa Firebase con las opciones de [AppConfig] (sin
  /// `google-services.json`). Si no está configurado o falla, devuelve
  /// [DisabledPushMessaging]: la app no depende del push para funcionar.
  static Future<PushMessaging> initialize() async {
    if (!AppConfig.pushEnabled) return const DisabledPushMessaging();
    try {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: AppConfig.firebaseApiKey,
          appId: AppConfig.firebaseAppId,
          messagingSenderId: AppConfig.firebaseMessagingSenderId,
          projectId: AppConfig.firebaseProjectId,
        ),
      );
      return FirebasePushMessaging._();
    } catch (error) {
      debugPrint('[push] Firebase no disponible: $error');
      return const DisabledPushMessaging();
    }
  }

  FirebaseMessaging get _messaging => FirebaseMessaging.instance;

  @override
  Future<bool> requestPermission() async {
    final settings = await _messaging.requestPermission();
    return settings.authorizationStatus == AuthorizationStatus.authorized ||
        settings.authorizationStatus == AuthorizationStatus.provisional;
  }

  // firebase_messaging 17 propone register()/onRegistered, que entregan el
  // Firebase Installation ID para "direct send". El microservicio Notification
  // envía con el Admin SDK `Message.setToken(...)`, que espera el token de
  // registro clásico: se mantiene getToken/onTokenRefresh hasta migrar ambos lados.
  @override
  // ignore: deprecated_member_use
  Future<String?> getToken() => _messaging.getToken();

  @override
  // ignore: deprecated_member_use
  Stream<String> get onTokenRefresh => _messaging.onTokenRefresh;

  @override
  Stream<PushMessage> get onForegroundMessage => FirebaseMessaging.onMessage.map(
        (message) => PushMessage(title: message.notification?.title, body: message.notification?.body),
      );
}
