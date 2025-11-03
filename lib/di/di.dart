import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';
import 'package:talker_flutter/talker_flutter.dart';

import '../repositories/auth_repository.dart';
import '../repositories/temp_codes_repository.dart';
import '../repositories/texts_repository.dart';
import '../repositories/user_repository.dart';
import '../routing/app_router.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  getIt.registerFactory<OrganizerConfig>(() => const OrganizerConfig(5));

  /// Настройка логгера
  getIt.registerSingleton<Talker>(_setupTalker());

  /// Настройка навигации
  getIt.registerSingleton<RootStackRouter>(AppRouter());

  /// Настройка защищённого хранилища
  getIt.registerSingleton<FlutterSecureStorage>(const FlutterSecureStorage());

  /// Настройка Dio
  getIt.registerSingleton<Dio>(_setupDio(getIt<Talker>()));

  /// Настройка репозиториев
  getIt.registerSingleton<AuthRepository>(AuthRepository(getIt<Dio>()));
  getIt.registerSingleton<TextsRepository>(TextsRepository(getIt<Dio>()));
  getIt.registerSingleton<UserRepository>(UserRepository(getIt<Dio>()));
  getIt.registerSingleton<TempCodesRepository>(
    TempCodesRepository(getIt<Dio>()),
  );
}

Talker _setupTalker() {
  final talker = TalkerFlutter.init(
    settings: TalkerSettings(
      colors: {TalkerLogType.verbose.key: AnsiPen()..yellow()},
    ),
  );

  return talker;
}

Dio _setupDio(Talker talker) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.1.35:8000/api/v1',
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  dio.interceptors.addAll([
    TalkerDioLogger(
      talker: talker,
      settings: const TalkerDioLoggerSettings(printRequestHeaders: true),
    ),
  ]);

  return dio;
}

class OrganizerConfig {
  final int id;
  const OrganizerConfig(this.id);
}
