import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:hrms/feature/profile/domain/entity/employee_entity.dart';

import 'package:hrms/feature/profile/domain/useccase/employee_usecase.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetEmployeeDetails getEmployeeDetails;

  ProfileBloc({required this.getEmployeeDetails}) : super(ProfileInitial()) {
    on<ProfileStarted>(_onStarted);
  }

  Future<void> _onStarted(
    ProfileStarted event,
    Emitter<ProfileState> emit,
  ) async {
    emit(ProfileLoading());
    try {
      final profile = await getEmployeeDetails();
      emit(ProfileLoaded(profile));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}
