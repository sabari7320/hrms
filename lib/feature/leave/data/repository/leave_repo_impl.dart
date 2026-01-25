import 'package:hrms/feature/leave/data/dataresources/leave_api.dart';
import 'package:hrms/feature/leave/domain/entity/leave_entity.dart';
import 'package:hrms/feature/leave/domain/entity/leave_history_entity.dart';
import 'package:hrms/feature/leave/domain/entity/leave_type_entity.dart';
import 'package:hrms/feature/leave/domain/repository/leave_repository.dart';

class LeaveRepositoryImpl implements LeaveRepository {
  final LeaveApi api;

  LeaveRepositoryImpl(this.api);

  @override
  Future<LeaveEntity> applyLeave({
    required int leaveTypeId,
    required String fromDate,
    required String toDate,
    required String durationUnit,
    required String remarks,
  }) async {
    // Preparing the POST request payload
    final Map<String, dynamic> requestBody = {
      "leave_type_id": leaveTypeId,
      "from_date": fromDate,
      "to_date": toDate,
      "duration_unit": durationUnit,
      "remarks": remarks,
    };

    final response = await api.submitLeave(requestBody);

    // Mapping Model to Entity
    return LeaveEntity(
      id: response.id,
      message: response.message,
      status: response.status,
      fromDate: response.fromDate,
      toDate: response.toDate,
      remarks: response.remarks,
    );
  }

  @override
  Future<List<LeaveTypeEntity>> getLeaveTypes() async {
    final response = await api.getLeaveTypes();
    // response is already List<LeaveTypeModel>, so use e.id not e['id']
    return response
        .map((e) => LeaveTypeEntity(id: e.id, name: e.name))
        .toList();
  }

  @override
  Future<List<LeaveHistoryEntity>> getLeaveHistory() {
    return api.fetchLeaveHistory();
  }
}
