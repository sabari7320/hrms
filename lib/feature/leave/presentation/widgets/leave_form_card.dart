import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/core/theme/app_images.dart';
import 'package:hrms/feature/leave/presentation/bloc/bloc/apply_leave_bloc.dart';

import 'package:hrms/feature/leave/presentation/widgets/forms/leave_date_filed.dart';
import 'package:hrms/feature/leave/presentation/widgets/forms/leave_dropdown.dart';
import 'package:hrms/feature/leave/presentation/widgets/forms/leave_text_field.dart';

// class LeaveFormCard extends StatelessWidget {
//   const LeaveFormCard({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Fill Leave Information',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 4),
//           const Text(
//             'Information about leave details',
//             style: TextStyle(color: Colors.grey),
//           ),
//           const SizedBox(height: 16),

//           const LeaveTextField(
//             label: 'Employee',
//             value: 'Jagan Hezee (HE030)',
//             enabled: false,
//           ),
//           LeaveDropdown<String>(
//             label: 'Leave Type',
//             hint: 'Select Type',
//             img: AppImages.leavetype,
//             value: null,
//             items: const [
//               DropdownMenuItem(value: 'sick', child: Text('Sick Leave')),
//               DropdownMenuItem(value: 'casual', child: Text('Casual Leave')),
//             ],
//             onChanged: (value) {},
//           ),
//           LeaveDropdown<String>(
//             label: 'Leave Duration',
//             hint: 'Select Duration',
//             img: AppImages.pad,
//             value: null,
//             items: const [
//               DropdownMenuItem(value: 'full', child: Text('Full Day')),
//               DropdownMenuItem(value: 'half_day', child: Text('Half Day')),
//             ],
//             onChanged: (value) {},
//           ),

//           const Row(
//             children: [
//               Expanded(child: LeaveDateField(label: 'From Date')),
//               SizedBox(width: 12),
//               Expanded(child: LeaveDateField(label: 'To Date')),
//             ],
//           ),

//           const LeaveTextField(
//             label: 'Leave Description',
//             hint: 'Enter Leave Description',
//             maxLines: 4,
//           ),
//         ],
//       ),
//     );
//   }
// }

class LeaveFormCard extends StatelessWidget {
  const LeaveFormCard({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ApplyLeaveBloc>();

    return BlocBuilder<ApplyLeaveBloc, ApplyLeaveState>(
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Fill Leave Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                'Information about leave details',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),

              const LeaveTextField(
                label: 'Employee',
                value: 'Jagan Hezee (HE030)',
                enabled: false,
              ),

              /// LEAVE TYPE (API DRIVEN)
              LeaveDropdown<String>(
                label: 'Leave Type',
                hint: 'Select Type',
                img: AppImages.leavetype,
                value: state.leaveTypeId?.toString(),
                items: state.leaveTypes
                    .map(
                      (e) => DropdownMenuItem(
                        value: e.id.toString(),
                        child: Text(e.name),
                      ),
                    )
                    .toList(),
                onChanged: (v) {
                  if (v != null) {
                    bloc.add(LeaveTypeChanged(int.parse(v)));
                  }
                },
              ),

              /// LEAVE DURATION
              LeaveDropdown<String>(
                label: 'Leave Duration',
                hint: 'Select Duration',
                img: AppImages.pad,
                value: state.leaveDuration,
                items: const [
                  DropdownMenuItem(value: 'full', child: Text('Full Day')),
                  DropdownMenuItem(value: 'half', child: Text('Half Day')),
                ],
                onChanged: (v) {
                  if (v != null) {
                    bloc.add(LeaveDurationChanged(v));
                  }
                },
              ),

              /// DATES
              Row(
                children: [
                  Expanded(
                    child: LeaveDateField(
                      label: 'From',
                      selectedDate: state.fromDate, // 🔥 REQUIRED
                      onDateSelected: (d) => bloc.add(LeaveFromDateChanged(d)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: LeaveDateField(
                      label: 'To',
                      selectedDate: state.toDate, // 🔥 REQUIRED
                      onDateSelected: (d) => bloc.add(LeaveToDateChanged(d)),
                    ),
                  ),
                ],
              ),

              /// DESCRIPTION
              LeaveTextField(
                label: 'Description',
                hint: 'Enter description',
                maxLines: 4,
                value: state.description,
                onChanged: (v) => bloc.add(LeaveDescriptionChanged(v)),
              ),

              if (state.error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    state.error!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
