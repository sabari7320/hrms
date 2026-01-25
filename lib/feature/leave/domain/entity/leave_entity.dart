class LeaveEntity {
  final int? id;
  final String message;
  final String status;
  final String fromDate;
  final String toDate;
  final String remarks;

  const LeaveEntity({
    this.id,
    required this.message,
    required this.status,
    required this.fromDate,
    required this.toDate,
    required this.remarks,
  });
}
