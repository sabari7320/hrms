import 'package:hrms/feature/attendance/data/dataresources/attendance_api.dart';
import 'package:hrms/feature/attendance/domain/entity/attendance_entity.dart';
import 'package:hrms/feature/attendance/domain/repository/attendance_repository.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final AttendanceApi api;

  AttendanceRepositoryImpl(this.api);

  @override
  Future<List<AttendanceEntity>> getTodayAttendance() async {
    print("Attendance Repo Impl: Fetching Details");

    final models = await api.getTodayAttendance();

    // Model extends Entity → direct return is valid
    return models;
  }
}
