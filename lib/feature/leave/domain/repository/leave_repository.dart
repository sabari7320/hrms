import 'package:hrms/feature/leave/domain/entity/leave_history_entity.dart';
import 'package:hrms/feature/leave/domain/entity/leave_type_entity.dart';

import '../entity/leave_entity.dart';

abstract class LeaveRepository {
  Future<LeaveEntity> applyLeave({
    required int leaveTypeId,
    required String fromDate,
    required String toDate,
    required String durationUnit,
    required String remarks,
  });

  Future<List<LeaveTypeEntity>> getLeaveTypes();

  Future<List<LeaveHistoryEntity>> getLeaveHistory();
}
