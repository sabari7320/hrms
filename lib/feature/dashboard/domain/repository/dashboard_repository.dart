import 'package:hrms/feature/dashboard/domain/entity/dashboard_entity.dart';

abstract class DashboardRepository {
  Future<DashboardEntity> getAttendanceCounts();

  Future<DashboardEntity> getDashboardDocuments();
}
