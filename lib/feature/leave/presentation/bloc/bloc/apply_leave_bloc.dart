import 'package:bloc/bloc.dart';
import 'package:hrms/feature/leave/domain/entity/leave_history_entity.dart';

import 'package:hrms/feature/leave/domain/entity/leave_type_entity.dart';
import 'package:hrms/feature/leave/domain/usecase/get_leave_history_usecase.dart';
import 'package:hrms/feature/leave/domain/usecase/get_levetype_usecase.dart';
import 'package:hrms/feature/leave/domain/usecase/leave_usecase.dart';

part 'apply_leave_event.dart';
part 'apply_leave_state.dart';

class ApplyLeaveBloc extends Bloc<ApplyLeaveEvent, ApplyLeaveState> {
  final ApplyLeaveUseCase applyLeaveUseCase;
  final GetLeaveTypesUseCase getLeaveTypes;
  final GetLeaveHistoryUseCase getLeaveHistoryUseCase;

  ApplyLeaveBloc(
    this.applyLeaveUseCase,
    this.getLeaveTypes,
    this.getLeaveHistoryUseCase,
  ) : super(const ApplyLeaveState()) {
    on<LoadLeaveTypes>(_onLoadLeaveTypes);
    on<LoadLeaveHistory>(_onLoadLeaveHistory);

    on<LeaveTypeChanged>(
      (e, emit) => emit(state.copyWith(leaveTypeId: e.leaveTypeId)),
    );

    on<LeaveDurationChanged>(
      (e, emit) => emit(state.copyWith(leaveDuration: e.value)),
    );

    on<LeaveFromDateChanged>(
      (e, emit) => emit(state.copyWith(fromDate: e.date)),
    );

    on<LeaveToDateChanged>((e, emit) => emit(state.copyWith(toDate: e.date)));

    on<LeaveDescriptionChanged>(
      (e, emit) => emit(state.copyWith(description: e.text)),
    );

    on<LeaveSubmitted>(_onSubmit);
  }

  Future<void> _onLoadLeaveTypes(
    LoadLeaveTypes event,
    Emitter<ApplyLeaveState> emit,
  ) async {
    emit(state.copyWith(isLoadingTypes: true, error: null));

    try {
      final types = await getLeaveTypes();
      emit(state.copyWith(leaveTypes: types, isLoadingTypes: false));
    } catch (e) {
      emit(state.copyWith(isLoadingTypes: false, error: e.toString()));
    }
  }

  Future<void> _onLoadLeaveHistory(
    LoadLeaveHistory event,
    Emitter<ApplyLeaveState> emit,
  ) async {
    emit(state.copyWith(isLoadingHistory: true, error: null));

    try {
      final result = await getLeaveHistoryUseCase();
      emit(state.copyWith(history: result, isLoadingHistory: false));
    } catch (e) {
      emit(state.copyWith(isLoadingHistory: false, error: e.toString()));
    }
  }

  Future<void> _onSubmit(
    LeaveSubmitted event,
    Emitter<ApplyLeaveState> emit,
  ) async {
    if (!state.isValid) {
      emit(state.copyWith(error: 'Please fill all fields'));
      return;
    }

    emit(state.copyWith(isSubmitting: true, error: null));

    try {
      await applyLeaveUseCase(
        leaveTypeId: state.leaveTypeId!,
        fromDate: state.fromDate!.toIso8601String(),
        toDate: state.toDate!.toIso8601String(),
        durationUnit: state.leaveDuration!,
        remarks: state.description,
      );

      emit(state.copyWith(isSubmitting: false, submitSuccess: true));

      // reload history after successful submit
      add(LoadLeaveHistory());
    } catch (e) {
      emit(state.copyWith(isSubmitting: false, error: e.toString()));
    }
  }
}
