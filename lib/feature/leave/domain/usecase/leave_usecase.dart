import '../entity/leave_entity.dart';
import '../repository/leave_repository.dart';

class ApplyLeaveUseCase {
  final LeaveRepository repository;

  ApplyLeaveUseCase(this.repository);

  Future<LeaveEntity> call({
    required int leaveTypeId,
    required String fromDate,
    required String toDate,
    required String durationUnit,
    required String remarks,
  }) async {
    return await repository.applyLeave(
      leaveTypeId: leaveTypeId,
      fromDate: fromDate,
      toDate: toDate,
      durationUnit: durationUnit,
      remarks: remarks,
    );
  }
}
