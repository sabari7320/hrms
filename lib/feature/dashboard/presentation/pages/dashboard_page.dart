import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/feature/dashboard/presentation/bloc/bloc/dashboard_bloc.dart';
import 'package:hrms/feature/dashboard/presentation/widgets/dashboard_header.dart';

import 'package:hrms/feature/dashboard/presentation/widgets/employee_documents.dart';
import 'package:hrms/feature/dashboard/presentation/widgets/name_card.dart';

import 'package:hrms/feature/dashboard/presentation/widgets/stats_grid.dart';
import 'package:hrms/feature/dashboard/presentation/widgets/welcome_card.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<DashboardBloc>().add(DashboardStarted());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return CustomScrollView(
          slivers: [
            const SliverToBoxAdapter(child: DashboardHeader()),
            const SliverToBoxAdapter(child: NameCard()),
            const SliverToBoxAdapter(child: WelcomeCard()),

            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: StatsGrid(data: state.data),
            ),
            const SliverToBoxAdapter(child: EmployeeDocuments()),
          ],
        );
      },
    );
  }
}










    // ListView(
    //       children: [
    //         const DashboardHeader(),
    //         const WelcomeCard(),

    //         if (!state.permissionsGranted) const PermissionInfoCard(),

    //         const StatsGrid(),
    //         const DocumentsSection(),
    //       ],
    //     );