import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/app.dart';

import 'package:hrms/core/di/dependency_injection.dart';
import 'package:hrms/core/network/bloc_observer.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:hrms/feature/home/presentation/bloc/bloc/home_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initDependencies();
  Bloc.observer = SimpleBlocObserver(); // 👈 Add this
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (_) => sl<AuthBloc>()),
        BlocProvider(create: (context) => sl<HomeBloc>()),
      ],
      child: MyApp(),
    ),
  );
}
