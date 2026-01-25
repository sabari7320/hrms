part of 'apply_leave_bloc.dart';

abstract class ApplyLeaveEvent {}

class LoadLeaveHistory extends ApplyLeaveEvent {}

class LoadLeaveTypes extends ApplyLeaveEvent {}

class LeaveTypeChanged extends ApplyLeaveEvent {
  final int leaveTypeId;
  LeaveTypeChanged(this.leaveTypeId);
}

class LeaveDurationChanged extends ApplyLeaveEvent {
  final String value;
  LeaveDurationChanged(this.value);
}

class LeaveFromDateChanged extends ApplyLeaveEvent {
  final DateTime date;
  LeaveFromDateChanged(this.date);
}

class LeaveToDateChanged extends ApplyLeaveEvent {
  final DateTime date;
  LeaveToDateChanged(this.date);
}

class LeaveDescriptionChanged extends ApplyLeaveEvent {
  final String text;
  LeaveDescriptionChanged(this.text);
}

class LeaveSubmitted extends ApplyLeaveEvent {}
