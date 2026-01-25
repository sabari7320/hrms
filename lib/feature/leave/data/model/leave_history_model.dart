import 'package:hrms/feature/leave/domain/entity/leave_history_entity.dart';

class LeaveHistoryModel extends LeaveHistoryEntity {
  LeaveHistoryModel({
    required super.leaveType,
    required super.fromDate,
    required super.toDate,
    required super.remarks,
    required super.durationUnit,
    required super.status,
  });

  factory LeaveHistoryModel.fromJson(Map<String, dynamic> json) {
    return LeaveHistoryModel(
      leaveType: json['leave_type'],
      fromDate: DateTime.parse(json['from_date']),
      toDate: DateTime.parse(json['to_date']),
      remarks: json['remarks'],
      durationUnit: json['duration_unit'],
      status: json['status'],
    );
  }
}
