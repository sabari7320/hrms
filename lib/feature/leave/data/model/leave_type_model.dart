import 'package:hrms/feature/leave/domain/entity/leave_type_entity.dart';

class LeaveTypeModel extends LeaveTypeEntity {
  const LeaveTypeModel({required super.id, required super.name});

  factory LeaveTypeModel.fromJson(Map<String, dynamic> json) {
    return LeaveTypeModel(id: json['id'], name: json['name']);
  }
}
