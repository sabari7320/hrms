import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

import 'package:hrms/core/network/auth_interceptor.dart';
import 'package:hrms/core/permission/permissio_service.dart';
import 'package:hrms/core/session/session_manager.dart';
import 'package:hrms/core/storage/secure_storage_service.dart';
import 'package:hrms/feature/attendance/data/dataresources/attendance_api.dart';
import 'package:hrms/feature/attendance/data/repository/attendance_repo_impl.dart';
import 'package:hrms/feature/attendance/domain/repository/attendance_repository.dart';
import 'package:hrms/feature/attendance/domain/usecase/attendance_usecase.dart';
import 'package:hrms/feature/attendance/presentation/bloc/bloc/attendance_bloc.dart';

import 'package:hrms/feature/auth/data/data_sources/auth_api.dart';
import 'package:hrms/feature/auth/data/repository/auth_repository_impl.dart';
import 'package:hrms/feature/auth/domain/repositories/auth_repository.dart';
import 'package:hrms/feature/auth/domain/usecase/login_usecase.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:hrms/feature/dashboard/dataresources/data/dashboard_api.dart';
import 'package:hrms/feature/dashboard/dataresources/repository/dashboard_repo_impl.dart';
import 'package:hrms/feature/dashboard/domain/repository/dashboard_repository.dart';
import 'package:hrms/feature/dashboard/domain/usecase/get_attendance_count_usecase.dart';
import 'package:hrms/feature/dashboard/domain/usecase/get_documents_usecase.dart';
import 'package:hrms/feature/dashboard/presentation/bloc/bloc/dashboard_bloc.dart';
import 'package:hrms/feature/home/presentation/bloc/bloc/home_bloc.dart';
import 'package:hrms/feature/leave/data/dataresources/leave_api.dart';
import 'package:hrms/feature/leave/data/repository/leave_repo_impl.dart';
import 'package:hrms/feature/leave/domain/repository/leave_repository.dart';
import 'package:hrms/feature/leave/domain/usecase/get_leave_history_usecase.dart';
import 'package:hrms/feature/leave/domain/usecase/get_levetype_usecase.dart';
import 'package:hrms/feature/leave/domain/usecase/leave_usecase.dart';
import 'package:hrms/feature/leave/presentation/bloc/bloc/apply_leave_bloc.dart';
import 'package:hrms/feature/profile/data/datasources/em_profile_api.dart';
import 'package:hrms/feature/profile/data/repository/employee_repo_impl.dart';
import 'package:hrms/feature/profile/domain/repository/employee_repository.dart';
import 'package:hrms/feature/profile/domain/useccase/employee_usecase.dart';
import 'package:hrms/feature/profile/presentation/bloc/bloc/profile_bloc.dart';
import 'package:hrms/feature/punch/data/dataresources/punch_api.dart';
import 'package:hrms/feature/punch/data/repository/punch_repo_impl.dart';
import 'package:hrms/feature/punch/domain/repository/punch_repository.dart';
import 'package:hrms/feature/punch/domain/usecase/punch_usecase.dart';
import 'package:hrms/feature/punch/presentation/bloc/bloc/punch_bloc.dart';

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
   * PERMISSION SERVICE
   * ======================= */
  sl.registerLazySingleton(() => PermissionService());

  /* =======================
   * DIO (NO INTERCEPTOR YET)
   * ======================= */
  sl.registerLazySingleton(
    () => Dio(
      BaseOptions(
        baseUrl: 'https://eckw4okoo00oggoksocgg4c4.82.29.160.6.sslip.io/api',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    ),
  );

  /* =======================
   * API
   * ======================= */
  sl.registerLazySingleton<AuthApi>(() => AuthApi(sl<Dio>()));
  sl.registerLazySingleton<DashboardApi>(() => DashboardApi(sl<Dio>()));
  sl.registerLazySingleton<EmployeeApi>(() => EmployeeApi(sl<Dio>()));
  sl.registerLazySingleton<AttendanceApi>(() => AttendanceApi(sl<Dio>()));
  sl.registerLazySingleton<LeaveApi>(() => LeaveApi(sl<Dio>()));
  sl.registerLazySingleton<PunchApi>(() => PunchApi(sl<Dio>()));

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

  sl.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(sl<DashboardApi>()),
  );

  sl.registerLazySingleton<EmployeeRepository>(
    () => EmployeeRepositoryImpl(sl<EmployeeApi>()),
  );
  sl.registerLazySingleton<LeaveRepository>(
    () => LeaveRepositoryImpl(sl<LeaveApi>()),
  );
  sl.registerLazySingleton<AttendanceRepository>(
    () => AttendanceRepositoryImpl(sl<AttendanceApi>()),
  );
  sl.registerLazySingleton<PunchRepository>(
    () => PunchRepositoryImpl(sl<PunchApi>()),
  );

  /* =======================
   * USE CASE
   * ======================= */
  sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(
    () => GetDashboardDocumentsUseCase(sl<DashboardRepository>()),
  );
  sl.registerLazySingleton(
    () => GetAttendanceCountsUseCase(sl<DashboardRepository>()),
  );
  sl.registerLazySingleton(() => GetEmployeeDetails(sl<EmployeeRepository>()));

  sl.registerLazySingleton(
    () => GetTodayAttendanceUseCase(sl<AttendanceRepository>()),
  );
  sl.registerLazySingleton(() => ApplyLeaveUseCase(sl<LeaveRepository>()));
  sl.registerLazySingleton(() => GetLeaveTypesUseCase(sl<LeaveRepository>()));
  sl.registerLazySingleton(() => GetLeaveHistoryUseCase(sl<LeaveRepository>()));

  sl.registerLazySingleton(() => GetPunchHistoryUseCase(sl<PunchRepository>()));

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

  sl.registerLazySingleton(() => HomeBloc());

  sl.registerFactory(
    () => DashboardBloc(
      permissionService: sl<PermissionService>(),
      getAttendance: sl<GetAttendanceCountsUseCase>(),
      getDocuments: sl<GetDashboardDocumentsUseCase>(),
    ),
  );

  sl.registerFactory(
    () => ProfileBloc(getEmployeeDetails: sl<GetEmployeeDetails>()),
  );

  sl.registerFactory(() => AttendanceBloc(sl<GetTodayAttendanceUseCase>()));

  sl.registerFactory(
    () => ApplyLeaveBloc(
      sl<ApplyLeaveUseCase>(),
      sl<GetLeaveTypesUseCase>(),
      sl<GetLeaveHistoryUseCase>(),
    ),
  );

  sl.registerFactory(() => PunchBloc(sl<GetPunchHistoryUseCase>()));
}
