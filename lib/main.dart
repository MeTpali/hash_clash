import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:talker_flutter/talker_flutter.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger_observer.dart';
import 'package:talker_riverpod_logger/talker_riverpod_logger_settings.dart';

import 'app.dart';
import 'core/theme/topg_theme.dart';
import 'di/di.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await TopG.init();

  configureDependencies();

  final talker = getIt<Talker>();

  FlutterError.onError = (details) =>
      talker.error('Ошибка в Flutter', details.exception, details.stack);

  PlatformDispatcher.instance.onError = (error, stack) {
    talker.error('Ошибка на уровне платформы', error, stack);
    return true;
  };

  talker.debug('Running app');

  runApp(
    ProviderScope(
      observers: [
        TalkerRiverpodObserver(
          talker: talker,
          settings: const TalkerRiverpodLoggerSettings(
            printProviderDisposed: true,
          ),
        ),
      ],
      child: const TopG(child: HashClashApp()),
    ),
  );
}
