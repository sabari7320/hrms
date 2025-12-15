import 'package:flutter/material.dart';
import 'package:hrms/core/theme/app_colors.dart';
import 'package:hrms/core/utils/media_query_values.dart';
import 'package:hrms/feature/auth/presentation/widgets/login_form.dart';
import 'package:hrms/feature/auth/presentation/widgets/login_header.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final h = context.height;
    final w = context.width;

    return Scaffold(
      body: Stack(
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
              padding: EdgeInsets.only(top: h * 0.12),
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
                      Center(child: const LoginHeader()),
                      SizedBox(height: h * 0.04),
                      const LoginForm(),

                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
