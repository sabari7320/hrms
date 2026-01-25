import 'package:hrms/feature/leave/domain/entity/leave_type_entity.dart';
import 'package:hrms/feature/leave/domain/repository/leave_repository.dart';

class GetLeaveTypesUseCase {
  final LeaveRepository repository;

  GetLeaveTypesUseCase(this.repository);

  Future<List<LeaveTypeEntity>> call() {
    return repository.getLeaveTypes();
  }
}
