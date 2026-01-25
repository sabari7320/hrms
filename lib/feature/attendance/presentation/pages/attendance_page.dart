import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/feature/attendance/presentation/bloc/bloc/attendance_bloc.dart';
import 'package:hrms/feature/attendance/presentation/widgets/attendance_header.dart';
import 'package:hrms/feature/attendance/presentation/widgets/attendance_table.dart';

class AttendancePage extends StatefulWidget {
  const AttendancePage({super.key});

  @override
  State<AttendancePage> createState() => _AttendancePageState();
}

class _AttendancePageState extends State<AttendancePage> {
  @override
  void initState() {
    super.initState();

    context.read<AttendanceBloc>().add(LoadAttendance());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: AttendanceHeader()),
          const SliverPadding(
            padding: EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(child: AttendanceTable()),
          ),
        ],
      ),
    );
  }
}
