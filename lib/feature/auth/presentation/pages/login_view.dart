import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/core/theme/app_colors.dart';
import 'package:hrms/core/utils/media_query_values.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_state.dart';
import 'package:hrms/feature/auth/presentation/widgets/login_form.dart';
import 'package:hrms/feature/auth/presentation/widgets/login_header.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final h = context.height;
    final w = context.width;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: BlocBuilder<AuthBloc, AuthState>(
        buildWhen: (p, c) => p.isLoading != c.isLoading,
        builder: (context, state) {
          return Stack(
            children: [
              // 🔵 Background
              Container(
                height: h * 0.35,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.gradient1, AppColors.gradient2],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),

              // ⚪ Content
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    top: h * 0.12,
                    bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                  ),
                  child: Material(
                    color: AppColors.onPrimary,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * 0.06,
                        vertical: h * 0.04,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Center(child: LoginHeader()),
                          SizedBox(height: h * 0.04),

                          // 🔑 Form
                          LoginForm(isLoading: state.isLoading),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // ⏳ Global loading overlay (optional but recommended)
              if (state.isLoading)
                const Positioned.fill(
                  child: IgnorePointer(
                    child: ColoredBox(
                      color: Colors.black26,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
