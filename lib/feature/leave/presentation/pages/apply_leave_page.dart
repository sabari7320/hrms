import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/core/utils/snackbar_utils.dart';
import 'package:hrms/feature/leave/presentation/bloc/bloc/apply_leave_bloc.dart';
import 'package:hrms/feature/leave/presentation/widgets/leave_header.dart';
import 'package:hrms/feature/leave/presentation/widgets/leave_form_card.dart';
import 'package:hrms/feature/leave/presentation/widgets/leave_history_card.dart';
import 'package:hrms/feature/leave/presentation/widgets/leave_submit_button.dart';

// class ApplyLeavePage extends StatefulWidget {
//   const ApplyLeavePage({super.key});

//   @override
//   State<ApplyLeavePage> createState() => _ApplyLeavePageState();
// }

// class _ApplyLeavePageState extends State<ApplyLeavePage> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<ApplyLeaveBloc>().add(LoadLeaveTypes());
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F6FA),
//       body: Stack(
//         children: [
//           CustomScrollView(
//             slivers: [
//               const SliverToBoxAdapter(child: LeaveHeader()),
//               const SliverPadding(
//                 padding: EdgeInsets.all(16),
//                 sliver: SliverToBoxAdapter(child: LeaveFormCard()),
//               ),
//               const SliverPadding(
//                 padding: EdgeInsets.fromLTRB(16, 0, 16, 120),
//                 sliver: SliverToBoxAdapter(child: LeaveHistoryCard()),
//               ),
//             ],
//           ),

//           LeaveSubmitButton(),
//         ],
//       ),
//     );
//   }
// }

class ApplyLeavePage extends StatefulWidget {
  const ApplyLeavePage({super.key});

  @override
  State<ApplyLeavePage> createState() => _ApplyLeavePageState();
}

class _ApplyLeavePageState extends State<ApplyLeavePage> {
  @override
  void initState() {
    super.initState();
    context.read<ApplyLeaveBloc>().add(LoadLeaveTypes());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ApplyLeaveBloc, ApplyLeaveState>(
      listenWhen: (previous, current) =>
          previous.error != current.error ||
          previous.submitSuccess != current.submitSuccess,
      listener: (context, state) {
        if (state.submitSuccess) {
          SnackbarUtils.showSuccess(context, 'Leave applied successfully');
        }

        if (state.error != null) {
          SnackbarUtils.showError(context, state.error!);
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F6FA),
        body: Stack(
          children: [
            CustomScrollView(
              slivers: [
                const SliverToBoxAdapter(child: LeaveHeader()),
                const SliverPadding(
                  padding: EdgeInsets.all(16),
                  sliver: SliverToBoxAdapter(child: LeaveFormCard()),
                ),
                const SliverPadding(
                  padding: EdgeInsets.fromLTRB(16, 0, 16, 120),
                  sliver: SliverToBoxAdapter(child: LeaveHistoryCard()),
                ),
              ],
            ),
            const LeaveSubmitButton(),
          ],
        ),
      ),
    );
  }
}
