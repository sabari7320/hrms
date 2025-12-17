import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_state.dart';
import 'package:hrms/feature/auth/presentation/pages/login_page.dart';
import 'package:hrms/feature/home/presentation/bloc/bloc/home_bloc.dart';
import 'package:hrms/feature/home/presentation/pages/home_page.dart';
import 'package:hrms/feature/auth/presentation/pages/splash_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        switch (state.status) {
          case AuthStatus.unknown:
            return const SplashPage();

          case AuthStatus.authenticated:
            print('Authenticated: Navigating to HomePage');
            return const HomePage();

          case AuthStatus.unauthenticated:
            return const LoginPage();
        }
      },
    );
  }
}
