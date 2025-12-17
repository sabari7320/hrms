import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import 'package:hrms/core/network/auth_interceptor.dart';
import 'package:hrms/core/session/session_manager.dart';
import 'package:hrms/core/storage/secure_storage_service.dart';

import 'package:hrms/feature/auth/data/data_sources/auth_api.dart';
import 'package:hrms/feature/auth/data/repository/auth_repository_impl.dart';
import 'package:hrms/feature/auth/domain/repositories/auth_repository.dart';
import 'package:hrms/feature/auth/domain/usecase/login_usecase.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:hrms/feature/home/presentation/bloc/bloc/home_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  /* =======================
   * STORAGE
   * ======================= */
  sl.registerLazySingleton(() => const FlutterSecureStorage());
  sl.registerLazySingleton(() => SecureStorageService(sl()));

  /* =======================
   * SESSION
   * ======================= */
  sl.registerLazySingleton(() => AuthSessionManager());

  /* =======================
   * DIO (NO INTERCEPTOR YET)
   * ======================= */
  sl.registerLazySingleton(
    () => Dio(
      BaseOptions(
        baseUrl: 'https://hmca-api.hezee.co.in/api',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    ),
  );

  /* =======================
   * API
   * ======================= */
  sl.registerLazySingleton<AuthApi>(() => AuthApi(sl<Dio>()));

  /* =======================
   * INTERCEPTOR
   * ======================= */
  sl.registerLazySingleton(
    () => AuthInterceptor(
      sl<Dio>(),
      sl<SecureStorageService>(),
      sl<AuthApi>(),
      sl<AuthSessionManager>(),
    ),
  );

  // attach interceptor AFTER registration
  sl<Dio>().interceptors.add(sl<AuthInterceptor>());

  /* =======================
   * REPOSITORY
   * ======================= */
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthApi>()),
  );

  /* =======================
   * USE CASE
   * ======================= */
  sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));

  /* =======================
   * BLOC
   * ======================= */
  sl.registerFactory(
    () => AuthBloc(
      sl<LoginUseCase>(),
      sl<SecureStorageService>(),
      sl<AuthSessionManager>(),
    ),
  );

  /* =======================
   * HOME / NAVIGATION BLOC
   * ======================= */

  sl.registerLazySingleton(() => HomeBloc());
}
