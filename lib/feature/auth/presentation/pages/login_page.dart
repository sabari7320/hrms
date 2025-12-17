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
          prev.status != curr.status || prev.error != curr.error,
      listener: (context, state) {
        // // ✅ Navigate ONLY when auth succeeds
        // if (state.status == AuthStatus.authenticated) {
        //   Navigator.pushReplacementNamed(context, AppRoutes.home);
        //   return;
        // }

        // ❌ Show error ONCE per change
        if (state.error != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.error!),
                behavior: SnackBarBehavior.floating,
              ),
            );
        }
      },
      child: const LoginView(),
    );
  }
}
