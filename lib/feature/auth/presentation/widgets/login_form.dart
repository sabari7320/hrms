import 'package:flutter/material.dart';
import 'package:hrms/core/theme/app_text_styles.dart';

import 'package:hrms/core/utils/media_query_values.dart';
import 'package:hrms/core/widgets/input.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final h = context.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label('Email'),
        const InputField(hint: 'Enter your email', icon: Icons.email_outlined),

        SizedBox(height: h * 0.025),

        label('Password'),
        const InputField(
          hint: 'Enter password',
          icon: Icons.more,
          obscure: true,
        ),

        SizedBox(height: h * 0.025),

        label('Property Code'),
        const InputField(
          hint: 'Enter Property Code',
          icon: Icons.more_horiz,
          obscure: true,
        ),

        SizedBox(height: h * 0.05),

        SizedBox(
          height: 50,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0A2E8A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Log In', style: AppTextStyles.loginText),
          ),
        ),
      ],
    );
  }

  Widget label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text(
            text,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.black87,
            ),
          ),

          Text(
            '*',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
