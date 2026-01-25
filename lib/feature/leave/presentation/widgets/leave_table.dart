import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/feature/leave/presentation/bloc/bloc/apply_leave_bloc.dart';

class LeaveTable extends StatefulWidget {
  const LeaveTable({super.key});

  @override
  State<LeaveTable> createState() => _LeaveTableState();
}

class _LeaveTableState extends State<LeaveTable> {
  @override
  void initState() {
    super.initState();
    context.read<ApplyLeaveBloc>().add(LoadLeaveHistory());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ApplyLeaveBloc, ApplyLeaveState>(
      builder: (context, state) {
        if (state.isLoadingHistory) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.error != null) {
          return Center(child: Text(state.error!));
        }

        if (state.history.isEmpty) {
          return const Center(child: Text('No leave history found'));
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: const [
              DataColumn(label: Text('Leave Type')),
              DataColumn(label: Text('From')),
              DataColumn(label: Text('To')),
              DataColumn(label: Text('Duration')),
              DataColumn(label: Text('Remarks')),
              DataColumn(label: Text('Status')),
            ],
            rows: state.history.map((leave) {
              return DataRow(
                cells: [
                  DataCell(Text(leave.leaveType)),
                  DataCell(Text(leave.fromDate.toString().split(' ').first)),
                  DataCell(Text(leave.toDate.toString().split(' ').first)),
                  DataCell(Text(leave.durationUnit)),
                  DataCell(Text(leave.remarks)),
                  DataCell(Text(leave.status)),
                ],
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
