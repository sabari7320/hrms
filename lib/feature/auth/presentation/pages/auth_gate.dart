import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_event.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_state.dart';
import 'package:hrms/feature/auth/presentation/pages/login_page.dart';
//import 'package:hrms/feature/auth/presentation/pages/home_page.dart';
import 'package:hrms/feature/auth/presentation/pages/splash_page.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AppStarted());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state.isLoading) return const SplashPage();
        //if (state.isAuthenticated) return const HomePage();
        return const LoginPage();
      },
    );
  }
}
