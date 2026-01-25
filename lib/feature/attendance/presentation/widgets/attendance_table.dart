import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/feature/attendance/presentation/bloc/bloc/attendance_bloc.dart';
import 'package:hrms/feature/attendance/presentation/widgets/attendance_pagination.dart';
import 'package:hrms/feature/attendance/presentation/widgets/attendance_row.dart';
import 'package:hrms/feature/attendance/presentation/widgets/attendance_table_header.dart';

class AttendanceTable extends StatelessWidget {
  const AttendanceTable({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AttendanceBloc, AttendanceState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Padding(
            padding: EdgeInsets.all(5),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.data.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: Text('No attendance records')),
          );
        }

        return SingleChildScrollView(
          scrollDirection: .horizontal,
          child: Column(
            children: [
              const TableHeader(),
              const Divider(height: 1),
              ...state.data.map((e) => AttendanceRow(entity: e)),
              const Divider(height: 2, thickness: 2, color: Colors.black),
              //saves for later use not now
              //const AttendancePagination(),
            ],
          ),
        );
      },
    );
  }
}
