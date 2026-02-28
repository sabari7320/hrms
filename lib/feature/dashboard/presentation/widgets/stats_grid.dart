import 'package:flutter/material.dart';
import 'package:hrms/core/theme/app_images.dart';
import 'package:hrms/core/utils/date_formatter.dart';
import 'package:hrms/feature/dashboard/domain/entity/dashboard_entity.dart';
import 'package:hrms/feature/dashboard/presentation/widgets/stat_card.dart';

class StatsGrid extends StatelessWidget {
  final DashboardEntity? data;
  const StatsGrid({super.key, required this.data});
  @override
  Widget build(BuildContext context) {
    print("leaves approved $data");
    final String todayPuchin = AppDateFormatter.isoToLocalAmPm(
      (data?.todayIn),
    ).toString();
    final String todayOut = AppDateFormatter.isoToLocalAmPm(
      (data?.todayOut),
    ).toString();
    return SliverGrid(
      delegate: SliverChildListDelegate.fixed([
        StatCard(
          img: AppImages.fingerprint1,
          title: 'Today Punch In',
          // value: data?.todayIn ?? '--:--',
          value: todayPuchin,
        ),
        StatCard(
          img: AppImages.nonFingerprint,
          title: 'Today Punch Out',
          // value: data?.todayOut ?? '--:--',
          value: todayOut,
        ),
        StatCard(
          img: AppImages.openleave,
          title: 'Leaves Approved',
          value: data?.leavesApproved?.toString() ?? '00',
        ),
        StatCard(
          img: AppImages.pendingleave,
          title: 'Pending Leaves',
          value: data?.leavesPending?.toString() ?? '00',
        ),
      ]),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.4,
      ),
    );
  }
}
