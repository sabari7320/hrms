import 'package:hrms/feature/leave/domain/entity/leave_history_entity.dart';
import 'package:hrms/feature/leave/domain/repository/leave_repository.dart';

class GetLeaveHistoryUseCase {
  final LeaveRepository repository;

  GetLeaveHistoryUseCase(this.repository);

  Future<List<LeaveHistoryEntity>> call() {
    return repository.getLeaveHistory();
  }
}
