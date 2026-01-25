import 'package:hrms/feature/dashboard/domain/entity/dashboard_entity.dart';

class AttendanceCountsModel extends DashboardEntity {
  const AttendanceCountsModel({
    super.leavesApproved,
    super.leavesPending,
    super.todayIn,
    super.todayOut,
  });

  factory AttendanceCountsModel.fromJson(Map<String, dynamic> json) {
    return AttendanceCountsModel(
      leavesApproved: json['leaves_approved'] ?? 0,
      leavesPending: json['leaves_pending'] ?? 0,
      todayIn: json['today_in'] ?? '--:--',
      todayOut: json['today_out'] ?? '--:--',
    );
  }
}
