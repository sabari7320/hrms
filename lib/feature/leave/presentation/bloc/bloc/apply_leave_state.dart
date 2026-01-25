part of 'apply_leave_bloc.dart';

class ApplyLeaveState {
  final int? leaveTypeId;
  final List<LeaveTypeEntity> leaveTypes;

  final String? leaveDuration;
  final DateTime? fromDate;
  final DateTime? toDate;
  final String description;

  // leave history
  final List<LeaveHistoryEntity> history;

  // flags
  final bool submitSuccess;
  final bool isSubmitting;
  final bool isLoadingTypes;
  final bool isLoadingHistory;

  final String? error;

  const ApplyLeaveState({
    this.leaveTypeId,
    this.leaveTypes = const [],
    this.leaveDuration,
    this.fromDate,
    this.toDate,
    this.description = '',
    this.history = const [],
    this.submitSuccess = false,
    this.isSubmitting = false,
    this.isLoadingTypes = false,
    this.isLoadingHistory = false,
    this.error,
  });

  bool get isValid =>
      leaveTypeId != null &&
      leaveDuration != null &&
      fromDate != null &&
      toDate != null &&
      description.trim().isNotEmpty;

  ApplyLeaveState copyWith({
    int? leaveTypeId,
    List<LeaveTypeEntity>? leaveTypes,
    String? leaveDuration,
    DateTime? fromDate,
    DateTime? toDate,
    String? description,
    List<LeaveHistoryEntity>? history,
    bool? submitSuccess,
    bool? isSubmitting,
    bool? isLoadingTypes,
    bool? isLoadingHistory,
    String? error,
  }) {
    return ApplyLeaveState(
      leaveTypeId: leaveTypeId ?? this.leaveTypeId,
      leaveTypes: leaveTypes ?? this.leaveTypes,
      leaveDuration: leaveDuration ?? this.leaveDuration,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      description: description ?? this.description,
      history: history ?? this.history,
      submitSuccess: submitSuccess ?? false, // reset after UI read
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isLoadingTypes: isLoadingTypes ?? this.isLoadingTypes,
      isLoadingHistory: isLoadingHistory ?? this.isLoadingHistory,
      error: error,
    );
  }
}
