import 'package:hrms/feature/leave/domain/entity/leave_entity.dart';

class LeaveResponseModel extends LeaveEntity {
  const LeaveResponseModel({
    super.id,
    required super.message,
    required super.status,
    required super.fromDate,
    required super.toDate,
    required super.remarks,
  });

  factory LeaveResponseModel.fromJson(Map<String, dynamic> json) {
    final leaveData = json['leave'];
    return LeaveResponseModel(
      message: json['message'] ?? '',
      id: leaveData['id'],
      status: leaveData['status'] ?? '',
      fromDate: leaveData['from_date'] ?? '',
      toDate: leaveData['to_date'] ?? '',
      remarks: leaveData['remarks'] ?? '',
    );
  }
}
