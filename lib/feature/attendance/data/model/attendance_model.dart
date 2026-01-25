import 'package:hrms/feature/attendance/domain/entity/attendance_entity.dart';

class AttendanceModel extends AttendanceEntity {
  const AttendanceModel({
    required super.date,
    super.punchIn,
    super.punchOut,
    super.lateBy,
    super.earlyBy,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) {
    return AttendanceModel(
      date: DateTime.parse(json['date']),
      punchIn: json['punch_in'] != null
          ? DateTime.parse(json['punch_in'])
          : null,
      punchOut: json['punch_out'] != null
          ? DateTime.parse(json['punch_out'])
          : null,
      lateBy: json['late_by'],
      earlyBy: json['early_by'],
    );
  }
}
