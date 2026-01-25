import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/core/theme/app_text_styles.dart';
import 'package:hrms/core/utils/media_query_values.dart';
import 'package:hrms/core/widgets/input.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:hrms/feature/auth/presentation/bloc/auth_event.dart';

class LoginForm extends StatefulWidget {
  final bool isLoading;

  const LoginForm({super.key, required this.isLoading});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _propertyCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _propertyCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    print("Login form area");
    print(_emailCtrl.text);
    final email = _emailCtrl.text.trim();
    final password = _passwordCtrl.text;
    final propertyCode = _propertyCtrl.text.trim();

    if (email.isEmpty || password.isEmpty || propertyCode.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('All fields are required')));
      return;
    }
    print("Login form area");
    context.read<AuthBloc>().add(LoginRequested(email, password, propertyCode));
  }

  @override
  Widget build(BuildContext context) {
    final h = context.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label('Email'),
        InputField(
          controller: _emailCtrl,
          hint: 'Enter your email',
          icon: Icons.email_outlined,
          enabled: !widget.isLoading,
        ),

        SizedBox(height: h * 0.025),

        _label('Password'),
        InputField(
          controller: _passwordCtrl,
          hint: 'Enter password',
          icon: Icons.lock_outline,
          obscure: true,
          enabled: !widget.isLoading,
        ),

        SizedBox(height: h * 0.025),

        _label('Property Code'),
        InputField(
          controller: _propertyCtrl,
          hint: 'Enter Property Code',
          icon: Icons.business_outlined,
          enabled: !widget.isLoading,
        ),

        SizedBox(height: h * 0.05),

        SizedBox(
          height: 50,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: widget.isLoading ? null : _submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0A2E8A),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: widget.isLoading
                ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text('Log In', style: AppTextStyles.loginText),
          ),
        ),
      ],
    );
  }

  Widget _label(String text) {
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
          const Text(
            '*',
            style: TextStyle(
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
