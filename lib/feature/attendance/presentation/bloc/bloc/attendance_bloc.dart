import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrms/feature/attendance/domain/entity/attendance_entity.dart';
import 'package:hrms/feature/attendance/domain/usecase/attendance_usecase.dart';

part 'attendance_event.dart';
part 'attendance_state.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  final GetTodayAttendanceUseCase getAttendanceUseCase;

  AttendanceBloc(this.getAttendanceUseCase) : super(AttendanceState.initial()) {
    on<LoadAttendance>(_onLoadAttendance);
  }

  Future<void> _onLoadAttendance(
    LoadAttendance event,
    Emitter<AttendanceState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final result = await getAttendanceUseCase();
      print("attendance bloc here...");
      print("result");
      emit(state.copyWith(isLoading: false, data: result));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
