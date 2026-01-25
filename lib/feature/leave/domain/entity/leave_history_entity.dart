class LeaveHistoryEntity {
  final String leaveType;
  final DateTime fromDate;
  final DateTime toDate;
  final String remarks;
  final String durationUnit;
  final String status;

  LeaveHistoryEntity({
    required this.leaveType,
    required this.fromDate,
    required this.toDate,
    required this.remarks,
    required this.durationUnit,
    required this.status,
  });
}
