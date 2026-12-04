import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'app/app.dart';
import 'app/app_dependencies.dart';
import 'core/push/firebase_push_messaging.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Intl.defaultLocale = 'es';
  await initializeDateFormatting('es');
  // Sin FIREBASE_* configurado devuelve un push desactivado.
  final push = await FirebasePushMessaging.initialize();
  runApp(EdifikaApp(dependencies: AppDependencies.create(push: push)));
}
