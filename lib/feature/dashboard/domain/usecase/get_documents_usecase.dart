import 'package:hrms/feature/dashboard/domain/entity/dashboard_entity.dart';
import 'package:hrms/feature/dashboard/domain/repository/dashboard_repository.dart';

class GetDashboardDocumentsUseCase {
  final DashboardRepository repository;

  GetDashboardDocumentsUseCase(this.repository);

  Future<DashboardEntity> call() async {
    return await repository.getDashboardDocuments();
  }
}
