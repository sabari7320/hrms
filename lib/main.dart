import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hrms/app.dart';

import 'package:hrms/core/di/dependency_injection.dart';
import 'package:hrms/core/network/bloc_observer.dart';
import 'package:hrms/feature/attendance/presentation/bloc/bloc/attendance_bloc.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_event.dart';
import 'package:hrms/feature/dashboard/presentation/bloc/bloc/dashboard_bloc.dart';

import 'package:hrms/feature/home/presentation/bloc/bloc/home_bloc.dart';
import 'package:hrms/feature/leave/presentation/bloc/bloc/apply_leave_bloc.dart';
import 'package:hrms/feature/profile/presentation/bloc/bloc/profile_bloc.dart';
import 'package:hrms/feature/punch/presentation/bloc/bloc/punch_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initDependencies();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp, // Lock to portrait up
    DeviceOrientation.portraitDown, // Also allow upside-down portrait
  ]);
  // Activate screenshot prevention
  // await FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
  Bloc.observer = SimpleBlocObserver();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => sl<AuthBloc>()..add(AppStarted()),
        ),
        BlocProvider(create: (context) => sl<HomeBloc>()),
        BlocProvider(create: (_) => sl<DashboardBloc>()),
        BlocProvider(create: (_) => sl<ProfileBloc>()),
        BlocProvider(create: (_) => sl<AttendanceBloc>()),
        BlocProvider(create: (_) => sl<PunchBloc>()),
        BlocProvider(create: (_) => sl<ApplyLeaveBloc>()),
      ],
      child: MyApp(),
    ),
  );
}
