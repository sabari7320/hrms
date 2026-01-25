import '../entity/attendance_entity.dart';
import '../repository/attendance_repository.dart';

class GetTodayAttendanceUseCase {
  final AttendanceRepository repository;

  GetTodayAttendanceUseCase(this.repository);

  Future<List<AttendanceEntity>> call() async {
    return await repository.getTodayAttendance();
  }
}
