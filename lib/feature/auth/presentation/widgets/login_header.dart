import 'package:flutter/material.dart';
import 'package:hrms/core/theme/app_images.dart';
import 'package:hrms/core/theme/app_text_styles.dart';

import 'package:hrms/core/utils/media_query_values.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final h = context.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Text('Welcome Back', style: AppTextStyles.welcomeBack),
        SizedBox(height: h * 0.01),
        const Text(
          'Hello there, sign in to continue',
          style: AppTextStyles.signInPrompt,
        ),
        SizedBox(height: h * 0.02),
        Image.asset(AppImages.illustrationlogo, height: h * 0.2),
      ],
    );
  }
}
