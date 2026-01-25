import 'package:hrms/feature/dashboard/domain/entity/dashboard_entity.dart';
import 'package:hrms/feature/dashboard/domain/repository/dashboard_repository.dart';

class GetAttendanceCountsUseCase {
  final DashboardRepository repository;

  GetAttendanceCountsUseCase(this.repository);

  Future<DashboardEntity> call() async {
    return await repository.getAttendanceCounts();
  }
}
