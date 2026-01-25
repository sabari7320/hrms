part of 'attendance_bloc.dart';

class AttendanceState extends Equatable {
  final bool isLoading;
  final List<AttendanceEntity> data;
  final String? error;

  const AttendanceState({
    required this.isLoading,
    required this.data,
    this.error,
  });

  factory AttendanceState.initial() {
    return const AttendanceState(isLoading: false, data: []);
  }

  AttendanceState copyWith({
    bool? isLoading,
    List<AttendanceEntity>? data,
    String? error,
  }) {
    return AttendanceState(
      isLoading: isLoading ?? this.isLoading,
      data: data ?? this.data,
      error: error,
    );
  }

  @override
  List<Object?> get props => [isLoading, data, error];
}
