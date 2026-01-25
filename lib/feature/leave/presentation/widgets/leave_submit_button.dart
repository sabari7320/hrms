import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/core/theme/app_colors.dart';
import 'package:hrms/core/theme/app_text_styles.dart';
import 'package:hrms/feature/leave/presentation/bloc/bloc/apply_leave_bloc.dart';

class LeaveSubmitButton extends StatelessWidget {
  const LeaveSubmitButton({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ApplyLeaveBloc, ApplyLeaveState>(
      builder: (context, state) {
        return Positioned(
          left: 16,
          right: 16,
          bottom: 24,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.gradient2,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: state.isSubmitting
                ? null
                : () => context.read<ApplyLeaveBloc>().add(LeaveSubmitted()),
            child: state.isSubmitting
                ? const CircularProgressIndicator()
                : const Text('Submit Leave', style: AppTextStyles.loginText),
          ),
        );
      },
    );
  }
}
