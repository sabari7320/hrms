import 'package:hrms/feature/dashboard/dataresources/data/dashboard_api.dart';
import 'package:hrms/feature/dashboard/domain/entity/dashboard_entity.dart';
import 'package:hrms/feature/dashboard/domain/repository/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardApi api;

  DashboardRepositoryImpl(this.api);

  @override
  Future<DashboardEntity> getAttendanceCounts() async {
    print("Dashboard Repo Impl: Fetching Attendance");

    // API returns AttendanceCountsModel
    final response = await api.getAttendanceCounts();

    // Map Model to the common DashboardEntity
    return DashboardEntity(
      leavesApproved: response.leavesApproved,
      leavesPending: response.leavesPending,
      todayIn: response.todayIn,
      todayOut: response.todayOut,
    );
  }

  @override
  Future<DashboardEntity> getDashboardDocuments() async {
    print("Dashboard Repo Impl: Fetching Documents");

    // API returns DashboardDocumentsModel
    final response = await api.getDashboardDocuments();

    // Map Model to the common DashboardEntity
    return DashboardEntity(documents: response.documents);
  }
}
