class DashboardEntity {
  final int? leavesApproved;
  final int? leavesPending;
  final String? todayIn;
  final String? todayOut;
  final List<String>? documents;

  const DashboardEntity({
    this.leavesApproved,
    this.leavesPending,
    this.todayIn,
    this.todayOut,
    this.documents,
  });

  DashboardEntity copyWith({
    int? leavesApproved,
    int? leavesPending,
    String? todayIn,
    String? todayOut,
    List<String>? documents,
  }) {
    return DashboardEntity(
      leavesApproved: leavesApproved ?? this.leavesApproved,
      leavesPending: leavesPending ?? this.leavesPending,
      todayIn: todayIn ?? this.todayIn,
      todayOut: todayOut ?? this.todayOut,
      documents: documents ?? this.documents,
    );
  }
}
