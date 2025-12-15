import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/core/routes/app_routes.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_state.dart';
import 'package:hrms/feature/auth/presentation/pages/login_view.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (prev, curr) =>
          prev.isAuthenticated != curr.isAuthenticated ||
          prev.error != curr.error,
      listener: (context, state) {
        // ❗ SUCCESS
        if (state.isAuthenticated) {
          Navigator.pushReplacementNamed(context, AppRoutes.home);
        }

        // ❗ ERROR
        if (state.error != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.error!)));
        }
      },
      child: const LoginView(),
    );
  }
}
