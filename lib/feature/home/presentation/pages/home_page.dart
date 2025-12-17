import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/feature/attendance/presentation/pages/attendance_page.dart';
import 'package:hrms/feature/dashboard/presentation/pages/dashboard_page.dart';
import 'package:hrms/feature/home/presentation/bloc/bloc/home_bloc.dart';
import 'package:hrms/feature/home/presentation/widgets/bottom_nav.dart';
import 'package:hrms/feature/leave/presentation/pages/leave_page.dart';
import 'package:hrms/feature/payroll/presentation/pages/payroll_page.dart';
import 'package:hrms/feature/profile/presentation/pages/profile_page.dart';
import 'package:hrms/feature/settings/presentation/pages/settings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Define pages here so they are not recreated on every build
  final List<Widget> _pages = const [
    DashboardPage(),
    AttendancePage(),
    LeavePage(),
    PayrollPage(),
    ProfilePage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        // DEBUG: This should match the number from BottomNav
        print('UI Hash: ${identityHashCode(context.read<HomeBloc>())}');

        return Scaffold(
          body: _buildCurrentPage(state.currentIndex),
          bottomNavigationBar: BottomNav(currentIndex: state.currentIndex),
        );
      },
    );
  }

  Widget _buildCurrentPage(int index) {
    // This is safer than IndexedStack for debugging freezes
    final List<Widget> pages = [
      DashboardPage(),
      AttendancePage(),
      LeavePage(),
      PayrollPage(),
      ProfilePage(),
      SettingsPage(),
    ];
    return pages[index];
  }
}
