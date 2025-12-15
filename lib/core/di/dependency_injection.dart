import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:hrms/core/network/auth_interceptor.dart';
import 'package:hrms/core/network/dio_client.dart';
import 'package:hrms/core/storage/secure_storage_service.dart';
import 'package:hrms/feature/auth/data/data_sources/auth_api.dart';
import 'package:hrms/feature/auth/data/repository/auth_repository_impl.dart';
import 'package:hrms/feature/auth/domain/repositories/auth_repository.dart';
import 'package:hrms/feature/auth/domain/usecase/login_usecase.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // 🔐 Storage
  sl.registerLazySingleton(() => const FlutterSecureStorage());
  sl.registerLazySingleton(() => SecureStorageService(sl()));

  // 🌐 Interceptor
  sl.registerLazySingleton(() => AuthInterceptor(sl<SecureStorageService>()));

  // 🌐 Dio client
  sl.registerLazySingleton(() => DioClient(sl<AuthInterceptor>()));

  // 🌐 API
  sl.registerLazySingleton<AuthApi>(() => AuthApi(sl<DioClient>().dio));

  // 📦 Repository
  // sl.registerLazySingleton<AuthRepository>(
  //   () => AuthRepositoryImpl(
  //     sl<AuthApi>(),
  //     sl<SecureStorageService>(), // ← IMPORTANT
  //   ),
  // );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthApi>()),
  );

  // 🧠 UseCase
  sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));

  // 🎯 Bloc
  sl.registerFactory(
    () => AuthBloc(sl<LoginUseCase>(), sl<SecureStorageService>()),
  );
}
